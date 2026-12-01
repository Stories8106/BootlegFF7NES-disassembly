"""check_state.py [scenario ...]   Ph5: the game state 6000-64FF (save_format.FIELDS) read from Nestopia's memory.
Scenarios (default all):
  newgame  real boot -> New Game; every field compared with what the new-game tables predict (00:D4F8 levels and
           equipment, spells known and PP from 00:946D, items and gil from 00:E944, max HP from bank 05 stats)
  display  numbers the menus show (main, Status x3, Magic, Item) read off the frame with screen_text.py vs the bytes
  potion herodrink equip party shop walk battle magic chest script save
           from made saves (late_game.make): after each action the bytes that changed are listed by field; a change
           outside the fields that action may touch is a failure, and its own numbers are checked
           (check_state_events.py).
Report: out/check_state.txt. FF7_ROM picks the ROM."""
import sys,os
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);os.chdir(os.path.dirname(T_))
import save_format as S, late_game as L, decode_battle as T, battle_model as B
from rom import bank
from nestopia import Nestopia
b0=bank(0);F=S.FIELDS;out=open('out/check_state.txt','w');FAIL=[]
def say(*a):
    t=' '.join(str(x) for x in a);print(t,flush=True);out.write(t+'\n')
def ok(cond,what,extra=''):
    say(('ok   ' if cond else 'FAIL ')+what+(('  '+str(extra)) if extra!='' else ''))
    if not cond: FAIL.append(what)
def field_of(a):
    for f,(s,n,_) in F.items():
        if s<=a<s+n: return f,a-s
    return '?%04X'%a,0
def diff(a,b,lo=0x6000,hi=0x6500):
    D={}
    for x in range(lo,hi):
        if a[x-0x6000]!=b[x-0x6000]: f,i=field_of(x);D.setdefault(f,[]).append((i,a[x-0x6000],b[x-0x6000]))
    return D
def show(D): return '; '.join('%s %s'%(f,' '.join('[%d]%d->%d'%c for c in v[:8])+(' ...+%d'%(len(v)-8) if len(v)>8 else '')) for f,v in D.items())
def g(m,f,k=0): return m[F[f][0]-0x6000+k]
def u24(m,f): a=F[f][0]-0x6000;return m[a]|m[a+1]<<8|m[a+2]<<16

EQ=[T.w5(T.P['equip']+2*k) for k in range(4)]
def field_maxhp(c,lv,eq,bonus=0):
    """00:D530 (field): stat(base, lv) + 15 (D626) + lv + 15, + byte 0 (HP) of each worn piece's record (D675).
    The battle formula for enemies (04:C8F3, battle_model.max_hp) adds only 5."""
    base=T.stats(c+1)['hp'];v=(base*lv//50+(lv>=100))+15+lv+15
    for k,i in enumerate(eq):
        if i: v+=T.B5[EQ[k]-0x8000+7*(i-1)]
    return v&0xFFFF
def newgame():
    say('== newgame: real boot, title -> New Game, intro played with A')
    n=Nestopia(L.ROM);W=n.wram
    def play(a,f1):
        for f in range(f1): n.frame(1,[k for s,k,l in a if s<=f<s+l])
    play([(300,'start',6),(780,'start',6)]+[(400+60*i,'A',5) for i in range(13)],1400)
    say('  now: bank %X map %02X'%(n.ram[0x4F],n.ram[0x89]));m=bytes(W[:0x500]);n.shot('out/state_newgame.png')
    P={}                                                       # predicted bytes, address -> value
    def put(f,k,v): P[F[f][0]+k]=v
    t=b0[0xD4F8-0x8000:0xD4F8-0x8000+56]
    for c in range(7):
        r=t[8*c:8*c+8];put('party',c,c);put('level',c,r[0])
        for k,f in enumerate(('helmet','armor','arm','accessory','weapon','materia')): put(f,c,r[1+k])
        if r[5]: put('weapons',r[5]-1,1)
        if r[6]:
            put('materia_level',r[6]-1,r[7])
            for s in range((r[6]-1)*9,(r[6]-1)*9+r[7]): put('spell_level',s,1);put('spell_pp',s,b0[0x946D-0x8000+s])
        hp=field_maxhp(c,r[0],r[1:5])
        for f,v in (('maxhp_lo',hp&255),('maxhp_hi',hp>>8),('hp_lo',hp&255),('hp_hi',hp>>8)): put(f,c,v)
    put('party_count',0,1);put('items',0,10);put('items',9,5);put('items',7,5)
    bad=[(a,P[a],m[a-0x6000]) for a in sorted(P) if m[a-0x6000]!=P[a]]
    ok(not bad,'%d predicted bytes (party, levels, equipment, weapons owned, materia levels, spells known + PP, HP, items) match'%len(P),
       ' '.join('%s[%d] want %d got %d'%(*field_of(a),w,v) for a,w,v in bad[:12]))
    other={}
    for a in range(0x6000,0x6500):
        if a not in P and m[a-0x6000]: f,i=field_of(a);other.setdefault(f,[]).append((i,m[a-0x6000]))
    say('  other non-zero bytes (set by the intro, not by NewGame): '+'; '.join('%s %s'%(f,' '.join('[%d]=%d'%c for c in v[:10])) for f,v in other.items()))
    allowed={'flags','stage_counter','script_counter','encounter_steps','encounter_armed','scratch','chests'}
    ok(set(other)<=allowed,'nothing else is non-zero after the intro',set(other)-allowed)
    fl=[8*i+b+1 for i in range(32) for b in range(8) if m[i]>>b&1];say('  story flags set by the intro:',fl)
    ok(g(m,'gil')==0 and g(m,'gil',1)==0 and g(m,'gil',2)==0,'gil 0')
    return n

if __name__=='__main__':
    import check_state_events as E
    which=sys.argv[1:] or ['newgame']+E.ALL
    if 'newgame' in which: newgame()
    ev=[w for w in which if w in E.ALL]
    if ev: E.run(say,ok,diff,show,g,u24,ev)
    say('%d failures%s'%(len(FAIL),': '+'; '.join(FAIL) if FAIL else ''))
