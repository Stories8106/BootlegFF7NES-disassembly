"""xref.py <addr> [bank]  linear byte scan for absolute/relative refs (may contain data false positives)"""
import sys
from rom import *; from instruction_set import *
t=int(sys.argv[1],16); bs=[int(sys.argv[2],16)] if len(sys.argv)>2 else range(NB)
for b in bs:
    buf=bank(b)
    for i in range(BSZ-2):
        L,o,m,v=decode(buf,i,0x8000+i)
        if v==t and m and m not in('imm',) and (L==3 or m=='rel' or t<256): print('%02X:%04X %s'%(b,0x8000+i,fmt(o,m,v)))
