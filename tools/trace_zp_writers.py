"""trace_zp_writers.py ADDR[,ADDR..] F0 F1 [--rng]   replay check_fix_divergence.py's run (title, Continue, walk) and print every write to
the given RAM addresses between frames F0 and F1 as frame bank:pc addr=value. --rng also prints each call of the
bank-0 random routine 00:E545 (cycles since the frame's NMI, seed $B5:$BA it reads). FF7_ROM picks the ROM."""
import sys,os
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
import check_sfx as X, late_game as L, check_areas as AR, random
W={int(a,16) for a in sys.argv[1].split(',')};f0,f1=int(sys.argv[2]),int(sys.argv[3])
class N(X.N):
    def wr(s,a,v):
        if a in W and f0<=s.f<=f1: print(s.f,'%02X:%04X'%s.cur,'%04X=%02X'%(a,v))
        super().wr(a,v)
    def nmi(s): s.c0=s.cyc;super().nmi()
    def step(s):
        if RNG and s.b==0 and s.pc==0xE54D and f0<=s.f<=f1: print(s.f,'rand at +%d cycles, seed %02X%02X'%(s.cyc-getattr(s,'c0',0),s.ram[0xB5],s.ram[0xBA]))
        super().step()
RNG='--rng' in sys.argv
R=AR.regions(0);c=[q for q in R if sum((q[0]+d,q[1]+e) in R for d in range(-2,3) for e in range(-2,3))>=22]
x,y=random.Random(5).sample(c,8)[0];px,py=(x*16-0x80)%4096,(y*16-0x70)%3840
sav=L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240,level=20);n=N()
for f in range(760):
    if f==30:
        for i,v in enumerate(sav): n.wram[i]=v
    n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0;n.frame()
for i in range(f1-759):
    n.keys=(0x80,0x20,0x40,0x10)[(i//48)%4];n.frame()
