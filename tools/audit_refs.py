"""Which dialogue strings are triggered by scripts (banks 0/2), objects (bank 1) or hardcoded calls; which are not."""
import decode_dialogue as D, decode_scripts as C, decode_objects as O
T=[D.table(s) for s in range(16)];allv={(s,i) for s in range(16) for i,q in enumerate(T[s][2]) if q}
src={};oor=[]
for b in(0,2):
    for k,i,q in C.entries(b):
        for a,op,g in C.run(b,q)[0]:
            for r in C.msgs(op,g):
                if r in allv: src.setdefault(r,set()).add('script%d'%b)
                else: oor.append((b,'%04X'%a)+r)
for p in O.maps():
    if p:
        for r in O.recs(p):
            for x in O.msgs(r): src.setdefault(x,set()).add('object')
for x in((5,5),(0,0xFC),(14,0x36),(14,0x4C),(14,0x4E),(14,0x47),(14,0x4D),(15,0x24)): src.setdefault(x,set()).add('code')
un=allv-set(src)
print('total',len(allv),'triggered',len(set(src)&allv),'untriggered',len(un));print('per set untriggered',{s:sum(x[0]==s for x in un) for s in range(16)})
print('out of range',sorted({(x[0],x[1],x[2]) for x in oor}))
for s,i in sorted(un)[::max(1,len(un)//8)]: print(s,i,D.layout(T[s][0],T[s][2][i])['pages'][:1])
