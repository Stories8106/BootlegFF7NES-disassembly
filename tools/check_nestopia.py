"""Battle checks in Nestopia (independent emulator). FF7_ROM picks the ROM; NESTOPIA_CORE the core.
A temporary ROM copy gets a hook at BattleRound that runs a routine on request; UI routines become RTS. Compared with battle_model.py."""
import sys,os,random,tempfile
sys.path.append('tools')
import battle_model as B,decode_battle as T
from rom import DATA
from nestopia import Nestopia
d=bytearray(DATA);o=lambda a:16+4*0x8000+a-0x8000
H=0xCBEF                                                  # window tile data, unused while hooked
code=bytes.fromhex('a9ff852ea52ed0fcade07ff0f3ade87f85baade97f85b5aee37fade47f20')+bytes([(H+48)&255,H+48>>8])+bytes.fromhex('088de57f688de67fa9008de07f4c')+bytes([H&255,H>>8])+bytes.fromhex('6ce17f')
assert len(code)==51 and code[48]==0x6C,len(code)
d[o(H):o(H)+len(code)]=code;d[o(0xC0BD):o(0xC0BD)+3]=bytes([0x4C,H&255,H>>8])
for a in(0xD6C1,0x8B09,0x9F39,0xE809,0xE857,0xEA25,0xD41E,0xB07F,0x9681,0x9F6F,0x941A): d[o(a)]=0x60
i=bytes(d).index(bytes.fromhex('a900852ee6ba'),o(0xF200));assert i<o(0xF240);d[i+4:i+6]=b'\xea\xea'   # NMI bumps the rng seed: off, so rolls repeat
tmp=tempfile.NamedTemporaryFile(suffix='.nes',delete=False);tmp.write(d);tmp.close()
n=Nestopia(tmp.name);os.unlink(tmp.name)
K=[(300,8,6),(420,1,6),(540,1,6),(660,1,6),(780,8,6),(960,1,6),(1080,1,6),(1200,16,200),(1500,64,100),(1700,4,6),(1900,8,6),(2100,1,6)]
NM={1:'A',2:'B',4:'sel',8:'start',16:'up',32:'down',64:'left',128:'right'}
for f in range(2600): n.frame(1,[NM[b] for a,b,l in K if a<=f<a+l])
R,W=n.ram,n.wram;assert R[0x4F]==4
w=lambda a:W[a-0x6000]
def pw(a,v): W[a-0x6000]=v
w2=lambda lo,hi,i:w(lo+i)|w(hi+i)<<8
dmg=lambda:R[0x60C]|R[0x60D]<<8
r=random.Random(11);res={}
def tally(k,ok,info=''):
    t=res.setdefault(k,[0,0]);t[0]+=bool(ok);t[1]+=1
    if not ok and t[1]-t[0]<4: print('DIFF',k,info)
def setseed(): s=r.randrange(1,0x8000)|1;pw(0x7FE8,s&255);pw(0x7FE9,s>>8);return B.Rng(s)
def call(pc,a=0,x=0):
    pw(0x7FE1,pc&255);pw(0x7FE2,pc>>8);pw(0x7FE3,x);pw(0x7FE4,a);pw(0x7FE0,1)
    for _ in range(30):
        n.frame()
        if not w(0x7FE0): return
    raise SystemExit('no return from %04X'%pc)
def setup():
    for t in(0x6058,0x605F,0x6066,0x606D,0x6097,0x609E,0x60A5,0x60AC,0x60B3,0x60BA):
        for i in range(7): pw(t+i,0)
    c=r.randrange(7);pl=r.randrange(1,100);e=r.randrange(1,100);el=r.randrange(1,r.choice((100,256)))
    for a,v in((0x6F1E,0),(0x603C,c),(0x6043+c,pl),(0x6FC0,0),(0x6F50,e),(0x6F56,el)): pw(a,v)
    return c,pl,e,el,T.stats(c+1),T.stats(e)
N=int(sys.argv[1]) if len(sys.argv)>1 else 300
for _ in range(N):
    c,pl,e,el,ps,es=setup()
    g=setseed();call(0xD14E);x=B.damage(el,T.moves(e)[0],B.stat(es['atk'],el),B.stat(ps['dfn'],pl),1,ps['imm'],ps['weak'][0],g);tally('1 enemy attack (high levels)',dmg()==x,(e,el,c,pl,dmg(),x))
    s=r.randrange(1,64);pw(0x6F24,s);call(0xD8FB);sp=T.spell(s);g=setseed();call(0xD977)
    x=B.damage(el,sp['power'],B.stat(es['mat'],el),B.stat(ps['mdf'],pl),B.enemy_elem(s),ps['imm'],ps['weak'][0],g);tally('2 enemy spell element',dmg()==x,(e,el,s,c,pl,dmg(),x))
    s=r.randrange(1,64);sl=r.randrange(1,21);mt=r.randrange(1,8);pw(0x637C+s,sl);pw(0x6074+c,0);pw(0x607B+c,mt);pw(0x6F24,s);call(0xBE41);sp=T.spell(s)
    g=setseed();call(0xE2F5);x=B.damage(pl,sp['power']+sp['growth']*(sl-1),B.stat(ps['mat'],pl),B.stat(es['mdf'],el),mt+B.FIXED,es['imm'],es['weak'][0],g);tally('2 party spell element',dmg()==x,(c,pl,s,sl,mt,e,el,dmg(),x))
    k=r.randrange(1,101);wl=r.randrange(1,21);pw(0x6074+c,k);pw(0x623B+k,0x80|wl);wr=T.weapon(k);p=wr[0]+wr[2]*(wl-1);p=min(255,p) if B.FIXED else p&255
    g=setseed();call(0xDBD3);x=B.damage(pl,p,B.stat(ps['atk'],pl),B.stat(es['dfn'],el),1,es['imm'],es['weak'][0],g);tally('3 party attack, weapon 1-20',dmg()==x,(c,pl,k,wl,e,el,dmg(),x))
    sl=r.randrange(3);pw(0x6FC0,sl);cm=r.sample(range(7),3)
    for j in range(3): pw(0x603C+j,cm[j])
    for j in range(7): v=r.randrange(4096);pw(0x60C1+j,v&255);pw(0x60C8+j,v>>8)
    call(0xE52F);tally('4 Phoenix amount',dmg()==w2(0x60C1,0x60C8,cm[sl] if B.FIXED else sl)//4)
    np=r.randrange(1,4);ne=r.randrange(1,7);cs=r.sample(range(7),7);P=[r.randrange(1,100) for _ in cs]
    for j,cc in enumerate(cs): pw(0x603C+j,cc);pw(0x6043+cc,P[j])
    pw(0x603B,np);pw(0x6F4F,ne)
    for q in range(0x60CF,0x623B): pw(q,0)
    av=sum(P[:np])//np if B.FIXED else sum(P[:ne])//ne
    g=setseed();call(0xEB38);cat=g(4);ids,th=T.drop(cat);cn=[b for a,b in th if a<=av] or [th[0][1]];it=ids[g(cn[-1])]
    tally('5 equipment drop',[q for q in range(0x60CF,0x623B) if w(q)]==[(0x60DF,0x6116,0x6196,0x61FF)[cat]+it],(np,ne,av))
    mt=6;ml=r.choice((4,6));pw(0x607B+c,mt);need=T.mat_need(mt,ml-1);pw(0x6367+mt,ml-1);pw(0x636E+mt,need&255);pw(0x6375+mt,need>>8);pw(0x6F1E,0);pw(0x603C,c);sid=45+ml;pw(0x6439+sid,0)
    call(0xEA85);tally('6 starting PP (learned)',w(0x6439+sid)==T.B4[0xE9E5-0x8000+sid],(sid,))
    ml=r.choice((5,7));sid=45+ml;need=T.mat_need(mt,ml-1);pw(0x6367+mt,ml-1);pw(0x636E+mt,need&255);pw(0x6375+mt,need>>8);pw(0x6439+sid,0)
    call(0xEA85);tally('6 starting PP (spells 50, 52)',w(0x6439+sid)==((7 if sid==50 else 5) if B.FIXED else (10 if sid==50 else 7)),(sid,w(0x6439+sid)))
    ar=r.choice((0x17,0x27,0x37,0x67));R[0x89]=0;R[0x17]=ar;g=setseed();call(0xEDC2)
    q=g(100);cnt=2 if q<24 else 3 if q<48 else 1 if q<72 else 4 if q<96 else 5 if q<99 else 6;lo,hi=T.level_range(0,ar)
    L=[(g((hi-lo+1)&255)+lo)&255 for _ in range(cnt)];tally('7 world area levels',[w(0x6F56+i) for i in range(cnt)]==L and (not B.FIXED or all(lo<=x<=hi for x in L)),(hex(ar),L))
print('FIXED ROM' if B.FIXED else 'ORIGINAL ROM')
for k,(a,b) in sorted(res.items()): print('%-32s %d/%d'%(k,a,b))
