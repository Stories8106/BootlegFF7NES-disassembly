"""decode_shops.py [--out F] [--check]   shop stock and prices (bank 0E code, prices in bank 05); --check calls 0E:9D71 / A5B2 in tools/emu"""
import argparse
from rom import bank
import decode_menu_text as M, decode_objects as O
e,b=bank(0xE),bank(5); E=lambda a:e[a-0x8000]; W=lambda d,a:d[a-0x8000]|d[a-0x7FFF]<<8
KIND=('items','equipment','weapon level-up','spell level-up'); CAT=((1,'helmet'),(2,'armor'),(3,'arm'),(4,'accessory'),(5,'weapon'))
def zlist(a):
    o=[]
    while E(a): o.append(E(a));a+=1
    return o
ITEMS=zlist(0x97D8); STOCK=[zlist(W(e,0xE2D0+2*c)) for c in range(5)]; PT=W(b,0x801C)
def item_price(i,sell=0): return E(0x9DA9+i)*(1 if sell else 10)
def equip_price(c,i,sell=0): return b[W(b,PT+2*c)-0x8000+i-1]*(1 if sell else 10)
def name(g,i): return M.text(M.table(g)[i])[0].strip()
def shops():
    for m,p in enumerate(O.maps()):
        for r in O.recs(p) if p else []:
            if r[0]&15 in(1,2): yield m,('inn 100 gil' if r[0]&15==2 else KIND[r[1]])
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--out');p.add_argument('--check',action='store_true');o=p.parse_args()
    rows=[('item',i,name(8,i),item_price(i),item_price(i,1)) for i in ITEMS]
    for c,(g,n) in enumerate(CAT): rows+=[(n,i,name(g,i),equip_price(c,i),equip_price(c,i,1)) for i in STOCK[c]]
    L=['kind\tid\tname\tbuy\tsell']+['\t'.join(map(str,r)) for r in rows]
    if o.out: open(o.out,'w').write('\n'.join(L)+'\n')
    else: print('\n'.join(L))
    by={}
    for m,k in shops(): by.setdefault(k,[]).append('%02X'%m)
    for k,v in by.items(): print('#',k,' '.join(v))
    if o.check:
        import importlib.util as u
        sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m);n=m.NES()
        for _ in range(320): n.frame()
        assert n.b==0xE,n.b
        def call(pc,a):
            s0=n.sp;n.ram[0x100+n.sp]=0x01;n.ram[0x100+(n.sp-1&255)]=0x22;n.sp=n.sp-2&255;n.pc=pc;n.a=a   # returns to 0123
            for _ in range(5000):
                n.step()
                if n.pc==0x123: break
            else: raise SystemExit('no return')
            n.sp=s0;return n.ram[0x8E]|n.ram[0x8F]<<8
        bad=tot=0
        for sell in(0,1):
            n.wram[0xF42]=sell
            for i in ITEMS: tot+=1;bad+=call(0x9D71,i)!=item_price(i,sell)
            for c in range(5):
                n.wram[0xFCA]=c
                for i in STOCK[c]: tot+=1;bad+=call(0xA5B2,i)!=equip_price(c,i,sell)
        print('price check in tools/emu:',tot-bad,'/',tot)
