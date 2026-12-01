"""Run a field script from any opcode address in Nestopia (temporary hooked ROM copy). check_run.py <addr> [flags]  FR frames, EV shot interval; FF7_ROM/NESTOPIA_CORE as usual"""
import sys,os,tempfile
sys.path.append('tools')
from rom import DATA
from nestopia import Nestopia
EV=int(os.environ.get('EV',150));A=int(sys.argv[1],16);d=bytearray(DATA);o=lambda a:16+a-0x8000
H=0xE7B0;code=bytes.fromhex('2036eaade07ff015a9008de07fade17f85a7ade27f85a8a9004cd98860'.replace('f015','f014'))
d[o(H):o(H)+len(code)]=code;assert d[o(0xE9B5):o(0xE9B8)]==bytes.fromhex('2036ea');d[o(0xE9B6):o(0xE9B8)]=bytes([H&255,H>>8])
i=tempfile.NamedTemporaryFile(suffix='.nes',delete=False);i.write(d);i.close();n=Nestopia(i.name);os.unlink(i.name)
for f in range(1400):
    k=['start'] if 300<=f<306 or 780<=f<786 else ['A'] if 400<f<1150 and f%60<5 else []
    n.frame(1,k)
W=n.wram;R=n.ram;W[0x2E],W[0x2F],W[0x30]=0x40,0x0D,3
print('before: map',R[0x89],'bank',R[0x4F],'gil',W[0x2E]|W[0x2F]<<8|W[0x30]<<16,'BA',R[0xBA])
for x in sys.argv[2:]: x=int(x,16)-1;W[x>>3]|=1<<(x&7)
W[0x1FE1],W[0x1FE2]=A&255,A>>8;W[0x1FE0]=1
for f in range(int(os.environ.get('FR',900))):
    n.frame(1,['A'] if f%30<4 else [])
    if (f+1)%EV==0: n.shot('out/run_%d.png'%f);b0=R[0xBA];n.frame(0);print(f,'map',R[0x89],'gil',W[0x2E]|W[0x2F]<<8|W[0x30]<<16,'DE',hex(R[0xDE]),'left',R[0xDD],'A7',hex(R[0xA7]|R[0xA8]<<8),'frames counted',(R[0xBA]-b0)&255,'bank',hex(R[0x4F]))
