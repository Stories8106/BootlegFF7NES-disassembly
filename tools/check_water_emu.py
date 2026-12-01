"""check_water_emu.py   Continue on every map with animated tiles in tools/emu: is the tile buffer 0500 the map's own data, and do CHR tiles 0-3 hold one of its 8 steps? FF7_ROM picks the ROM."""
import sys;sys.path.append('tools')
from multiprocessing import Pool
import check_sprites as C, late_game as L, decode_maps as D
from rom import bank
MAPS=[m for m in range(D.NMAPS) if bank(0)[0x6748+m]]
def job(m):
    b1=bank(1);b0=bank(0);k=b0[0x6748+m];p=D.w(b1,D.w(b1,0xF100)+2*k)-0x8000;want=b1[p:p+256]
    t=D.w(b0,0xE67A+2*k)-0x8000;steps=[b''.join(want[16*(i-1):16*i] for i in b0[t+4*s:t+4*s+4]) for s in range(8)]
    n=C.boot(L.make(m,0x80,0x80,D.Map(m).room));seen=set();bad=0
    for f in range(260):
        n.frame();c=bytes(n.chr[:64])
        if c in steps: seen.add(steps.index(c))
        elif f>40: bad+=1
    n.shot('out/wat_%02X.png'%m);return m,n.ram[0x89]==m,bytes(n.ram[0x500:0x600])==want,len(seen),len(set(steps)),bad
if __name__=='__main__':
    ok=0
    with Pool(10,maxtasksperchild=1) as p:
        for m,a,b,s,t,bad in p.imap(job,MAPS): ok+=a and b and s==t and not bad;print('map %02X shown %s buffer ok %s steps seen %d of %d, frames with wrong tiles %d'%(m,a,b,s,t,bad))
    print(ok,'/',len(MAPS))
