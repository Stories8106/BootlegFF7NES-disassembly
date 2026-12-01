"""list_veneers.py [BANK]   far-call veneers in a program bank's FC00-FEFF page (default bank 00). A veneer switches to
another bank (LDA #b / STA $5000, maybe with PHA/PLA), and execution continues at the next address in that bank, where
a JSR to the real routine sits; after it the bytes switch back. Prints: entry -> bank:real routine (label), and the
callers of the entry in BANK."""
import sys,os,csv
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import PRG,BSZ
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
L={}
for r in csv.DictReader(open(os.path.join(ROOT,'labels.csv'))):
    try: L[(r['bank'].upper(),int(r['addr'],16))]=r['name']
    except ValueError: pass
B=lambda b:PRG[b*BSZ:(b+1)*BSZ]
def callers(b,a):
    d=B(b);return ['%04X'%(0x8000+i) for i in range(len(d)-2) if d[i] in (0x20,0x4C) and d[i+1]|d[i+2]<<8==a and not 0xFC00<=0x8000+i<0xFF00]
b=int(sys.argv[1],16) if len(sys.argv)>1 else 0;d=B(b);seen=set()
for i in range(0xFC00-0x8000,0xFF00-0x8000):
    if d[i]==0xA9 and d[i+2:i+5]==b'\x8d\x00\x50' and d[i+1]!=b:
        tb=d[i+1];o=B(tb);q=i+5
        while q<i+24 and o[q]!=0x20: q+=1   # setup (PLA, LDA/STA of the reader stubs) before the JSR
        if o[q]!=0x20: continue
        real=o[q+1]|o[q+2]<<8
        e=i                                        # entry: walk back to the end of the previous veneer (RTS)
        while e>0xFC00-0x8000 and d[e-1]!=0x60 and i-e<24: e-=1
        if (0x8000+e,tb) in seen: continue
        seen.add((0x8000+e,tb))
        c=callers(b,0x8000+e)
        print('%02X:%04X -> %02X:%04X %-20s called from %s'%(b,0x8000+e,tb,real,L.get(('%X'%tb,real),''),' '.join(c) or '-'))
