"""check_formation.py <id>: play one scripted formation in tools/emu (attack only) and log turns, spells and damage."""
import sys,importlib.util as u
sys.path.append('tools')
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m)
K=[(300,8,6),(420,1,6),(540,1,6),(660,1,6),(780,8,6),(960,1,6),(1080,1,6),(1200,16,200),(1500,64,100),(1700,4,6),(1900,8,6),(2100,1,6)]
F=int(sys.argv[1]);n=m.NES();base=n.step;log=[];dam=[]
def step():
    if n.b==4:
        if n.pc==0xBFAF and not log: n.ram[0x52]=F;n.ram[0x7E]=0;log.append(1)
        if n.pc==0xD109: e=n.wram[0xFC0];log.append(('turn',e,n.wram[0xFC1]))
        if n.pc==0xD8FB: log.append(('spell',n.wram[0xF24]))
        if n.pc==0xD437: log.append(('hit',n.ram[0x60C]|n.ram[0x60D]<<8))
        if n.pc==0xDBA7: log.append(('party hit',n.wram[0xFC0],n.ram[0x60C]|n.ram[0x60D]<<8))
        if n.pc==0xC019: log.append('LOSE')
        if n.pc==0xC027: log.append('WIN')
    base()
n.step=step
for f in range(9000):
    n.keys=0
    for a,b,l in K:
        if a<=f<a+l:n.keys=b
    if f>2100 and f%40<5:n.keys=1
    n.frame()
    if f==2400:
        n.shot('out/f%d.png'%F);print('party',list(n.wram[0x3B:0x40]),'n',n.wram[0xF4F],list(n.wram[0xF50:0xF54]))
    if len(log)>60 or 'WIN' in log or 'LOSE' in log:break
print(f,log)
