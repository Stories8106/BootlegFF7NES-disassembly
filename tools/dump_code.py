"""dump_code.py <bank> <start> <end>: dense listing, several instructions per line, breaks at branch targets."""
import sys
from rom import *; from instruction_set import *
b,a,e=[int(x,16) for x in sys.argv[1:4]]; buf=bank(b); rows=[]; tg=set()
while a<e:
    L,o,m,v=decode(buf,a-0x8000,a); rows.append((a,o,m,v)); a+=L
    if o[0]=='B' and o not in('BIT','BRK') or o in('JMP','JSR'): tg.add(v)
line=''
for a,o,m,v in rows:
    if a in tg or not line or len(line)>110:
        if line: print(line)
        line='%04X%s'%(a,':' if a in tg else ' ')
    t=label(b,v) if v is not None and m not in('imm',None) and o in('JSR','JMP') else None
    line+=' '+fmt(o,m,v).strip().replace('$','').lower()+('{%s}'%t[0] if t else '')+';'
    if o in('RTS','JMP','RTI'): print(line+'\n'); line=''
print(line)
