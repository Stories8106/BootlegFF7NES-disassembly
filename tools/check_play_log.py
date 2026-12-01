"""check_play_log.py [out/play/log.json]   Ph6: look for logic gaps in a tools/autoplay.py session.
Everything the bot saw is checked against what the decoders say the game can do:
  scripts   every script pointer ($A7) seen in field modes 00/02 is an instruction start of a decoded script
            (decode_scripts.entries + run) or inside one's message text, in bank 0 or 2 (the mode doesn't say which)
  maps      every map change is a decoded door (check_doors TH 'D' record to that map) or a script map change
            (op 05 TAKE_DOOR / anything after FADE_OUT), or the game-over return to map 00
  battles   random battles ($7E != 0): every enemy is in one triplet of the map's groups (05:F940 -> F13F);
            scripted ($7E = 0): the enemy list is a formation (05:C048) named by a decoded op 13 BATTLE
  flags     every flag set is the argument of a decoded op 06 SET_FLAG, every flag cleared of op 07 CLEAR_FLAG
            (except the mass clear when the game returns to the title)"""
import sys,os,json,collections
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);os.chdir(os.path.dirname(T_))
import decode_scripts as DS, check_doors as CD, decode_battle as B
from rom import bank
B5=bank(5);B4=bank(4)
def formation(f): return [e for e in B5[0x4048+12*f+4:0x4048+12*f+8] if e]
def overrides():
    """enemies the FB40 override (04, battle_model.override) can put in a random battle on the world map and map 2D;
    ids 256+ in, so whatever it passes through unchanged is dropped"""
    import battle_model as BM;out={}
    for m in (0,0x2D):
        s=set()
        for area in range(256):
            for lo in (0,0x29,0x2C):
                for f in range(256): s|={e for e in BM.override(m,area,lo,[256+f,256+(f^1)]*2,B4) if e<256}   # map 2D picks by each
                                                     # enemy's own bit 0 (the first only sets the pair): [36,36,39] -> [59,59,37]
        out[m]=s
    return out
OVR=overrides()
def enc6():
    """04:FAEA (after FB40): page = 06:A600[map], or 06:A700[screen area $17] on the world map; if nonzero every enemy is
    replaced from the 32 bytes at 06:page00 (index (first & 0F)*2, alternating). Area isn't logged: world = all areas"""
    b6=bank(6);t=lambda a:b6[a-0x8000];out={}
    pg=lambda p:{t((p<<8)+i) for i in range(32)}
    for m in range(1,0xA5):
        if t(0xA600+m): out[m]=pg(t(0xA600+m))
    out[0]=set().union(*[pg(t(0xA700+a)) for a in range(256) if t(0xA700+a)])
    return out
ENC6=enc6()
def decoded():
    starts={0:set(),2:set()};spans={0:[],2:[]};setf=set();clrf=set();forms=set()
    for b in (0,2):
        for k,i,p in DS.entries(b):
            ins,bad=DS.run(b,p)
            for j,(a,op,g) in enumerate(ins):
                starts[b].add(a);n=(ins[j+1][0] if j+1<len(ins) else a+1)-a;spans[b].append((a,a+n))
                if op in (0x06,0x28): setf.add(g[0])                 # 28 MSG_ONCE: message once, sets flag [1] (00:6D, 68F Card: 6E)
                if op==0x07: clrf.add(g[0])
                if op==0x13: forms.add(g[0])
    B0=bank(0);setf|={B0[0x9F09-0x8000+5*j] for j in range(15)}   # Bone Village dig spots D3-E1: native code 00:9E43 (table 9F09)
    return starts,spans,setf,clrf,forms
def main(fn):
    L=json.load(open(fn));ev=L['events'];starts,spans,setf,clrf,forms=decoded();gaps=[];out=[]
    say=out.append
    # scripts
    seen=collections.Counter();odd=collections.Counter();other=0     # the field mode does not tell the bank (bank 0 scripts run in mode 02 too): try both
    for mode,a,n in L['scripts']:
        b=0 if mode==0 else 2;hit=[x for x in (b,2-b) if a in starts[x] or any(s<=a<e for s,e in spans[x])]
        if hit: seen[(hit[0],a)]+=n;other+=hit[0]!=b
        else: odd[(b,a)]+=n
    say('script pointers: %d distinct seen, %d inside decoded scripts (%d of them only in the other bank than the mode suggests), %d outside'%(len(seen)+len(odd),len(seen),other,len(odd)))
    for (b,a),n in sorted(odd.items()): gaps.append('script pointer %02X:%04X (%d frames) is not in any decoded script'%(b,a,n))
    # maps, flags, battles in order
    prev=None;nm=nb=nf=0;fl=set();title_clear=False;gos=[];died_on=None
    for e in ev:
        if e[0]=='map':
            m=e[1]
            if prev is not None and m!=prev:
                nm+=1
                doors={r[1] for k,t,x,y,i,r in CD.TH[prev] if k=='D'} if prev<len(CD.TH) else set()
                if m in doors: pass
                elif m==0 and title_clear: pass
                elif prev==0 and nm==1: pass                                     # New Game from the title screen
                else: gaps.append('map %02X -> %02X: no decoded door between them (script warp?)'%(prev,m))
            died_on=prev;prev=m;title_clear=False
        elif e[0]=='flag':
            _,f,v,m=e;nf+=1
            if v and f not in setf: gaps.append('flag %02X set on map %02X: no decoded SET_FLAG %02X'%(f,m,f))
            if not v:
                if f in clrf: pass
                else: title_clear=True                                        # cleared together on game over / title
        elif e[0]=='battle':
            _,m,en,rnd=e;nb+=1
            if not en: continue
            if rnd:
                st,n=B.group_range(m);tr=[set(B.triplet(g)) for g in range(st,st+n)]
                if m in OVR and set(en)<=OVR[m]: continue                  # FB40 override (world special areas, map 2D)
                if m in ENC6 and set(en)<=ENC6[m]: continue                # 04:FAEA bank 6 replacement tables
                if not any(set(en)<=t for t in tr): gaps.append('random battle on map %02X: enemies %s not in one group %s'%(m,en,[sorted(t) for t in tr]))
            else:
                fs=[f for f in forms if sorted(formation(f))==sorted(en)]
                if not fs: gaps.append('scripted battle on map %02X: enemies %s match no op 13 formation'%(m,en))
        elif e[0]=='gameover': gos.append(died_on if e[1]==0 and died_on is not None else e[1]);prev=None   # the 'map 00' event came first
    if gos: say('game overs: %d (state reloaded each time), by map: %s'%(len(gos),', '.join('%02X x%d'%(m,n) for m,n in sorted(collections.Counter(gos).items()))))
    maps=[e[1] for e in ev if e[0]=='map']
    say('map changes: %d; maps seen: %s'%(nm,' '.join('%02X'%m for m in sorted(set(maps)))))
    say('flag changes: %d (reloads included); distinct flags set: %s'%(nf,' '.join('%02X'%f for f in sorted({e[1] for e in ev if e[0]=='flag' and e[2]}))))
    say('battles: %d (%d random, %d scripted)'%(nb,sum(1 for e in ev if e[0]=='battle' and e[3]),sum(1 for e in ev if e[0]=='battle' and not e[3])))
    say('frames played: %d'%L.get('frames',L.get('f',0)))
    say('logic gaps: %d'%len(gaps));out+=['  '+g for g in gaps]
    print('\n'.join(out));return gaps
if __name__=='__main__': main(sys.argv[1] if len(sys.argv)>1 else 'out/play/log.json')
