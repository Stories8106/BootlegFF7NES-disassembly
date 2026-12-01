"""find_free_bank.py BANK [MIN]   runs of one repeated byte (00 or FF) of at least MIN bytes (default 24) in a bank."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank
b=bank(int(sys.argv[1],16));m=int(sys.argv[2]) if len(sys.argv)>2 else 24;i=0
while i<len(b):
    j=i
    while j<len(b) and b[j]==b[i]: j+=1
    if b[i] in (0,0xFF) and j-i>=m: print('%04X-%04X %3d x %02X'%(0x8000+i,0x8000+j-1,j-i,b[i]))
    i=max(j,i+1)
