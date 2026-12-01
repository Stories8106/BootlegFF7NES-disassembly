"""Force messages in tools/emu (hook 03:9147) and compare every (cursor,char) draw with decode_dialogue.layout."""
import sys,os,importlib.util as u
sys.path.append('tools')
import decode_dialogue as D
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m)
def run(s,i):
    n=m.NES();got=[];st={'on':0};base=n.step
    def step():
        if n.b==3:
            if n.pc==0x9147 and not st['on']: st['on']=1;n.ram[0x56]=s;n.a=i
            elif st['on']==1 and n.pc in(0x92AF,0x92C8): got.append((n.ram[0x42],n.ram[0x0D]))
            elif n.pc==0x91F6 and st['on']==1: st['on']=2
        base()
    n.step=step
    for f in range(3000):
        n.keys=8 if 300<=f<306 else (1 if f>420 and f%20<4 else 0)
        n.frame()
        if st['on']==2:break
    return got,st['on']
ok=0;import random
R=random.Random(7);cases=[]
for s in range(16):   # one per set (longest of 3 random valid ids), plus regressions
    b,t,ps=D.table(s);v=[i for i,q in enumerate(ps) if q];cases.append((s,max(R.sample(v,min(3,len(v))),key=lambda i:len(D.layout(b,ps[i])['draws']))))
cases+=[(10,0)]
for s,i in cases:
    b,t,ps=D.table(s);e=D.layout(b,ps[i])['draws'];g,fin=run(s,i)
    same=g==e;ok+=same and fin==2
    print(s,i,'OK' if same and fin==2 else 'DIFF','n=%d/%d fin=%d'%(len(g),len(e),fin),'' if same else next(((k,x,y) for k,(x,y) in enumerate(zip(g,e)) if x!=y),None))
print(ok,'/',len(cases))
