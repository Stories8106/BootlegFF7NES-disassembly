"""Who runs field scripts: check_callers.py <bank> <id hex> ...  (map code A9 id 20 RunScript, CALL/branch operands)"""
import sys
sys.path.insert(0,'tools')
from rom import bank
import decode_scripts as C
B=int(sys.argv[1]);b=bank(B);pat={0:b'\x7d\x9f'}
def calls(sid):
    out=[];j=-1
    while (j:=b.find(bytes([0xA9,sid,0x20]),j+1))>=0: out.append('%X->%X'%(0x8000+j,C.rd(b,0x8000+j+3)))
    for k,i,q in C.entries(B):
        for a,o,g in C.run(B,q)[0]:
            if (o==0xFE and g[0]==sid) or (o in(0x23,0x24,0x25,0x26) and g[-1]==sid): out.append('op%02X@%X'%(o,a))
    return out
for x in sys.argv[2:]: print(x,calls(int(x,16)))
