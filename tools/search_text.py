"""search_text.py WORD  relative search: finds WORD under any constant offset within letter case"""
import sys
from rom import *
w=sys.argv[1].encode(); d=[w[i+1]-w[i] for i in range(len(w)-1)]
for i in range(len(PRG)-len(w)):
    if all((PRG[i+k+1]-PRG[i+k])==x for k,x in enumerate(d)):
        b,a=loc(i); print('%02X:%04X base=%+d'%(b,a,PRG[i]-w[0]),PRG[max(0,i-8):i+40].hex(' '))
