"""decode_tables.py <bank> <addr> <count> <u8|s8|u16|ptr16|struct:N> [--follow N]"""
import sys
from rom import *
b,a,c,f=int(sys.argv[1],16),int(sys.argv[2],16),int(sys.argv[3],0),sys.argv[4]
fl=int(sys.argv[6],0) if '--follow' in sys.argv else 0; d=bank(b)
w=int(f[7:]) if f.startswith('struct:') else 2 if f in('u16','ptr16') else 1
for i in range(c):
    o=a-0x8000+i*w; r=d[o:o+w]
    v=r[0]|r[1]<<8 if w==2 else r[0]-256*(f=='s8' and r[0]>127)
    s=r.hex(' ') if f.startswith('struct') else ('%04X'%v if w==2 else str(v))
    if fl and v>=0x8000: s+='  -> '+d[v-0x8000:v-0x8000+fl].hex(' ')
    print('%3d %02X:%04X %s'%(i,b,0x8000+o,s))
