from rom import *
import hashlib,collections
g=collections.defaultdict(list)
for b in range(NB):
    d=bank(b); g[(d[0x7FC0:].hex())].append(b)
for k,v in g.items(): print(['%02X'%x for x in v],k)
