"""check_sell.py [keys...]   no keys: sell one X-Potion and one X-Mega at the item shop on map 79 in tools/emu and print the gil each brings;
FF7_ROM picks the ROM. With keys (W = wait), step the shop and screenshot each step to out/sell_N.png."""
import sys
sys.path.append('tools')
import check_sprites as C, decode_maps as M, late_game as L, save_format as S
K=dict(W=0,A=1,B=2,U=0x10,D=0x20,L=0x40,R=0x80)
def boot(m=0x79,px=192,py=112,facing=4):
    Q=M.Map(m);sx=max(0,min(px-120,Q.w*256-256));sy=max(0,min(py-120,Q.ht*240-240))
    sav=L.make(m,px-sx&255,py-sy&255,(sy//240)*Q.w+sx//256,sx%256,sy%240,facing=facing,gil=1000,party=(0,1,2))
    for s in range(3):
        b,i=S.read(sav,s);b=bytearray(b);it=[1]*17;S.put(b,'items',it);S.write(sav,s,b,i)
    return C.boot(sav)
def press(n,k,w=40):
    n.keys=K[k]
    for _ in range(6): n.frame()
    n.keys=0
    for _ in range(w): n.frame()
G=lambda n:n.wram[0x2E]|n.wram[0x2F]<<8|n.wram[0x30]<<16
def sell(item,shot=None):
    n=boot();press(n,'U',30)
    for k in 'A A W W R A W W'.split()+['R','W']*((item-1)//6)+['D']*((item-1)%6): press(n,k)
    if shot: n.shot(shot)
    press(n,'W');g=G(n);press(n,'A');press(n,'A');press(n,'W');return G(n)-g,n.wram[0xCF+item-1]
if __name__=='__main__' and len(sys.argv)==1:
    import os;r=os.path.basename(os.environ.get('FF7_ROM','original'))
    for item,name in ((4,'X-Potion'),(7,'X-Mega')): print(r,name,'sold for',*sell(item,'out/sell_%s_%s.png'%(name,r))[:1])
elif __name__=='__main__':
    n=boot();press(n,'U',30)
    for i,k in enumerate(sys.argv[1:]):
        press(n,k);n.shot('out/sell_%d.png'%i);print(i,k,'gil',G(n),'items',list(n.wram[0xCF:0xCF+8]))
