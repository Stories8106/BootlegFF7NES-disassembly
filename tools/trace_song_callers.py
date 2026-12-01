"""trace_song_callers.py [FRAMES]   power on in tools/emu (no input) and print every play-song (03:9D18) and play-effect
(03:9CFE) call with A and the return addresses on the stack (the code that asked for it). FF7_ROM picks the ROM."""
import sys,os
T=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T)
import check_sfx as X
class N(X.N):
    def step(s):
        if s.b==3 and s.pc in (0x9D18,0x9CFE):
            st=[s.ram[0x100+((s.sp+i)&0xFF)] for i in range(1,9)]
            print('frame %d %s A=%d  stack %s'%(s.f,'song' if s.pc==0x9D18 else 'effect',s.a,' '.join('%04X'%((st[i+1]<<8|st[i])+1) for i in range(0,8,2))))
        super().step()
n=N();fr=int(sys.argv[1]) if len(sys.argv)>1 else 400
for f in range(fr): n.frame()
