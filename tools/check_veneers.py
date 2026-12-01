"""Compare FC00-FFBF across banks, list who matches; list every bank-switch immediate + continuation."""
from rom import *; from instruction_set import *
import hashlib,collections
for lo,hi in((0xFC00,0xFC18),(0xFC00,0xFE00),(0xFE00,0xFF20)):
    g=collections.defaultdict(list)
    for b in range(NB): g[hashlib.md5(bank(b)[lo-0x8000:hi-0x8000]).hexdigest()[:6]].append('%02X'%b)
    print('%X-%X'%(lo,hi),dict(g))
for b in (0,2,3,4,14):
    d=bank(b)
    for i in range(0x7FB0):
        if d[i:i+3] in(b'\x8d\x00\x50',) and not (b!=0 and 0x7C00<=i<0x7F20):
            src='LDA #$%02X'%d[i-1] if d[i-2]==0xA9 else 'LDA zp%02X'%d[i-1] if d[i-2]==0xA5 else d[i-6:i].hex(' ')
            hi=d[i-5:i-2].hex() 
            o=i+3; s=[]
            for _ in range(3):
                L,n,m,v=decode(d,o,0x8000+o); s.append(fmt(n,m,v)); o+=L
            print('%02X:%04X %-10s prev=%s => %s'%(b,0x8000+i,src,hi,'; '.join(s)))
