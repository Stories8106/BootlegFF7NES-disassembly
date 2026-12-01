"""Coverage: bytes between consecutive referenced strings that nobody references; table-end sanity."""
from decode_dialogue import *
import collections
seen=collections.defaultdict(list)
for s in range(16):
    b,t,ps=table(s); seen[b].append((t,t+2*len(ps),'tbl%d'%s))
    for i,q in enumerate(ps):
        if q is not None: seen[b].append((q,layout(b,q)['end'],'%d:%d'%(s,i)))
for b,l in sorted(seen.items()):
    l.sort(); e=0x8000; gaps=[]; dup=0
    for a,z,n in l:
        if a>e: gaps.append((e,a,n))
        elif a<e-0 and a!=e: dup+=1
        e=max(e,z)
    print('%02X end %04X gaps %d (%d bytes) overlaps/shared %d'%(b,e,len(gaps),sum(y-x for x,y,_ in gaps),dup))
    for x,y,n in sorted(gaps,key=lambda g:g[0]-g[1])[:4]: print('   %04X-%04X before %s'%(x,y,n),bank(b)[x-0x8000:min(y,x+40)-0x8000])
b,t,ps=table(13); print('set13 %02X:%04X'%(b,t),bank(b)[t-0x8000:t-0x8000+80].hex(' '),[x and '%04X'%x for x in ps[:6]])
b=bank(0xD);print('D hdr',b[:12].hex(' '))
