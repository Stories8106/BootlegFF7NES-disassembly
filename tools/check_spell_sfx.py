"""check_spell_sfx.py [BATTLES]   run time check of what plays sound effects in battle: fight BATTLES (default 8) random
battles on the world map in tools/emu (pressing A: party attacks, enemies attack or cast), and log every effect started
(03:9CFE, A) with the code that asked for it (04:A2C2 script byte, 04:A2EA element table, others by address) and, for
spells, the spell number in 6FCB. Checks that each spell's effect is ElementSfx[(spell-1)/9]."""
import sys,os,collections,random
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
import check_sfx as X, late_game as L, check_areas as AR
from rom import bank
EL=list(bank(4)[0xA2F5-0x8000:0xA2F5-0x8000+7])
class N(X.N):
    def __init__(s): super().__init__();s.log=[];s.caller=None
    def step(s):
        if s.b==4 and s.pc in (0xA2C2,0xA2EA,0xB962,0xB96C,0xB976,0xD4FB,0xDE68,0xDEF0,0xE584): s.caller=s.pc
        if s.b==3 and s.pc==0x9CFE: s.log.append((s.f,s.a,s.caller,s.wram[0xFCB]));s.caller=None
        super().step()
X.N=N
nb=int(sys.argv[1]) if len(sys.argv)>1 else 8
R=AR.regions(0);c=[q for q in R if sum((q[0]+d,q[1]+e) in R for d in range(-2,3) for e in range(-2,3))>=22]
who=collections.Counter();bad=[];spells=collections.Counter();fought=0
for x,y in random.Random(11).sample(c,nb*3):
    if fought>=nb: break
    px,py=(x*16-0x80)%4096,(y*16-0x70)%3840;n=X.boot(L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240,level=20))
    for i in range(2600):
        n.keys=(0x80,0x20,0x40,0x10)[(i//48)%4];n.frame()
        if n.ram[0x4F]==4: break
    if n.ram[0x4F]!=4: continue
    fought+=1;n.log=[]
    for i in range(4000): n.keys=1 if i%30<4 else 0;n.frame()
    for f,a,cl,sp in n.log:
        k='%02X'%a+(' from 04:%04X'%cl if cl else ' from elsewhere');who[k]+=1
        if cl in (0xA2C2,0xA2EA):
            spells[(sp,a)]+=1
            if cl==0xA2C2 or sp==0x40 or EL[(sp-1)//9]!=a: bad.append((sp,a,cl))
print('battles fought:',fought)
for k,v in sorted(who.items()): print('  effect %s: %d'%(k,v))
print('spells seen (spell number: effect):',', '.join('%d: %d x%d'%(sp,a,v) for (sp,a),v in sorted(spells.items())))
print('OK: every spell played ElementSfx[(spell-1)/9]' if not bad else 'MISMATCH %s'%bad)
