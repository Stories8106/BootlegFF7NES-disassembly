"""survey_banks.py   one line per 32 KB bank: share of 00/FF filler, share of printable ASCII, whether it ends with the
boot stub (FFC0/FFB0), what the decoded tables point into it (map headers $50, room CHR $51, world nametables 37+,
dialogue sets, enemy graphics 33/34, portraits 35, glyphs 8+n/1024, battle tables 05) and its known role from
REVERSE.md. Used for docs/architecture_exe.md."""
import sys,os,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import PRG,BSZ,NB,bank
import decode_maps as M
use=collections.defaultdict(set)
for m in range(166):
    r=M.rec(m);use[r[0]&0x3F].add('map headers');use[r[1]&0x3F].add('room graphics')
    try:
        Q=M.Map(m)
        if Q.world:
            for k in range(Q.w*Q.ht): use[0x37+k//32].add('world nametables')
            use[0x3F].add('world collision');use[0x36].add('world attributes')
    except Exception as e: pass
b3=bank(3)
for i in range(16): use[b3[0x9242-0x8000+2*i]&0x3F].add('dialogue')
for b,t in ((0x33,'enemy graphics'),(0x34,'enemy graphics'),(0x35,'portraits'),(0x0F,'font')): use[b].add(t)
for b in range(8,8+8): use[b].add('2-byte glyphs?')
stub=lambda d:d[0xFFC0-0x8000:0xFFC0-0x8000+3]==bank(0)[0xFFC0-0x8000:0xFFC0-0x8000+3] or d[0xFFB0-0x8000:0xFFB0-0x8000+3]==bank(0)[0xFFC0-0x8000:0xFFC0-0x8000+3]
for b in range(NB):
    d=bank(b);fill=sum(1 for x in d if x in (0,0xFF))/len(d);asc=sum(1 for x in d if 0x20<=x<0x7F)/len(d)
    print('%02X fill %3.0f%% ascii %3.0f%% stub %s  %s'%(b,100*fill,100*asc,'y' if stub(d) else '-',', '.join(sorted(use[b])) or '?'))
