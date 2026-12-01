"""src_gaps.py [BANK]: what trace_code.py left as data in the program banks, to find the code it missed.
For each data run: its size, whether a straight decode from its start looks like code (official opcodes up to an
RTS/RTI/JMP), how many in-bank words inside it point at known code (pointer tables), and labels.csv names in it."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import trace_code as T
from rom import label
from instruction_set import OPS

def looks_code(B,a,end):
    n=0;x=a
    while x<=end:
        d=T.decode(B.buf,x)
        if d is None or B.buf[x-0x8000] not in OPS:return 0
        L,nm,m,v=d;n+=1;x+=L
        if nm in('RTS','RTI') or (nm=='JMP' and m=='abs'):return n
    return 0

banks=T.classify()
sel=[int(sys.argv[1],16)] if len(sys.argv)>1 else [0,1,2,3,4,9,0xE]
for b in sel:
    B=banks[b];runs=[];s=None
    inw=set()
    for t,(n,k,w) in B.words.items():inw|=set(range(t,t+2*n))
    for a in range(0x8000,0x10001):
        d=a<=0xFFFF and not B.code[a] and a not in inw
        if d and s is None:s=a
        if not d and s is not None:runs.append((s,a-1));s=None
    tot=sum(e-s+1 for s,e in runs);print('== bank %02X: %d data runs, %d bytes'%(b,len(runs),tot))
    for s,e in runs:
        ptr=sum(1 for x in range(s,e) if B.start[B.buf[x-0x8000]|B.buf[x-0x7FFF]<<8 if x<0xFFFF else 0])
        lc=looks_code(B,s,e);names=[label(b,x)[0] for x in range(s,e+1) if label(b,x)]
        print('%04X-%04X %5d  code? %-3s ptrs %-4d %s'%(s,e,e-s+1,lc or '-',ptr,' '.join(names)))
