"""replay_crash.py STATE.bin KEYS [N]   replay a tools/autoplay.py crash record in Nestopia: load the state, press the logged
keys one frame at a time (N frames, default all), print mode/map/PRG bank registers per frame, save the last frame as PNG
and RAM+WRAM next to the state (.png, .ram)."""
import sys,os
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);os.chdir(os.path.dirname(T_))
from nestopia import Nestopia
st,kf=sys.argv[1],sys.argv[2]
n=Nestopia('rom/ff7_demake.nes');n.load(open(st,'rb').read())
keys=[l.split() for l in open(kf).read().split('\n')[:-1]]
N=int(sys.argv[3]) if len(sys.argv)>3 else len(keys)
for i,k in enumerate(keys[:N]):
    R=n.ram;print(i,' '.join(k) or '-','mode %02X map %02X 7E %02X 52 %02X'%(R[0x4F],R[0x89],R[0x7E],R[0x52]),flush=True)
    n.frame(1,k)
n.shot(st[:-4]+'_end.png');open(st[:-4]+'_end.ram','wb').write(bytes(n.ram)+bytes(n.wram));print('done',N)
