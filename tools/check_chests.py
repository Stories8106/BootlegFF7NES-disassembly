"""check_chests.py [map hex ...]   open every chest in tools/emu (save beside it, facing up, press A): item count change vs 00:E0D7, message screenshot out/chest_NN.png"""
import sys,os
sys.path.append('tools')
import check_sprites as C, decode_maps as M, decode_objects as O, late_game as L, save_format as S, decode_battle as T
from rom import bank
b0=bank(0);NM=T.names(8);DIR={'below':(0,16,0x10,4),'above':(0,-16,0x20,0),'left':(-16,0,0x80,12),'right':(16,0,0x40,8)}
def chests(): return [(m,r) for m,p in enumerate(O.maps()) for r in (O.recs(p) if p else []) if r[0]&15==15]
def run(m,r):
    Q=M.Map(m);A=[bytearray(a) for a in Q.npcs()];ci=r[6];c=A[ci];cx,cy=c[4]|c[5]<<8,c[6]|c[7]<<8;it=b0[0x60D7+r[7]]
    for side,(dx,dy,key,fc) in DIR.items():
        px,py=cx+dx,cy+dy
        if px<0 or py<0: continue
        x,y=px-120,py-120
        sx,sy=max(0,min(x,Q.w*256-256)),max(0,min(y,Q.ht*240-240))
        sav=L.make(m,px-sx&255,py-sy&255,(sy//240)*Q.w+sx//256,sx%256,sy%240,facing=fc)
        for s in range(3):
            body,inf=S.read(sav,s);body=bytearray(body)
            for i,a in enumerate(A):
                if i: body[0x500+10*i:0x50A+10*i]=a
            body[0x500+10*len(A):0x600]=b'\xFF'*(0x100-10*len(A))
            body[0xCF:0xCF+17]=bytes([5]*17);S.put(body,'chests',[0]*len(S.get(body,'chests')))
            S.write(sav,s,body,inf)
        n=C.boot(sav);b=list(n.wram[0xCF:0xE0])
        for f in range(700):
            n.keys=key if f<20 else 1 if f%120 in range(30,36) else 0
            n.frame()
            if f==118: n.shot('out/chest_%02d.png'%r[7])
            if list(n.wram[0xCF:0xE0])!=b: break
        else: continue
        e=list(n.wram[0xCF:0xE0])
        return side,[(NM[i+1],e[i]-b[i]) for i in range(17) if e[i]!=b[i]],NM[it]
    return None
if __name__=='__main__':
    w=[int(a,16) for a in sys.argv[1:]]
    for m,r in chests():
        if not w or m in w: print('map %02X chest %d'%(m,r[7]),run(m,r),flush=True)
