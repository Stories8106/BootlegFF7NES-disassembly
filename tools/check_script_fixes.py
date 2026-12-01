"""tools/emu: 00:E200 result for every map id and the op 04 handler's sound hook, original vs fixed ROM (run with each FF7_ROM and diff)"""
import sys,importlib.util as u
sys.path.append('tools')
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m);n=m.NES()
for f in range(1200):
    n.keys=8 if 300<=f<306 or 780<=f<786 else 1 if 400<f<1150 and f%60<5 else 0
    n.frame()
assert n.b==0,n.b
n.p0=0
def call(pc,stop):
    n.ram[0x100+n.sp]=1;n.ram[0x100+(n.sp-1&255)]=0x22;n.sp=n.sp-2&255;n.pc=pc
    for _ in range(300):
        n.step()
        if n.pc in stop: return n.pc
    raise SystemExit('lost')
def carry():
    for k in('c','C'):
        if hasattr(n,k): return int(bool(getattr(n,k)))
    return n.p&1
out=[]
for y in range(256): n.ram[0x89]=y;call(0xE200,(0x123,));out.append(carry())
print('E200',out)
h=n.r(0x8921)|n.r(0x8922)<<8
for lo,hi in((8,0xA7),(9,0xA7),(8,0xA6),(0x14,0xA3)):
    n.ram[0xA7],n.ram[0xA8]=lo,hi;r=call(h,(0xFC26,0x8A53));print('%02X%02X -> %04X A=%02X'%(hi,lo,r,n.a));n.sp=0xF0
