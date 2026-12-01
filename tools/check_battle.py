"""Run the ROM's battle routines in tools/emu with random state and compare with battle_model.py / decode_battle.py."""
import sys,copy,random,importlib.util as u
sys.path.append('tools')
import battle_model as B, decode_battle as T
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m)
K=[(300,8,6),(420,1,6),(540,1,6),(660,1,6),(780,8,6),(960,1,6),(1080,1,6),(1200,16,200),(1500,64,100),(1700,4,6),(1900,8,6),(2100,1,6)]
n=m.NES()
for f in range(2400):
    n.keys=0
    for F,b,l in K:
        if F<=f<F+l: n.keys=b
    n.frame()
assert n.ram[0x4F]==4, 'not in battle'
R,W=n.ram,n.wram; w=lambda a:W[a-0x6000]; r=random.Random(7); res={}
pw=lambda a,v:W.__setitem__(a-0x6000,v)
def w2(lo,hi,i): return w(lo+i)|w(hi+i)<<8
def tally(k,ok,info=''):
    t=res.setdefault(k,[0,0]);t[0]+=bool(ok);t[1]+=1
    if not ok and t[1]-t[0]<4: print('DIFF',k,info)
def call(pc,a=0,x=0,stops=(),stub=()):
    """Call a bank 04 routine. Runs with no vblank, so stop before anything that waits for a frame."""
    while n.b!=4: n.step()
    n.lo=4;n.hi=0;n.setb();n.sp=0xF0;n.i=1;n.a,n.x=a,x
    R[0x1F1],R[0x1F2]=0xFE,0x05;n.sp=0xF0;n.pc=pc        # sentinel return -> 05FF
    for _ in range(400000):
        if n.pc==0x5FF or n.pc in stops: return n.pc
        if n.b==4 and n.pc in stub:                      # skip UI routines: act as RTS
            n.pc=((R[0x100+(n.sp+1&255)]|R[0x100+(n.sp+2&255)]<<8)+1)&0xFFFF;n.sp=n.sp+2&255;continue
        n.step()
    raise SystemExit('stuck %04X from %04X'%(n.pc,pc))
def setseed(): s=r.randrange(1,0x8000)|1;R[0xBA],R[0xB5]=s&255,s>>8;return B.Rng(s)
# live data set up by the ROM for formation 0/2
print('formation',R[0x52],'enemies',[(w(0x6F50+i),w(0x6F56+i),w2(0x6F5C,0x6F62,i),w2(0x6F7C,0x6F82,i)) for i in range(w(0x6F4F))])
fm=T.rec('form',R[0x52],12)
tally('formation record',[w(0x6F50+i) for i in range(w(0x6F4F))]==[x for x in fm[4:8] if x] and [w(0x6F56+i) for i in range(w(0x6F4F))]==[x for x in fm[8:12] if x])
for i in range(w(0x6F4F)):
    s=T.stats(w(0x6F50+i));lv=w(0x6F56+i)
    tally('enemy HP (live)',w2(0x6F68,0x6F6E,i)==B.max_hp(s['hp'],lv)); tally('enemy speed (live)',w2(0x6F7C,0x6F82,i)==B.stat(s['spd'],lv))
print('party',[(w(0x603C+i),w(0x6043+w(0x603C+i)),w2(0x60C1,0x60C8,w(0x603C+i)),w2(0x6F37,0x6F3A,i)) for i in range(w(0x603B))])
for _ in range(400):
    g=setseed();N=r.choice((4,16,39,100));R[0xB0],R[0xB1]=N,0;call(0x8006);tally('rng',R[0xB0]==g(N) and (R[0xB5]<<8|R[0xBA])==g.s)
    b,l=r.randrange(0x1000),r.randrange(256);R[0x8E],R[0x8F],R[0x90]=b&255,b>>8,l;call(0xAE3A);tally('stat',R[0x8E]|R[0x8F]<<8==B.stat(b,l),(b,l))
def clear_equip():
    for t in(0x6058,0x605F,0x6066,0x606D,0x6097,0x609E,0x60A5,0x60AC,0x60B3,0x60BA):
        for i in range(7): pw(t+i,0)
def setup():
    clear_equip(); c=r.randrange(7);pl=r.randrange(1,100);e=r.randrange(1,100);el=r.randrange(1,r.choice((100,256)))
    pw(0x6F1E,0);pw(0x603C,c);pw(0x6043+c,pl);pw(0x6FC0,0);pw(0x6F50,e);pw(0x6F56,el);return c,pl,e,el,T.stats(c+1),T.stats(e)
dmg=lambda:R[0x60C]|R[0x60D]<<8
for _ in range(600):
    c,pl,e,el,ps,es=setup()
    g=setseed();call(0xD14E);x=B.damage(el,T.moves(e)[0],B.stat(es['atk'],el),B.stat(ps['dfn'],pl),1,ps['imm'],ps['weak'][0],g);tally('enemy attack',dmg()==x,(e,el,c,pl,dmg(),x))
    s=r.randrange(1,64);pw(0x6F24,s);call(0xD8FB);sp_=T.spell(s);g=setseed();call(0xD977)
    x=B.damage(el,sp_['power'],B.stat(es['mat'],el),B.stat(ps['mdf'],pl),B.enemy_elem(s),ps['imm'],ps['weak'][0],g);tally('enemy spell',dmg()==x,(e,el,s,c,pl,dmg(),x))
    k=r.choice((0,0,r.randrange(1,101)));wl=r.randrange(1,21);pw(0x6074+c,k)
    if k: pw(0x623B+k,0x80|wl)
    wr=T.weapon(k) if k else None; p=wr[0]+wr[2]*(wl-1) if k else 15; p=min(255,p) if B.FIXED else p&255
    g=setseed();call(0xDBD3);x=B.damage(pl,p,B.stat(ps['atk'],pl),B.stat(es['dfn'],el),1,es['imm'],es['weak'][0],g);tally('party attack',dmg()==x,(c,pl,k,wl,e,el,dmg(),x))
    s=r.randrange(1,64);sl=r.randrange(1,6);mt=r.randrange(1,8);pw(0x637C+s,sl);pw(0x6074+c,0);pw(0x607B+c,mt);pw(0x6F24,s);call(0xBE41);sp_=T.spell(s)
    g=setseed();call(0xE2F5);x=B.damage(pl,sp_['power']+sp_['growth']*(sl-1),B.stat(ps['mat'],pl),B.stat(es['mdf'],el),mt+B.FIXED,es['imm'],es['weak'][0],g);tally('party spell',dmg()==x,(c,pl,s,sl,mt,e,el,dmg(),x))
    cnt=r.randrange(1,5);lv=[r.randrange(1,50) for _ in range(cnt)];pw(0x6F4F,cnt);[pw(0x6F56+i,v) for i,v in enumerate(lv)];R[0x7E]=1;pw(0x6043+c,pl:=r.randrange(1,60))
    g=setseed();call(0xDF0B);tally('flee',bool(n.c)==B.flee(pl,sum(lv)//cnt,g),(pl,lv))
    sp9=[0]*9;[pw(0x6F97+i,255) for i in range(36)]
    for i in range(9):
        if r.random()<.7: pw(0x6F97+4*i,i);sp9[i]=r.choice((r.randrange(1,600),50))
    for i in range(3): pw(0x6F37+i,sp9[i]&255);pw(0x6F3A+i,sp9[i]>>8)
    for i in range(6): pw(0x6F7C+i,sp9[3+i]&255);pw(0x6F82+i,sp9[3+i]>>8)
    live=[i for i in range(9) if sp9[i]];call(0xCA51);got=[w(0x6F97+4*i) for i in range(9)];tally('turn order',[x for x in got if x!=255]==[x for x in B.turn_order(sp9) if x in live],(sp9,got))
    pw(0x603B,1);pw(0x6FC0,0);g=setseed();call(0xC9CC);tally('enemy action',(w(0x6FA4),w(0x6FA5))==B.enemy_action(g) and w(0x6FA3)==3,(w(0x6FA3),w(0x6FA4),w(0x6FA5)))
# random encounters on ordinary maps
for _ in range(600):
    mp=r.choice([x for x in range(1,0x56) if x!=0x2D]);R[0x89]=mp;setseed();s=R[0xBA]|R[0xB5]<<8;g=B.Rng(s);call(0xEDC2,stops=(0xFB40,))
    q=g(100);cnt=2 if q<24 else 3 if q<48 else 1 if q<72 else 4 if q<96 else 5 if q<99 else 6
    lo,hi=T.level_range(mp);L=[(g((hi-lo+1)&255)+lo)&255 for _ in range(cnt)];b,k=T.group_range(mp);t=T.triplet((b+g(k))&255);E=[t[g(len(t))] for _ in range(cnt)]
    tally('random encounter',(w(0x6F4F),[w(0x6F50+i) for i in range(cnt)],[w(0x6F56+i) for i in range(cnt)])==(cnt,E,L),(mp,cnt,E,L))
# world map: levels only (group overrides in FB40 are not modeled)
for _ in range(400):
    ar=r.choice((23,39,55,103,r.randrange(256)));R[0x89]=0;R[0x17]=ar;g=setseed();call(0xEDC2,stops=(0xFB40,))
    q=g(100);cnt=2 if q<24 else 3 if q<48 else 1 if q<72 else 4 if q<96 else 5 if q<99 else 6
    lo,hi=T.level_range(0,ar);L=[(g((hi-lo+1)&255)+lo)&255 for _ in range(cnt)];tally('world levels',[w(0x6F56+i) for i in range(cnt)]==L,(ar,L))
UI=(0xE809,0xE857,0xEA25,0xD6C1,0x8B09,0xF3A0,0x9F39)
xp=lambda c:w(0x6082+c)|w(0x6089+c)<<8|w(0x6090+c)<<16
for _ in range(300):
    np=r.randrange(1,4);ne=r.randrange(1,7);cs=r.sample(range(7),np);P=[r.randrange(1,102) for _ in cs];E=[r.randrange(1,102) for _ in range(ne)]
    pw(0x603B,np);pw(0x6F4F,ne)
    for i,c in enumerate(cs): pw(0x603C+i,c);pw(0x6043+c,P[i]);[pw(t+c,0) for t in(0x6082,0x6089,0x6090)]
    for i in range(ne): pw(0x6F56+i,E[i])
    for i in range(3): pw(0x602E+i,0)
    g=setseed();call(0xE6A9,stub=UI);tot=B.exp_total(sum(P)//np,sum(E)//ne,ne,g)
    tally('victory exp+gil',[xp(c) for c in cs]==[tot//np if P[i]<100 else 0 for i,c in enumerate(cs)] and w(0x602E)|w(0x602F)<<8|w(0x6030)<<16==tot//5,(P,E,tot,[xp(c) for c in cs]))
    clear_equip();c=cs[0];l=r.randrange(1,100);v=r.randrange(60000);pw(0x6F1E,0);pw(0x6043+c,l);pw(0x607B+c,0);pw(0x6082+c,v&255);pw(0x6089+c,v>>8);pw(0x6090+c,0)
    call(0xE8B8,stub=UI);L,V=B.level_up(l,v,T.exp_next)
    ok=w(0x6043+c)==L and xp(c)==V
    if L>l: ok=ok and w2(0x60C1,0x60C8,c)==B.max_hp(T.stats(c+1)['hp'],L)
    tally('level up',ok,(l,v,L,V,w(0x6043+c),xp(c)))
    for i in range(17): pw(0x60CF+i,0)
    g=setseed();at=call(0xEB04,stub=UI,stops=(0xEC60,0xECBF,0xEB38));k=g(100)
    x=0x5FF if k>=15 else (0xEC60,0xEC60,0xEC60,0xEC60,0xECBF,0xECBF,0xEB38,0xEB38)[k&7];tally('drop category',at==x,(k,hex(at)))
# equipment + permanent bonuses
EQ=[T.w5(T.P['equip']+2*i) for i in range(4)];CNT=(55,128,105,58)
def equip(i,k): a=EQ[i]-0x8000+(k-1)*7; return T.B5[a:a+7]
for _ in range(400):
    c=r.randrange(7);tot=[0]*6
    for i,t in enumerate((0x6058,0x605F,0x6066,0x606D)):
        k=r.choice((0,r.randrange(1,CNT[i]+1)));pw(t+c,k)
        if k: tot=[a+b for a,b in zip(tot,equip(i,k))]
    for j,t in enumerate((0x6097,0x609E,0x60A5,0x60AC,0x60B3,0x60BA)):
        v=r.randrange(256);pw(t+c,v);tot[j]+=v*5 if j==0 else v
    call(0xCF20,x=c);tally('equipment bonus',[R[0x400+2*j]|R[0x401+2*j]<<8 for j in range(6)]==tot,tot)
clear_equip()
# attack with equipment counted end to end
for _ in range(200):
    c,pl,e,el,ps,es=setup();pw(0x609E+c,a:=r.randrange(256));k=r.randrange(1,101);pw(0x6074+c,k);pw(0x623B+k,0x81)
    g=setseed();call(0xDBD3);x=B.damage(pl,T.weapon(k)[0],B.stat(ps['atk'],pl)+a,B.stat(es['dfn'],el),1,es['imm'],es['weak'][0],g);tally('party attack+bonus',dmg()==x)
clear_equip()
# world map / map 2D enemy overrides
for _ in range(600):
    mp=r.choice((0,0,0x2D));ar=r.choice((0xAB,0xBA,0xBB,0xC9,0x8B,0x8C,0x8E,r.randrange(256)));R[0x89]=mp;R[0x17]=ar;g=setseed();call(0xEDC2,stops=(0x941A,))
    q=g(100);cnt=2 if q<24 else 3 if q<48 else 1 if q<72 else 4 if q<96 else 5 if q<99 else 6
    lo,hi=T.level_range(mp,ar);L=[(g((hi-lo+1)&255)+lo)&255 for _ in range(cnt)];b,k=T.group_range(mp);t=T.triplet((b+g(k))&255);E=[t[g(len(t))] for _ in range(cnt)]
    E=B.override(mp,ar,lo,E,T.B4);tally('encounter override',[w(0x6F50+i) for i in range(cnt)]==E,(mp,hex(ar),E,[w(0x6F50+i) for i in range(cnt)]))
# targets and enemy spell choice
for _ in range(400):
    pn=r.randrange(1,4);en=r.randrange(1,7);cs=r.sample(range(7),pn);pa=[r.random()<.6 for _ in cs];ea=[r.random()<.6 for _ in range(en)]
    pa[r.randrange(pn)]=True;ea[r.randrange(en)]=True;pw(0x603B,pn);pw(0x6F4F,en)
    for i in range(6): pw(0x6F5C+i,0);pw(0x6F62+i,0)
    for i,c in enumerate(cs): pw(0x603C+i,c);pw(0x604A+c,pa[i]);pw(0x6051+c,0)
    for i in range(en): pw(0x6F5C+i,ea[i])
    g=setseed();call(0xCA1D);tally('enemy target',n.a==B.rand_living(pa,g),(pa,n.a))
    g=setseed();call(0xE01E);tally('enemy heal target',w(0x6F1E)==B.rand_living(ea,g))
    k=r.randrange(pn);pw(0x6F1E,k);call(0xD8DE);tally('retarget party',w(0x6F1E)==B.next_living(pa,k))
    k=r.randrange(en);pw(0x6FC0,k);call(0xDE14);tally('retarget enemy',w(0x6FC0)==B.next_living(ea,k))
    e=r.randrange(1,100);pw(0x6FC0,0);pw(0x6F50,e);mv=T.moves(e)[1:];g=setseed();call(0xD852);x=B.pick_spell(mv,g);tally('enemy spell pick',w(0x6F24)==x,(e,mv,w(0x6F24),x))
# items, growth, drops
for _ in range(300):
    i=r.randrange(1,18);pw(0x6F24,i);call(0xB701);b=T.B4[0xB71C-0x8000+i];tally('item record',(w(0x6F26),w(0x6F25),w(0x6F27))==(b>>4,b&8,b&7))
    if b>>4==0: call(0xE601);tally('heal amount',dmg()==T.HEAL[b&7])
    if b>>4==1: call(0xE614);tally('ether amount',dmg()==T.ETHER[b&7])
    c=r.randrange(7);pw(0x6F1E,0);pw(0x603C,c);mh=r.randrange(4096);hp=r.randrange(mh+1);hl=r.randrange(5000);pw(0x60C1+c,mh&255);pw(0x60C8+c,mh>>8);pw(0x604A+c,hp&255);pw(0x6051+c,hp>>8);R[0x60C]=hl&255;R[0x60D]=hl>>8
    call(0xB07F,a=0);tally('heal clamp',w2(0x604A,0x6051,c)==min(mh,hp+hl));
    pw(0x604A+c,hp&255);pw(0x6051+c,hp>>8);R[0x60C]=hl&255;R[0x60D]=hl>>8;call(0xD3EE);tally('damage clamp',w2(0x604A,0x6051,c)==max(0,hp-hl))
    sl=r.randrange(3);pw(0x6FC0,sl);cm=r.sample(range(7),3)
    for j in range(3): pw(0x603C+j,cm[j])
    for j in range(7): v=r.randrange(4096);pw(0x60C1+j,v&255);pw(0x60C8+j,v>>8)
    n.x=99;call(0xE52F,stub=(0xD41E,0xB07F,0x9681,0x9F6F));x=cm[sl] if B.FIXED else sl
    tally('revive amount',dmg()==w2(0x60C1,0x60C8,x)//4)
    pw(0x603C,c)
    k=r.randrange(1,101);lv=r.randrange(1,21);need=T.use_need('wuse',k,lv);u0=max(0,r.choice((need-2,need-1,need,need+3,r.randrange(500))));pw(0x6074+c,k);pw(0x623B+k,0x80|lv);pw(0x629F+k,u0&255);pw(0x6303+k,u0>>8);pw(0x6F1E,0);pw(0x603C,c)
    call(0xDFA8);tally('weapon use growth',w2(0x629F,0x6303,k)==min(need,u0+1),(k,lv,u0,need))
    k=r.randrange(1,64);lv=r.randrange(1,21);need=T.use_need('suse',k,lv);u0=max(0,r.choice((need-2,need-1,need,r.randrange(500))));pw(0x6F24,k);pw(0x637C+k,lv);pw(0x63BB+k,u0&255);pw(0x63FA+k,u0>>8);call(0xBE41);call(0xE286);tally('spell use growth',w2(0x63BB,0x63FA,k)==min(need,u0+1),(k,lv,u0,need))
    mt=r.randrange(1,8);ml=r.randrange(1,10);v=r.choice((0,r.randrange(2000)));need=T.mat_need(mt,ml) if ml<9 else 0;v=r.choice((v,need,max(0,need-1)));pw(0x607B+c,mt);pw(0x6367+mt,ml);pw(0x636E+mt,v&255);pw(0x6375+mt,v>>8);call(0xE2B8)
    tally('materia use',w2(0x636E,0x6375,mt)==(v+1 if ml<9 else v));pw(0x636E+mt,v&255);pw(0x6375+mt,v>>8)
    for q in range(1,64): pw(0x637C+q,0);pw(0x6439+q,0)
    call(0xEA85);up=ml<9 and v>=need;sid=(mt-1)*9+ml+1
    tally('materia level up',w(0x6367+mt)==ml+up and ([q for q in range(1,64) if w(0x637C+q)]==([sid] if up else [])) and (not up or w(0x6439+sid)==T.B4[0xE9E5-0x8000+sid]),(mt,ml,v,need,w(0x6367+mt)))
    np=r.randrange(1,4);ne=r.randrange(1,7);cs=r.sample(range(7),7);P=[r.randrange(1,100) for _ in cs]
    for j,cc in enumerate(cs): pw(0x603C+j,cc);pw(0x6043+cc,P[cs.index(cc)])
    pw(0x603B,np);pw(0x6F4F,ne)
    for q in range(0x60CF,0x623B): pw(q,0)
    for q in range(0x623B,0x62A0): pw(q,0)
    av=sum(P[:np])//np if B.FIXED else sum(P[:ne])//ne;g=setseed();call(0xEB38,stub=UI)
    cat=g(4);ids,th=T.drop(cat);cn=[b for a,b in th if a<=av] or [th[0][1]];it=ids[g(cn[-1])];got=[q for q in range(0x60CF,0x623B) if w(q)]
    tally('equipment drop',got==[(0x60DF,0x6116,0x6196,0x61FF)[cat]+it],(ne,av,cat,it,[hex(q) for q in got]))
    pw(got[0],0) if got else 0;g=setseed();call(0xEC60,stub=UI);tally('item drop',[q for q in range(0x60CF,0x60E0) if w(q)]==[0x60CF+g(17)])
    pre=set()
    for lo,hi in T.WRANGE: pre|=set(range(lo,lo+r.randrange(hi-lo+1)))
    for q in pre: pw(0x623B+q,1)
    g=setseed();call(0xECBF,stub=UI);cc=cs[g(np)] if np>1 else cs[0];lo,hi=T.WRANGE[cc];own={q for q in range(1,101) if w(0x623B+q)}
    free=[q for q in range(lo,hi) if q not in pre];x={free[0]} if free and T.weapon(free[0])[1]<=P[cs.index(cc)] else set()
    tally('weapon drop',own-pre==x,(cc,own-pre,x))
if B.FIXED: tally('spell PP table',all(T.B4[0x69E5+i]==T.spell(i)['maxpp'] for i in range(1,64)));tally('area ranges',all(T.level_range(0,x)[0]<=T.level_range(0,x)[1] for x in range(255)))
# menu bank 0E: weapon loader (power with level)
def call0E(pc):
    n.lo=0xE;n.hi=0;n.setb();R[0x4F]=0xE;n.sp=0xF0;n.i=1;R[0x1F1],R[0x1F2]=0xFE,5;n.pc=pc
    for _ in range(100000):
        if n.pc==0x5FF: return
        n.step()
    raise SystemExit('stuck 0E')
for _ in range(200):
    k=r.randrange(1,101);lv=r.randrange(1,21);pw(0x6F24,k);pw(0x623B+k,0x80|lv);call0E(0x94F8);v=T.weapon(k)[0]+T.weapon(k)[2]*(lv-1)
    tally('menu weapon power',w(0x6F25)==(min(255,v) if B.FIXED else v&255),(k,lv))
    k=r.randrange(1,101);v=r.randrange(246,256);g=T.weapon(k)[2];pw(0x6F25,v);pw(0x6F27,g)
    n.lo=0xE;n.hi=0;n.setb();n.sp=0xF0;n.pc=0xDAD5
    while n.pc!=0xDADF: n.step()
    tally('menu weapon level up',w(0x6F25)==(min(255,v+g) if B.FIXED else (v+g)&255))
# field items (0E:A7E5 handlers 4-9), screen routines stubbed
for _ in range(120):
    t=r.randrange(6);c=r.randrange(7);u0=r.choice((0,5,199,200,201));mh=r.randrange(3000)
    pw(0x6F1F,0);pw(0x603C,c);tb=(0x6097,0x609E,0x60A5,0x60AC,0x60B3,0x60BA)[t]+c;pw(tb,u0);pw(0x60C1+c,mh&255);pw(0x60C8+c,mh>>8);pw(0x6F24,12);pw(0x60CE+12,9)
    n.lo=0xE;n.hi=0;n.setb();n.sp=0xF0;n.pc=(0xA89D,0xA8C8,0xA8F3,0xA91E,0xA949,0xA974)[t]
    while n.pc!=0xA753:
        if n.pc==0xB225: n.pc=((R[0x100+(n.sp+1&255)]|R[0x100+(n.sp+2&255)]<<8)+1)&0xFFFF;n.sp+=2;continue
        n.step()
    up=u0<200;tally('field stat item',w(tb)==u0+up and w(0x60CE+12)==9-up and w2(0x60C1,0x60C8,c)==mh+(250 if up and t==0 else 0))
for k,(a,b) in res.items(): print('%-20s %d/%d'%(k,a,b))
