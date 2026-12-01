"""check_sfx.py   look for sound effects at run time in tools/emu: log every APU write (4000-4013, 4015, 4017) with the
code that made it. Writes through the driver's WRAM stub (6EF0) are counted by driver track 6E38 (0-3 music, 4-7
effects); any other writer is listed by bank:address. Also logs play-song calls (03:9D18, A) and driver control
values (03:9EED, 6EFF). Scenarios: power-on + title + Continue, field menu, item shop purchase, a chest, a random
battle fought with A. FF7_ROM picks the ROM."""
import sys,collections,importlib.util as u
sys.path.append('tools')
import late_game as L, save_format as S, decode_maps as M, decode_objects as O, check_chests as CC
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');E=u.module_from_spec(sp);sp.loader.exec_module(E)
class N(E.NES):
    def __init__(s):
        super().__init__();s.cur=(0,0);s.ev=collections.Counter();s.songs=[];s.ctl=collections.Counter();s.f=0
    def step(s):
        pc=s.pc
        if s.b==3:
            if pc==0x9D18: s.songs.append((s.f,s.a))
            elif pc==0x9EED: s.ctl[s.wram[0xEFF]]+=1
        s.cur=(s.b,pc);super().step()
    def wr(s,a,v):
        if 0x4000<=a<=0x4017 and a not in (0x4014,0x4016):
            b,pc=s.cur
            s.ev[('track %d'%s.wram[0xE38],) if pc==0x6EF0 else ('direct %02X:%04X'%(b,pc),'%04X'%a)]+=1
        super().wr(a,v)
    def frame(s): s.f+=1;super().frame()
def boot(sav=None,frames=760):
    n=N()
    for f in range(frames):
        if f==30 and sav:
            for i,x in enumerate(sav): n.wram[i]=x
        n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0
        n.frame()
    n.keys=0;return n
def press(n,seq,wait=40):
    for k in seq:
        n.keys=k
        for _ in range(6): n.frame()
        n.keys=0
        for _ in range(wait): n.frame()
def report(name,n):
    print('== %s (%d frames)'%(name,n.f))
    print('   songs started:',' '.join('f%d:%d'%x for x in n.songs) or '-','  driver control 6EFF:',dict(n.ctl))
    for k,c in sorted(n.ev.items()): print('   %-28s %6d writes'%(' '.join(k),c))
A,B,St,U,D,Lf,R=1,2,8,0x10,0x20,0x40,0x80
if __name__=='__main__':
    only=sys.argv[1:]
    if not only or 'menu' in only:
        n=boot();report('power-on, title, Continue (no save: new game?)',n)
        n=boot(L.make(0x1A,0x80,0x90));press(n,[St,D,D,A,B,U,A,B,B,D,D,D,A,A,B,B,B]);report('field menu: items, equip',n)
        Q=M.Map(0x79);sav=L.make(0x79,192,112,0,0,0,facing=4,gil=5000)
        n=boot(sav);press(n,[U],30);press(n,[A,A,0,0,A,A,A,D,A,A,B,B,B,B]);report('item shop: buy',n)
    if not only or 'chest' in only:
        m,r=[q for q in CC.chests() if q[0]==0x11][0];Q=M.Map(m);Acts=[bytearray(a) for a in Q.npcs()];c=Acts[r[6]];cx,cy=c[4]|c[5]<<8,c[6]|c[7]<<8
        px,py=cx,cy+16;sx,sy=max(0,min(px-120,Q.w*256-256)),max(0,min(py-120,Q.ht*240-240))
        sav=L.make(m,px-sx&255,py-sy&255,(sy//240)*Q.w+sx//256,sx%256,sy%240,facing=4)
        for s in range(3):
            body,inf=S.read(sav,s);body=bytearray(body)
            for i,a in enumerate(Acts):
                if i: body[0x500+10*i:0x50A+10*i]=a
            body[0x500+10*len(Acts):0x600]=b'\xFF'*(0x100-10*len(Acts));S.put(body,'chests',[0]*len(S.get(body,'chests')));S.write(sav,s,body,inf)
        n=boot(sav);b=bytes(n.wram[0xCF:0xE0]);press(n,[U],20);press(n,[A,0,A,0,A,A]);report('chest map %02X (items changed: %s)'%(m,bytes(n.wram[0xCF:0xE0])!=b),n)
    if not only or 'battle' in only:
        import random,check_areas as AR
        R=AR.regions(0);c=[q for q in R if sum((q[0]+d,q[1]+e) in R for d in range(-2,3) for e in range(-2,3))>=22]
        for x,y in random.Random(5).sample(c,8):
            px,py=(x*16-0x80)%4096,(y*16-0x70)%3840;n=boot(L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240,level=20))
            for i in range(2600):
                n.keys=(0x80,0x20,0x40,0x10)[(i//48)%4];n.frame()
                if n.ram[0x4F]==4: break
            if n.ram[0x4F]==4: break
        inb=n.ram[0x4F]==4;n.keys=0;n.ev.clear();n.songs=[];n.ctl.clear();f0=n.f
        for i in range(3600):
            n.keys=1 if i%30<4 else 0;n.frame()
            if i==1200: n.shot('out/sfx_battle.png')
        report('random battle (started: %s; counts from the battle start, frame %d), pressing A'%(inb,f0),n)
