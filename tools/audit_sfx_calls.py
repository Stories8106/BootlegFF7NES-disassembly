"""audit_sfx_calls.py   every call to the sound-effect entry (FEDE in each program bank -> 03:9CFE, effect A from 03:B142)
with the value loaded just before, and the effect table"""
import sys,collections
sys.path.append('tools')
from rom import DATA,BSZ,bank
B3=bank(3);w=lambda a:B3[a-0x8000]|B3[a-0x7FFF]<<8
calls=collections.defaultdict(list)
for b in range(64):
    P=DATA[16+b*BSZ:16+(b+1)*BSZ]
    # only banks whose FEDE is the veneer (pha; lda #03; sta 5000)
    if P[0x7EDE:0x7EE4]!=bytes.fromhex('48a9038d0050'): continue
    for i in range(2,len(P)-2):
        if P[i] in (0x20,0x4C) and (P[i+1]|P[i+2]<<8) in (0xFEDE,0x9CFE if b==3 else -1) and not 0x7EDE<=i<0x7EEE:
            v='%d'%P[i-1] if P[i-2]==0xA9 else 'A from '+P[i-4:i].hex(' ')
            calls[v].append('%02X:%04X'%(b,0x8000+i))
for v in sorted(calls,key=lambda v:(not v.isdigit(),int(v) if v.isdigit() else 0)): print('effect',v,':',' '.join(calls[v]))
