"""watch_calls.py START [--frames N] [--keys F:BTN:LEN,...] [--watch BB:AAAA,...] [--inferred] [--shot F:FILE ...] [--out FILE]
       [--poke F:ADDR=VV[VV...],...]
What routines really do: run tools/emu from START and, for every call of a watched routine, list what it writes
between entry and return (the stack pointer back above its return address): RAM 0000-07FF (not the stack page),
WRAM 6000-7FFF, PPU and APU registers, nametables, CHR-RAM, palette (through $2007), OAM DMA, and the VRAM queue records
(0700) with bytes it wrote, as PPU address x length (v = vertical). Writes by an NMI that comes in
during the routine are not counted, unless the routine itself runs in the NMI. Used to check names that came from
reading the code.
  START       a Nestopia save state (.bin, e.g. out/play_boost/state_*.bin), "power" (power-on), or a battery save
              (.sav, e.g. from late_game.make: loaded and continued as tools/check_sprites.boot does, 760 frames not
              watched unless --watch-boot; frames count from there)
  --keys      as tools/emu: frame:buttons(hex: A1 B2 Sel4 Sta8 U10 D20 L40 R80):length, frames counted from START
  --poke      at frame F (counted as --keys), write bytes VV... from ADDR on (RAM 0000-07FF or WRAM 6000-7FFF), e.g.
              to give EXP or items before a battle ends
  --watch     routines as bank:address; --inferred adds every labels.csv row whose comment says "inferred"
Per routine: calls, first/last frame, callers, A/X/Y at entry, and the writes of its most common kinds of call
(address ranges, values when there are few; nametable as PPU addresses, CHR as tile numbers), the first calls in
detail. --watch-boot: with a .sav START, also watch the boot and Continue.
A routine that leaves through a far-call veneer or drops its return address ends where the stack says it does."""
import sys,os,csv,argparse,collections
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);ROOT=os.path.dirname(T_)
import importlib.util as U
sp=U.spec_from_file_location('nesemu',os.path.join(T_,'emu/__main__.py'));E=U.module_from_spec(sp);sp.loader.exec_module(E)
DETAIL=12

def ranges(idx,fmt='%04X'):
    out=[];idx=sorted(idx)
    for i in idx:
        if out and i==out[-1][1]+1:out[-1][1]=i
        else:out.append([i,i])
    return ','.join(fmt%a if a==b else (fmt+'-'+fmt)%(a,b) for a,b in out)

def describe(w,n):
    """-> short text of a set of writes {(kind, address)}; n = the machine at return (values of few writes; the VRAM
    queue at 0700 read as its records: PPU address x length)"""
    by=collections.defaultdict(list)
    for k,a in w:by[k].append(a)
    p=[];ram=by['ram']
    q=[a for a in ram if 0x700<=a<0x770];sent=sorted(by['q'])     # 0770 on: the map header
    if q or sent:
        ram=[a for a in ram if not 0x700<=a<0x770];rec=['%04X%sx%d'%(a,'v' if v else '',L) for a,v,L in sent]
        rec+=['%04X%sx%d (not sent yet)'%(a,'v' if v else '',L) for i,a,v,L in queue(n) if any(i<=x<i+3+L for x in q)]
        if len(rec)>12:rec=rec[:12]+['... %d records'%len(rec)]
        p.append('queue '+(' '.join(rec) if rec else 'bytes '+ranges(q)+' (no record yet)'))
    val=lambda xs,get:', '.join('%04X=%02X'%(a,get(a)) for a in sorted(xs)) if len(xs)<=6 else ranges(xs)
    if ram:p.append('RAM '+val(ram,lambda a:n.ram[a]))
    if by['wram']:p.append('WRAM '+val(by['wram'],lambda a:n.wram[a-0x6000]))
    if by['reg']:p.append('regs '+ranges(by['reg']))
    if by['apu']:p.append('APU '+ranges(by['apu']))
    if by['nt']:p.append('NT '+ranges(by['nt']))
    if by['chr']:p.append('CHR tiles '+ranges(sorted({a//16 for a in by['chr']}),'%03X'))
    if by['pal']:p.append('PAL '+ranges([a&31 for a in by['pal']],'%02X'))
    if by['oam']:p.append('OAM DMA page '+ranges(by['oam'],'%02X'))
    return '; '.join(p) or 'nothing'

def queue(n):
    """the VRAM queue's records now: [(RAM address, PPU address, vertical, length)]"""
    out=[];i=0x701
    for _ in range(n.ram[0x700]):
        if i>=0x7FD:break
        L=n.ram[i]&0x7F or 0x80;out.append((i,n.ram[i+1]<<8|n.ram[i+2],n.ram[i]>>7,L));i+=3+L
    return out

class Watch(E.NES):
    """writes are counted for every watched routine still running at the same interrupt depth (an NMI that comes in
    the middle of a routine is not the routine's work); stack page writes are left out"""
    def __init__(s,watch):
        super().__init__();s.watch=watch;s.pend=[];s.f=0;s.depth=0;s.nmisp=[]
        s.st=collections.defaultdict(lambda:{'n':0,'frames':[],'callers':collections.Counter(),'regs':collections.Counter(),'diffs':collections.Counter(),'detail':[]})
    def note(s,k,a):
        for e in s.pend:
            if e[2] is not None and e[6]==s.depth:e[2].add((k,a))
    def wr(s,a,v):
        if s.pend:
            if a<0x2000:
                a&=0x7FF
                if not 0x100<=a<0x200:s.note('ram',a)
            elif 0x6000<=a<0x8000:s.note('wram',a)
            elif a<0x4000:
                if a&7==7:
                    q=s.v&0x3FFF;s.note('chr' if q<0x2000 else 'nt' if q<0x3F00 else 'pal',q)
                else:s.note('reg',0x2000|a&7)
            elif a==0x4014:s.note('oam',v)
            elif a<0x4018:s.note('apu',a)
        super().wr(a,v)
    def nmi(s):
        for i,a,v,L in queue(s) if s.pend else ():      # records the NMI is about to send: whose bytes they are
            for e in s.pend:
                if e[6]==s.depth and any(('ram',x) in e[2] for x in range(i,i+3+L)):e[2].add(('q',(a,v,L)))
        super().nmi();s.depth+=1;s.nmisp.append(s.sp)
    def step(s):
        k=(s.b,s.pc)
        if s.pc>=0x8000 and k in s.watch:
            r=s.ram[0x100|(s.sp+1)&255]|s.ram[0x100|(s.sp+2)&255]<<8   # return address - 1, when entered by JSR
            d=s.st[k];d['n']+=1
            if len(d['frames'])<2:d['frames'].append(s.f)
            else:d['frames'][1]=s.f
            d['callers']['%04X'%((r-2)&0xFFFF)]+=1;d['regs']['A%02X X%02X Y%02X'%(s.a,s.x,s.y)]+=1
            s.pend.append([k,s.sp,set(),s.f,(s.a,s.x,s.y),0,s.depth])
        rti=s.depth and s.r(s.pc)==0x40
        super().step()
        if rti and s.sp==(s.nmisp[-1]+3)&255:s.depth-=1;s.nmisp.pop()
        while s.pend and s.pend[-1][6]==s.depth and ((s.sp-s.pend[-1][1])&255)>=2 and ((s.sp-s.pend[-1][1])&255)<0x80:
            k,_,w,f,(A,X,Y),_,_=s.pend.pop()
            t=describe(w,s);d=s.st[k];d['diffs'][t]+=1
            if len(d['detail'])<DETAIL:d['detail'].append('f%d A%02X X%02X Y%02X -> %s'%(f,A,X,Y,t))

def inferred():
    out={}
    for r in csv.reader(open(os.path.join(ROOT,'labels.csv'))):
        if len(r)>3 and r[0] not in('bank','*') and 'inferred' in r[3]:out[(int(r[0],16),int(r[1],16))]=r[2]
    return out

def names():
    out={}
    for r in csv.reader(open(os.path.join(ROOT,'labels.csv'))):
        if len(r)>2 and r[0] not in('bank','*'):
            try:out[(int(r[0],16),int(r[1],16))]=r[2]
            except ValueError:pass
    return out

def main():
    ap=argparse.ArgumentParser();ap.add_argument('start');ap.add_argument('--frames',type=int,default=600);ap.add_argument('--keys',default='')
    ap.add_argument('--watch',default='');ap.add_argument('--inferred',action='store_true');ap.add_argument('--shot',nargs='*',default=[])
    ap.add_argument('--out');ap.add_argument('--watch-boot',action='store_true');ap.add_argument('--poke',default='');o=ap.parse_args()
    nm=names();w={}
    if o.inferred:w.update(inferred())
    for x in o.watch.split(','):
        if x:b,a=x.split(':');k=(int(b,16),int(a,16));w[k]=nm.get(k,'%s'%x)
    n=Watch(set(w))
    ks=[(int(f),int(b,16),int(l)) for f,b,l in (k.split(':') for k in o.keys.split(',') if k)]
    sh=dict((int(x.split(':')[0]),x.split(':')[1]) for x in o.shot)
    pk=collections.defaultdict(list)
    for x in o.poke.split(','):
        if x:f,r=x.split(':');a,v=r.split('=');pk[int(f)].append((int(a,16),bytes.fromhex(v)))
    if o.start.endswith('.bin'):n.load(open(o.start,'rb').read())
    elif o.start!='power':                       # battery save: put in at frame 30, Down (Continue), Start; as check_sprites.boot
        sav=open(o.start,"rb").read();keep=n.watch
        if not o.watch_boot:n.watch=set()
        for f in range(760):
            if f==30:n.wram[:len(sav)]=sav
            n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0;n.frame()
        n.watch=keep
    for f in range(o.frames):
        n.f=f
        for a,v in pk.get(f,()):
            for i,b in enumerate(v):
                if a+i<0x800:n.ram[a+i]=b
                elif 0x6000<=a+i<0x8000:n.wram[a+i-0x6000]=b
                else:sys.exit('--poke: %04X is not RAM or WRAM'%(a+i))
        n.keys=0
        for F,B,L in ks:
            if F<=f<F+L:n.keys|=B
        n.frame()
        if f in sh:n.shot(sh[f])
    L=['watch_calls.py %s, %d frames, keys %s%s'%(o.start,o.frames,o.keys or '-',', poke '+o.poke if o.poke else ''),'']
    for k in sorted(w):
        if k not in n.st:continue
        d=n.st[k];L.append('%02X:%04X %s  calls %d, frames %s, from %s, entry %s'%(k[0],k[1],w[k],d['n'],'-'.join(map(str,d['frames'])),
            ' '.join('%s(%s)x%d'%(c,nm.get((k[0],int(c,16)),''),m) for c,m in d['callers'].most_common(4)),'; '.join('%s x%d'%r for r in d['regs'].most_common(3))))
        for t,m in d['diffs'].most_common(4):L.append('    %dx %s'%(m,t))
        for t in d['detail'][:4]:L.append('      '+t)
    L+=['','not reached: '+' '.join('%02X:%04X %s'%(k[0],k[1],w[k]) for k in sorted(w) if k not in n.st)]
    txt='\n'.join(L)+'\n'
    if o.out:
        os.makedirs(os.path.dirname(o.out) or '.',exist_ok=True);open(o.out,'w').write(txt)
    print(txt if not o.out else 'reached %d of %d watched routines -> %s'%(len(n.st),len(w),o.out))

if __name__=='__main__':main()
