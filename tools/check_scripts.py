"""Run a script from a given opcode address on the first field map and log opcodes fetched (tools/emu). check_scripts.py <bank> <addr> [flags set]"""
import sys,importlib.util as u
sys.path.append('tools')
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m)
A=int(sys.argv[2],16);FL=[int(x,16) for x in sys.argv[3:]];n=m.NES();base=n.step;st=[0];log=[];end=[]
def step():
    if n.b==0:
        if n.pc==0xE9B5 and not st[0] and fr>1150:
            st[0]=1;n.ram[0xA7],n.ram[0xA8]=A&255,A>>8
            for f in FL: n.wram[(f-1)>>3]|=1<<((f-1)&7)
            n.a=0;sp0=n.sp;n.ram[0x100+n.sp]=0xE9;n.ram[0x100+(n.sp-1&255)]=0xB4;n.sp=n.sp-2&255;n.pc=0x88D9
        elif st[0]==1 and n.pc==0x88E8: log.append(('%04X'%(n.ram[0xA8]<<8|n.ram[0xA7]),'%02X'%n.r(n.ram[0xA8]<<8|n.ram[0xA7])))
        elif st[0]==1 and n.pc==0xE9B5: st[0]=2;end.append(fr)
    base()
n.step=step
for fr in range(2600):
    n.keys=8 if 300<=fr<306 or 780<=fr<786 else 1 if fr>400 and fr<1150 and fr%60<5 else (1 if fr>1300 and fr%30<4 else 0)
    try: n.frame()
    except RuntimeError as e: print('STOP',e,'last opcodes',log[-12:]);break
    if st[0]==2 and fr>end[0]+120: break
n.shot('out/script.png');print('state',st,'end frame',end,'ops',log,'bank',n.ram[0x4F],'map',n.ram[0x89])
