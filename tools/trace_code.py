"""trace_code.py: tell code from data in every bank, for the src/ disassembly.

Recursive descent from: each bank's interrupt vectors, the instruction addresses tools/emu executed during the play
session (out/play_ours/coverage.json), and the jump tables / extra entry points listed in tools/src_config.py.
Flow ends at RTS/RTI/JMP, at a write to the mapper's bank register (5000/5200: the window switches under the CPU),
and at a JSR to a routine known not to return normally (src_config.NORET). A path that runs into an opcode the
game does not use is thrown away, with everything it alone reached.

python3 tools/trace_code.py            summary per bank
python3 tools/trace_code.py BB         that bank's code ranges and indirect jumps
Import: classify() -> {bank: Bank}; Bank.start[a] = instruction length at a (0 = not an instruction start),
Bank.code[a] = byte is part of an instruction, Bank.refs = set of in-bank addresses that code references."""
import sys,os,json
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import PRG,NB,bank,ROOT
from instruction_set import OPS,LEN
import src_config as CFG

XOPS=dict(OPS)                                     # unofficial NOPs the demake itself runs (04:E9DD), as in tools/emu
for o,m in [(0x04,'zp'),(0x44,'zp'),(0x64,'zp'),(0x0C,'abs'),(0x80,'imm'),(0x82,'imm'),(0x89,'imm'),(0xC2,'imm'),(0xE2,'imm')]+\
           [(o,'zpx') for o in (0x14,0x34,0x54,0x74,0xD4,0xF4)]+[(o,'imp') for o in (0x1A,0x3A,0x5A,0x7A,0xDA,0xFA)]+\
           [(o,'abx') for o in (0x1C,0x3C,0x5C,0x7C,0xDC,0xFC)]:
    XOPS.setdefault(o,('NOP',m))
XOPS.setdefault(0x9C,('SHY','abx'))
OFFICIAL=set(OPS)

def decode(buf,a):
    """instruction at CPU address a of a 32 KB bank -> (len, mnemonic, mode, value) or None"""
    op=buf[a-0x8000]
    if op not in XOPS: return None
    n,m=XOPS[op];L=LEN[m]
    if a-0x8000+L>0x8000: return None
    v=None if L==1 else buf[a-0x7FFF] if L==2 else buf[a-0x7FFF]|buf[a-0x7FFE]<<8
    if m=='rel': v=(a+2+(v-256 if v>127 else v))&0xFFFF
    return L,n,m,v

class Bank:
    def __init__(s,b):
        s.b=b;s.buf=bank(b);s.start=bytearray(0x10000);s.code=bytearray(0x10000);s.refs=set();s.ind=[];s.src={}
        s.bad=[];s.words={};s.rpc={};s.blocks=[]   # rpc: ROM addr -> RAM addr it runs at; blocks: (start,end,dest)                        # table start -> (count, kind, why)

def _walk(B,seed,trusted,cover):
    """trace from seed; returns the new instruction starts (dict a->len) or None if the path is bad"""
    new={};todo=[seed];buf=B.buf
    while todo:
        a=todo.pop()
        while 0x8000<=a<=0xFFFF:
            if B.start[a] or a in new: break
            d=decode(buf,a)
            if d is None or (d[0] and buf[a-0x8000] not in OFFICIAL and not trusted and (B.b,a) not in cover and (B.b,a) not in CFG.ALLOW_UNOFFICIAL):
                if trusted: B.bad.append((a,seed));break
                return None
            L,n,m,v=d
            if any(B.code[a+i] and not B.start[a+i] for i in range(1,L) if a+i<=0xFFFF) and not trusted:
                return None                        # runs into the middle of known code
            new[a]=L
            if n in('RTS','RTI'):break
            if n=='JMP':
                if m=='abs' and v>=0x8000:todo.append(v)
                if m=='ind':B.ind.append((a,v))
                break
            if m=='rel':todo.append(v)
            if n=='JSR':
                if v>=0x8000 and (B.b,v) not in CFG.FARCALL:todo.append(v)
                if (B.b,v) in CFG.NORET or (v>=0x8000 and (B.b,v) in CFG.NORET_ANY):break
            if n in('STA','STX','STY') and m=='abs' and v in(0x5000,0x5200) and (B.b,a) not in CFG.SWITCH_CONTINUES:break
            if (B.b,a) in CFG.STOP:break
            a+=L
    return new

def classify():
    cover=set()
    for l in open(os.path.join(ROOT,'tools/src_coverage.txt')):
        if l.startswith('#') or ':' not in l:continue
        b,r=l.split(':');cover|={(int(b,16),int(x,16)) for x in r.split()}
    banks={b:Bank(b) for b in range(NB)}
    def commit(B,new,why):
        for a,L in new.items():
            B.start[a]=L;B.src.setdefault(a,why)
            for i in range(L):
                if a+i<=0xFFFF:B.code[a+i]=1
    done=set()
    def reloc(b,src,dest,size,ents):
        if (b,src) in done:return
        done.add((b,src))
        B=banks[b];got={}
        todo=list(ents)
        while todo:
            pc=todo.pop()
            while dest<=pc<dest+size:
                a=src+pc-dest
                if a in got or B.start[a]:break
                d=decode(B.buf,a)
                if d is None or B.buf[a-0x8000] not in OFFICIAL:break
                L,n,m,v=d
                if m=='rel':v=(pc+2+(B.buf[a-0x7FFF]-256 if B.buf[a-0x7FFF]>127 else B.buf[a-0x7FFF]))&0xFFFF
                got[a]=(L,pc)
                if n in('RTS','RTI'):break
                if n=='JMP':
                    if m=='abs':todo.append(v)
                    break
                if m=='rel' or n=='JSR':todo.append(v)
                pc+=L
        if got:
            for a,(L,pc) in got.items():
                B.start[a]=L;B.rpc[a]=pc;B.src[a]='reloc'
                for i in range(L):B.code[a+i]=1
            lo=min(got);hi=max(a+got[a][0] for a in got)-1
            B.blocks.append((lo,hi,dest+lo-src))
    for r in CFG.RELOC:reloc(*r)
    seeds=[]                                       # (bank, addr, trusted, why)
    for b,a in sorted(cover):
        if b in CFG.CODE_BANKS: seeds.append((b,a,True,'run'))
    for b,a,why in CFG.ENTRIES: seeds.append((b,a,True,why))
    for b in CFG.CODE_BANKS:
        buf=bank(b)
        for v in (0xFFFA,0xFFFC,0xFFFE):
            t=buf[v-0x8000]|buf[v-0x7FFF]<<8
            if t>=0x8000: seeds.append((b,t,True,'vector'))
    for b,a,n,kind in CFG.TABLES:
        for t in table_targets(b,a,n,kind): seeds.append((b,t,True,'table %04X'%a))
    for b,a,trusted,why in seeds:
        B=banks[b]
        new=_walk(B,a,trusted,cover)
        if new: commit(B,new,why)
    # LDA #n / STA $5000 in ROM code: execution carries on at the next address in bank n (the far-call page)
    for rnd in range(4):
        more=[]
        for B in banks.values():
            st=[a for a in range(0x8000,0x10000) if B.start[a] and a not in B.rpc]
            for i in range(1,len(st)):
                d=decode(B.buf,st[i]);p=decode(B.buf,st[i-1])
                if d[1]=='STA' and d[2]=='abs' and d[3]==0x5000 and p[1]=='LDA' and p[2]=='imm' and p[3]!=B.b and p[3]<NB:
                    t=st[i]+3
                    if not banks[p[3]].start[t]:more.append((p[3],t))
        for b,a in more:
            new=_walk(banks[b],a,False,cover)
            if new:commit(banks[b],new,'switch')
        if not more:break
    for b,a,n,kind in CFG.TABLES:banks[b].words[a]=(n,kind,'config')
    # jump tables found from the code: LDA T,X / STA zp / [INX] / LDA T(+1),X / STA zp+1 / JMP (zp)
    for rnd in range(10):
        added=0
        for B in banks.values():
            for a,zp in list(B.ind):
                t=find_table(B,a,zp)
                if not t or t[0] in B.words:continue
                T0,step=t;n=0;lo=0x10000;targets=[]
                while n<256:
                    o=T0+2*n
                    if o+1>0xFFFF or B.start[o] or B.start[o+1] or (n and o>=lo) or any(q<=o<q+2*c for q,(c,_,_) in B.words.items()):break
                    w=B.buf[o-0x8000]|B.buf[o-0x7FFF]<<8
                    if not 0x8000<=w<=0xFFFF or w==o:break
                    new=_walk(B,w,False,cover) if not B.start[w] else {}
                    if new is None:break
                    targets.append((w,new));n+=1
                    if w>T0:lo=min(lo,w)
                if not n:continue
                B.words[T0]=(n,'w','JMP (%02X) at %04X'%(zp,a))
                for w,new in targets:
                    for x in range(T0,T0+2*n):
                        new.pop(x,None)
                    commit(B,new,'table %04X'%T0);added+=1
        if not added:break
    # last: unreferenced routines. A data run counts as code when a straight decode from its start runs, with no BRK
    # and only official opcodes, to an RTS/RTI/JMP, with every JSR/branch/JMP target inside the run or at known code.
    for rnd in range(6):
        added=0
        for b in CFG.GUESS_BANKS:
            B=banks[b];a=0x8000;e0=0
            inw=set()
            for t,(n,k,w) in B.words.items():inw|=set(range(t,t+2*n))
            while a<=0xFFFF:
                if B.code[a] or a in inw:a+=1;continue
                if not(e0>a):
                    e0=a
                    while e0<=0xFFFF and not B.code[e0] and e0 not in inw:e0+=1
                e=e0
                g=guess(B,a,e-1)
                if g:commit(B,g,'guess');added+=1;a=max(x+L for x,L in g.items())
                else:a+=1
        if not added:break
    # copy loops LDA src,X / STA 0400,X ... JMP/JSR 0400 that RELOC does not list
    for B in banks.values():
        st=[a for a in range(0x8000,0x10000) if B.start[a] and a not in B.rpc]
        for i in range(len(st)-1):
            d1=decode(B.buf,st[i]);d2=decode(B.buf,st[i+1])
            if d1[1]=='LDA' and d1[2] in('abx','aby') and d1[3]>=0x8000 and d2[1]=='STA' and d2[2]==d1[2] and d2[3]==0x0400:
                for x in st[i+2:i+6]:
                    d=decode(B.buf,x)
                    if d[1] in('JMP','JSR') and d[3]==0x0400:
                        src=d1[3]
                        if B.start[src] and B.src.get(src)=='guess':      # guessed as ROM code: it runs in RAM
                            x=src
                            while B.start[x] and B.src.get(x)=='guess':
                                L=B.start[x];B.start[x]=0;B.src.pop(x)
                                for k in range(L):B.code[x+k]=0
                                x+=L
                        if not B.start[src]:reloc(B.b,src,0x0400,0x100,[0x0400])
                        break
    # second pass: JSR/JMP targets inside banks that static seeds missed are already followed; record refs
    for B in banks.values():
        for a in range(0x8000,0x10000):
            L=B.start[a]
            if not L:continue
            if a in B.rpc:continue
            L,n,m,v=decode(B.buf,a)
            if m in('abs','abx','aby','ind','rel') and v is not None and v>=0x8000 and not((B.b,v) in CFG.FARCALL and n=='JSR'):B.refs.add(v)
    for B in banks.values():
        for a,(n,kind,why) in B.words.items():
            for t in table_targets(B.b,a,n,kind):B.refs.add(t)
    return banks

def guess(B,a,end):
    x=a;got={};tg=[]
    while x<=end:
        d=decode(B.buf,x)
        if d is None or B.buf[x-0x8000] not in OFFICIAL or B.buf[x-0x8000]==0:return None
        L,n,m,v=d
        if x+L-1>end:return None
        got[x]=L
        if m=='rel' or (n in('JSR','JMP') and m=='abs' and v>=0x8000):tg.append(v)
        if n in('RTS','RTI') or n=='JMP':break
        x+=L
    else:return None
    if len(got)<6:return None
    for v in tg:
        if not(v in got or B.start[v]):return None
    return got

def find_table(B,a,zp):
    """the table read by the code just before JMP (zp) at a -> (table, 2) or None"""
    st=[x for x in range(a-16,a) if B.start[x]]
    los=[];his=[]
    for x in st:
        L,n,m,v=decode(B.buf,x)
        if n=='STA' and m=='zp':
            y=[q for q in st if q<x]
            if not y:continue
            L2,n2,m2,v2=decode(B.buf,y[-1])
            if n2=='LDA' and m2 in('abx','aby'):
                (los if v==zp else his if v==zp+1 else []).append(v2)
    if los and his:return min(los[-1],his[-1]),2
    return None

def table_targets(b,a,n,kind):
    buf=bank(b);o=a-0x8000;out=[]
    for i in range(n):
        if kind=='w': t=buf[o+2*i]|buf[o+2*i+1]<<8
        elif kind=='w-1': t=(buf[o+2*i]|buf[o+2*i+1]<<8)+1
        elif kind.startswith('lohi'):        # lohi:HI  -> lo bytes at a, hi bytes at HI
            h=int(kind[5:],16)-0x8000;t=buf[o+i]|buf[h+i]<<8
            if kind.endswith('-1'):t+=1
        out.append(t)
    return out

def ranges(B,flag):
    out=[];s=None
    for a in range(0x8000,0x10001):
        on=a<=0xFFFF and flag[a]
        if on and s is None:s=a
        if not on and s is not None:out.append((s,a-1));s=None
    return out

if __name__=='__main__':
    banks=classify()
    if len(sys.argv)>1:
        B=banks[int(sys.argv[1],16)]
        for s,e in ranges(B,B.code):print('%04X-%04X  %5d'%(s,e,e-s+1))
        for a,v in B.ind:print('JMP (%04X) at %04X'%(v,a))
        for a,(n,k,w) in sorted(B.words.items()):print('table %04X x%d %s  (%s)'%(a,n,k,w))
        for a,s in B.bad:print('bad opcode at %04X (from %04X)'%(a,s))
    else:
        for b,B in banks.items():
            c=sum(B.code[0x8000:]);
            if c:print('%02X code %6d bytes (%4.1f%%)  ind %d  bad %d'%(b,c,100*c/0x8000,len(B.ind),len(B.bad)))
