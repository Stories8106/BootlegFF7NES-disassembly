"""check_battery.py   buy the Battery in tools/emu: first offer (walk into map 67 from 14, script 02:5E) and repeat offer (script 00:84), rich and poor; FF7_ROM picks the ROM"""
import sys
sys.path.append('tools')
import check_sprites as C, decode_maps as M, decode_objects as O, late_game as L, save_format as S
def run(name,gil,first,frames=4000,shots=()):
    m=0x14 if first else 0x67
    if first:
        r=[r for r in O.recs(O.maps()[m]) if r[0]&15==0 and r[1]==0x67][0];px,py=r[6]|r[7]<<8,(r[8]|r[9]<<8)+16
    else: px,py=0x70,0x60
    Q=M.Map(m);sx=max(0,min(px-120,Q.w*256-256));sy=max(0,min(py-120,Q.ht*240-240))
    clear=(0x4C,0x4D,0x4E,0x4F,0x50);sav=L.make(m,px-sx&255,py-sy&255,(sy//240)*Q.w+sx//256,sx%256,sy%240,facing=4,clear=clear,gil=gil,party=(0,1,2))
    for s in range(3):
        b,i=S.read(sav,s);b=bytearray(b);A=Q.npcs()
        for k,a in enumerate(A):
            if k and not first: b[0x500+10*k:0x50A+10*k]=a
        if not first: b[0x500+10*len(A):0x600]=b'\xFF'*(0x100-10*len(A))
        S.put(b,'key_items',[0,0]);S.write(sav,s,b,i)
    n=C.boot(sav);G=lambda:n.wram[0x2E]|n.wram[0x2F]<<8|n.wram[0x30]<<16;g0=G();last='';texts=0
    for f in range(frames):
        n.keys=0x10 if f<40 else 1 if f%60<4 and f>150 else 0
        n.frame()
        if f in shots: n.shot('out/bat_%s_%d.png'%(name,f))
        if G()!=g0: break
    print(name,'map %02X'%n.ram[0x89],'gil',g0,'->',G(),'key items %02X'%n.wram[0x23A],'frame',f,flush=True)
if __name__=='__main__':
    for f in (0,1):
        for g in (1000,100,99): run('%s%d'%('first' if f else 'again',g),g,f)
