"""Shared ROM access. Banks are 32KB (mapper 163), CPU window $8000-FFFF."""
import csv, os
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA=open(os.environ.get('FF7_ROM') or os.path.join(ROOT,'rom/ff7_demake.nes'),'rb').read()
PRG=DATA[16:]; BSZ=0x8000; NB=len(PRG)//BSZ
def bank(b): return PRG[b*BSZ:(b+1)*BSZ]
def loc(i): return i//BSZ, 0x8000+i%BSZ          # prg offset -> bank, addr
HW={0x2000:'PPUCTRL',0x2001:'PPUMASK',0x2002:'PPUSTATUS',0x2003:'OAMADDR',0x2004:'OAMDATA',
0x2005:'PPUSCROLL',0x2006:'PPUADDR',0x2007:'PPUDATA',0x4014:'OAMDMA',0x4015:'APUSTATUS',
0x4016:'JOY1',0x4017:'JOY2',0x5000:'M163_PRGLO',0x5100:'M163_PROT',0x5101:'M163_TRIG',0x5200:'M163_PRGHI',0x5300:'M163_MODE'}
def labels():
    out={}
    for r in csv.DictReader(open(os.path.join(ROOT,'labels.csv'))):
        out[(r['bank'],int(r['addr'],16))]=(r['name'],r['comment'] or '')
    return out
_L=labels()
def label(b,a):
    e=_L.get(('%X'%b,a)) or _L.get(('*',a))
    return e or ((HW[a],'') if a in HW else None)
