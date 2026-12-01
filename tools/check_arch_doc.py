"""check_arch_doc.py   check docs/architecture_exe.md against the ROM.

- every `BB:AAAA` in the document: is it in labels.csv (or REVERSE.md)? Unknown ones are listed for a manual look.
- the entry-point table: file offset column matches 0x10 + bank*0x8000 + (addr-0x8000).
- iNES header bytes, file size.
- NMI / IRQ vectors of the program banks.
- entry tables: 04:8003, 0E:8000/8006/8009 are JMPs to the targets the document names.
- boot stub location in every bank (FFC0 or FFB0).
"""
import re,os,sys
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);os.chdir(ROOT)
R=open('rom/ff7_demake.nes','rb').read();doc=open('docs/architecture_exe.md').read();rev=open('REVERSE.md').read()
def off(b,a): return 0x10+b*0x8000+(a-0x8000)
def rd(b,a,n=1): return R[off(b,a):off(b,a)+n]
def w(b,a): x=rd(b,a,2);return x[0]|x[1]<<8
bad=0
def chk(ok,msg):
    global bad
    if not ok: bad+=1
    print(('ok   ' if ok else 'FAIL ')+msg)
lab=set()
for l in open('labels.csv'):
    p=l.split(',')
    if len(p)>=2 and p[0].strip()!='bank':
        lab.add((p[0].strip().upper(),p[1].strip().upper()))
refs=sorted(set(re.findall(r'\b([0-9A-F]{2}):([0-9A-F]{4})\b',doc)))
unk=[]
for b,a in refs:
    bb='%X'%int(b,16)
    if (bb,a) not in lab and (b+':'+a) not in rev and not re.search(r'\b%s:%s\b'%(bb,a),rev): unk.append(b+':'+a)
print('%d BB:AAAA references, %d not in labels.csv or REVERSE.md: %s'%(len(refs),len(unk),' '.join(unk)))
for m in re.finditer(r'\| `([0-9A-F]{2}):([0-9A-F]{4})` \| `0x([0-9A-F]{6})`',doc):
    b,a,o=int(m[1],16),int(m[2],16),int(m[3],16);chk(off(b,a)==o,'offset %s:%s = 0x%06X'%(m[1],m[2],o))
chk(len(R)==2097168,'file size %d'%len(R));chk(R[:8].hex()=='4e45531a800033a0','header %s'%R[:8].hex(' '))
for b,nmi,irq in ((0,0xF392,0xF3E5),(2,0xEA22,0xEA72),(3,0x802C,0x8079),(4,0xF202,0xF240),(0xE,0xDDC6,0xDE04)):
    chk(w(b,0xFFFA)==nmi and w(b,0xFFFE)==irq,'bank %02X vectors NMI %04X IRQ %04X reset %04X'%(b,w(b,0xFFFA),w(b,0xFFFE),w(b,0xFFFC)))
for b,a,t in ((4,0x8003,0xBFAF),(0xE,0x8000,0xA615),(0xE,0x8006,0x97E1),(0xE,0x8009,0x96FC)):
    x=rd(b,a,3);chk(x[0]==0x4C and (x[1]|x[2]<<8)==t,'%02X:%04X JMP %04X'%(b,a,x[1]|x[2]<<8))
stub=rd(0,0xFFC0,16);where={}
for b in range(64):
    k='FFC0' if rd(b,0xFFC0,16)==stub else 'FFB0' if stub in R[off(b,0xFFB0):off(b,0xFFB0)+32] else '?'
    where.setdefault(k,[]).append('%02X'%b)
for k,v in where.items(): print('boot stub at %s: %s'%(k,' '.join(v)))
print('%d failures'%bad)
