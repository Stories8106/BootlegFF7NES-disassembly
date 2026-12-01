"""Late-game saves and a Nestopia player for them (used by check_late_*.py). FF7_ROM picks the ROM."""
import sys,os
sys.path.append('tools')
from rom import bank
import save_format as S
ROM=os.environ.get('FF7_ROM','rom/ff7_demake.nes')
b1=bank(1)
def maprec(m): t=b1[2]|b1[3]<<8;return b1[t-0x8000+8*m:][:8]
def u16(v,n=7): return [v&255]*n,[v>>8]*n
def make(m,x,y,screen=0,sx=0,sy=0,facing=8,clear=(),setf=range(1,256),level=99,gil=500000,hp=9999,party=(0,2,3),wl=20,weapons=(16,32,48,59,73,86,100),maxp=True):
    body=bytearray(0x600);info=bytearray(16);P=lambda f,v:S.put(body,f,v)
    for f in setf:
        if f not in clear: body[(f-1)>>3]|=1<<((f-1)&7)
    P('gil',gil);P('party_count',len(party));P('party',list(party)+[c for c in range(7) if c not in party]);P('level',[level]*7)
    lo,hi=u16(hp);P('hp_lo',lo);P('hp_hi',hi);P('maxhp_lo',lo);P('maxhp_hi',hi)
    P('items',[99]*17);P('weapons',[0x80|wl]*100);P('weapon',list(weapons));P('materia',[1,2,3,6,4,5,7]);P('materia_level',[9]*7)
    for w in weapons: body[0x23B+w]=wl
    P('spell_level',[20]*63);P('spell_pp',[5]*63)
    body[0x500:0x500+10]=bytes((0x40,facing,0,0,x&255,0,y&255,0,0x36,0xD7))
    for k in range(0x50A,0x600): body[k]=0xFF if (k-0x500)%10==0 else 0
    r=maprec(m);info[5:13]=bytes((m,screen,sx,sy,0x88,r[0],r[1],0));d=bytearray(8192)
    for s in range(3): S.write(d,s,body,info)
    d[0x1FF0:0x2000]=bank(9)[0x70FF:0x710F]        # routine 09:F000 installs at 7FF0 on the first party action of a real game
    return d
class Run:
    def __init__(s,sav):
        from nestopia import Nestopia
        s.n=n=Nestopia(ROM);s.W,s.R=n.wram,n.ram;s.f=0
        for i,x in enumerate(sav): s.W[i]=x
        s.go(276,());s.go(6,['down']);s.go(24);s.go(6,['start']);s.go(500)
        s.f=0
    def go(s,k,keys=()):
        for _ in range(k): s.n.frame(1,list(keys));s.f+=1
    def tap(s,k,w=20): s.go(5,[k]);s.go(w)
    def shot(s,f): s.n.shot('out/'+f+'.png')
    def w(s,a): return s.W[a-0x6000]
    def flag(s,f): return s.W[(f-1)>>3]>>((f-1)&7)&1
    def st(s): return 'bank %X map %02X scr %02X pos %d,%d scroll %d,%d flags F3 %d F4 %d gil %d'%(s.R[0x4F],s.R[0x89],s.R[0x17],s.R[0x304]|s.R[0x305]<<8,s.R[0x306]|s.R[0x307]<<8,s.R[0x18]|s.R[0x19]<<8,s.R[0x1A]|s.R[0x1B]<<8,s.flag(0xF3),s.flag(0xF4),s.W[0x2E]|s.W[0x2F]<<8|s.W[0x30]<<16)
