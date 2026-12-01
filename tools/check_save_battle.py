"""Save from the menu, fight the first battle, check whether the three save copies survive (Nestopia)."""
import sys;sys.path.append('tools')
import late_game as L
# real new game: save from menu, then first scripted/random fights, then look at the copies
from nestopia import Nestopia
n=Nestopia(L.ROM);W=n.wram
def play(a,f1):
    for f in range(f1): n.frame(1,[k for s,k,l in a if s<=f<s+l])
play([(300,'start',6),(780,'start',6)]+[(400+60*i,'A',5) for i in range(13)],1400)
play([(5,'start',6)]+[(100+25*i,'down',4) for i in range(5)]+[(260,'A',5)],700)
sv=bytes(W[:0x2000]);print('after save',[L.S.valid(sv,s) for s in range(3)])
play([(5,'B',5),(60,'up',200)],400)
for i in range(260):
    play([(0,'A',5)],25)
    if n.ram[0x4F]==4 and not hasattr(n,'sb'): n.sb=1;print('battle at',i)
    if hasattr(n,'sb') and n.ram[0x4F]==0: break
    if not hasattr(n,'sb') and i%6==5: play([(0,'up',60)],70)
d=bytes(W[:0x2000]);print('after battle',[L.S.valid(d,s) for s in range(3)],[('%04X'%(0x6000+a),sv[a],d[a]) for a in range(0x500,0x2000) if sv[a]!=d[a] and (0x500<=a<0x800 or 0x1000<=a<0x2000)][:40])
