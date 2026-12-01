"""check_free_refs.py BANK START END   every byte pair in the bank that could be a little-endian pointer into START-END
(any opcode or data word), so a "free" run can be checked for references before it is used."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank
bk=int(sys.argv[1],16);s,e=int(sys.argv[2],16),int(sys.argv[3],16);b=bank(bk)
hits=[0x8000+i for i in range(len(b)-1) if s<=b[i]|b[i+1]<<8<=e]
print('%d possible references into %02X:%04X-%04X'%(len(hits),bk,s,e),' '.join('%04X'%h for h in hits))
