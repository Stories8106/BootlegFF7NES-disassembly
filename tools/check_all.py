"""Emulator checks: choice/banner layouts, portraits (CHR+OAM), and script opcode boundaries."""
import sys,importlib.util as u
sys.path.append('tools')
import decode_dialogue as D, decode_scripts as C, extract_portraits as P
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m)
KEYS=lambda f:8 if 300<=f<306 else (1 if f>420 and f%20<4 else 0)
def box(kind,s,i):
    n=m.NES();got=[];st=[0];base=n.step
    def step():
        if n.b==3:
            if n.pc==0x8C5C and not st[0]:
                st[0]=1;n.ram[0x56]=s;n.a=i;n.ram[0xD9]=0xFF;n.pc={'choice':0x9AA7,'banner':0x9C01}[kind]
            elif st[0]==1 and n.pc in(0x92AF,0x92C8): got.append((n.ram[0x42],n.ram[0x0D]))
            elif st[0]==1 and n.pc in(0x9AF3,0x9C2F): st[0]=2
        base()
    n.step=step
    for f in range(1500):
        n.keys=KEYS(f);n.frame()
        if st[0]==2:break
    b,t,ps=D.table(s);e=getattr(D,kind)(b,ps[i])
    print(kind,s,i,'OK' if got==e and st[0]==2 else 'DIFF',len(got),len(e),''.join(chr(c) if 32<=c<127 else '.' for _,c in e));return got==e and st[0]==2
def port(i):
    n=m.NES();st=[0];base=n.step;r=[]
    def step():
        if n.b==3 and n.pc==0x96E5 and not st[0]: n.a=i;st[0]=1
        elif n.b==3 and n.pc==0x9800 and st[0]==1: st[0]=2
        base()
    n.step=step
    for f in range(900):
        n.keys=KEYS(f);n.frame()
        if st[0]==2:break
    at,t=P.portrait(i);ok=bytes(n.chr[0x1F00:0x2000])==t and [n.ram[0x2B0+k*4+2]&3 for k in range(16)]==[at[k//4]&3 for k in range(16)]
    if i==1: open('out/objpal.bin','wb').write(bytes(n.pal[16:32]))
    print('portrait',i,'OK' if ok else 'DIFF');return ok
def ops(frames=2400):
    n=m.NES();seen={0:set(),2:set()};base=n.step
    def step():
        for b,pc in((0,0x88E8),(2,0x8C38)):
            if n.b==b and n.pc==pc and n.ram[0xA8]>=0x80: seen[b].add((n.ram[0xA8]<<8|n.ram[0xA7],n.a))
        base()
    n.step=step
    K={300:8,420:1,540:1,660:1,780:8,960:1,1080:1,1700:4,1900:8,2100:1,**{f:0x10 for f in range(1200,1400,6)},**{f:0x40 for f in range(1500,1600,6)}}
    for f in range(frames):
        n.keys=0
        for F,B in K.items():
            if F<=f<F+6:n.keys=B
        n.frame()
    for b in(0,2):
        st={a for k,i,q in C.entries(b) for a,_,_ in C.run(b,q)[0]}
        miss=[('%04X'%a,'%02X'%o) for a,o in sorted(seen[b]) if a not in st]
        print('opcodes executed bank %02X: %d, not on a decoded boundary: %s'%(b,len(seen[b]),miss))
if __name__=='__main__':
    ch=[]
    for b in(0,2):
        for k,i,q in C.entries(b):
            for a,op,g in C.run(b,q)[0]:
                if op in(0x1A,0x23) and (g[0],g[1]) not in ch: ch.append((g[0],g[1]))
    print('choice strings',len(ch)); r=[box('choice',*x) for x in ch[::max(1,len(ch)//4)][:4]]
    r+=[box('banner',15,i) for i in(1,5,20)]
    r+=[port(i) for i in(0,1,8,22,35,61,70)]
    ops();print(sum(r),'/',len(r))
