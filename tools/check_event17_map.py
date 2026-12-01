"""Warp to a map in Nestopia with flags set, optionally feed keys: check_event17_map.py <10-byte door record hex> <flags,comma> <key script F:BTN:LEN,...> out.png"""
import sys,os,tempfile
sys.path.append('tools')
from rom import DATA
from nestopia import Nestopia
import decode_objects as O
d=bytearray(DATA);o=lambda a:16+a-0x8000
H=0xE7B0;code=bytes.fromhex('2036eaade07ff014a9008de07fade17f85a7ade27f85a8a9004cd98860')
d[o(H):o(H)+len(code)]=code;d[o(0xE9B6):o(0xE9B8)]=bytes([H&255,H>>8])
p=O.maps()[1]-0x8000+16+0x8000;d[p:p+10]=bytes.fromhex(sys.argv[1])
i=tempfile.NamedTemporaryFile(suffix='.nes',delete=False);i.write(d);i.close();n=Nestopia(i.name);os.unlink(i.name)
for f in range(1400):
    k=['start'] if 300<=f<306 or 780<=f<786 else ['A'] if 400<f<1150 and f%60<5 else []
    n.frame(1,k)
W=n.wram;R=n.ram;W[0x2E],W[0x2F],W[0x30]=0x40,0x0D,3
for x in filter(None,sys.argv[2].split(',')): x=int(x,16)-1;W[x>>3]|=1<<(x&7)
W[0x1FD0],W[0x1FD1]=5,0;W[0x1FE1],W[0x1FE2]=0xD0,0x7F;W[0x1FE0]=1
n.frame(300);n.shot(sys.argv[4]+'0.png')
pr=lambda t:print(t,'map %02X'%R[0x89],'gil',W[0x2E]|W[0x2F]<<8|W[0x30]<<16,'player',bytes(R[0x300:0x30A]).hex(' '),'a2',bytes(R[0x314:0x31E]).hex(' '),flush=True)
pr('start')
K=[(int(a),b,int(c)) for a,b,c in(x.split(':') for x in sys.argv[3].split(',') if x)]
for f in range(max([a+c for a,b,c in K]+[0])+200):
    n.frame(1,[b for a,b,c in K if a<=f<a+c])
    if f%60==59: n.shot(sys.argv[4]+'1.png');pr(f)
