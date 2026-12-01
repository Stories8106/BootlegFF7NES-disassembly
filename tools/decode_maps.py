"""decode_maps.py [--map HEX] [--overlay] [--out DIR]   field maps 00-A5 (166) from the raw tables -> PNGs
Record: 01:w[8002] + 8*map: $50 (bank + header index), $51 (same for room CHR), room/screen. Header: see REVERSE.md."""
import sys,argparse,os
from PIL import Image,ImageDraw
from rom import bank
NMAPS=0xA6
def pal():
    src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'emu/__main__.py')).read()
    i=src.index('PAL=');g={};
    exec(src[i:src.index('\n',i)],g);return [tuple(c.to_bytes(3,'big')) for c in g['PAL']]
PAL=pal()
def w(d,a): return d[a-0x8000]|d[a-0x7FFF]<<8
b1=bank(1);T=w(b1,0x8002)
def rec(m): return b1[T-0x8000+8*m:][:8]
class Map:
    def __init__(s,m):
        s.id=m;r=rec(m);s.b=bank(r[0]&0x3F);s.bank=r[0]&0x3F;s.b2=bank(r[1]&0x3F);s.room=r[2];s.anim=bank(0)[0x6748+m]
        q=w(s.b,0x8000+2*(r[0]>>6));s.hdr=q;h=s.b[q-0x8000:q-0x8000+14];s.h=h
        s.w,s.ht,s.count=h[0],h[1],h[5];s.world=h[7]!=0;n=s.w*s.ht
        s.coll,s.actors,s.chr1=h[8]|h[9]<<8,h[10]|h[11]<<8,h[12]|h[13]<<8
        a=q+14;s.nt=[w(s.b,a+2*i) for i in range(n)];a+=2*n;s.at=[w(s.b,a+2*i) for i in range(n)];a+=2*n
        s.objpal=w(s.b,a);a+=2;s.bgpal=[w(s.b,a+2*i) for i in range(s.count)];a+=2*s.count;s.chr=[w(s.b,a+2*i) for i in range(s.count)]
        s.chrb=s.b
        if s.count>=2: p=w(s.b2,0x8000+2*(r[1]>>6));s.chr=[w(s.b2,p+2*i) for i in range(s.count)];s.chrb=s.b2
        if s.world: s.w=s.ht=16
    def screens(s): return [s.room] if s.count>=2 else range(s.w*s.ht)
    def tiles(s,k):                       # 960 tile ids, 64 attribute bytes
        if s.world: d=bank(0x37+k//32);p=w(d,0x8000+2*(k%32));at=w(s.b,s.at[0]+2*k);return d[p-0x8000:p-0x8000+960],s.b[at-0x8000:at-0x8000+64]
        return s.b[s.nt[k]-0x8000:s.nt[k]-0x8000+960],s.b[s.at[k]-0x8000:s.at[k]-0x8000+64]
    def palette(s,k): i=k if s.count>=2 else 0;p=s.bgpal[i];return s.b[p-0x8000:p-0x8000+16]
    def chrdata(s,k):
        i=k if s.count>=2 else 0;p=s.chr[i];C=bytearray(s.chrb[p-0x8000:p-0x8000+0x1000].ljust(0x1000,b'\0'))   # reads past FFFF run into RAM on the console: unused tiles
        if not s.world: C[0xA60:0xB00]=b1[0x7B71:0x7C11]          # window tiles A6-AF, written over every non-world map
        if s.anim: p=w(b1,w(b1,0xF100)+2*s.anim);C[0:0x40]=b1[p-0x8000:p-0x8000+0x40]   # animated tiles 0-3, first frame
        return C
    def draw(s,k):
        nt,at=s.tiles(k);P=s.palette(k);C=s.chrdata(k);im=Image.new('RGB',(256,240));px=im.load()
        for r in range(30):
            for c in range(32):
                t=nt[r*32+c]*16;q=at[(r//4)*8+c//4]>>((r&2)*2+(c&2))&3
                for y in range(8):
                    lo,hi=C[t+y],C[t+8+y]
                    for x in range(8):
                        v=(lo>>(7-x)&1)|(hi>>(7-x)&1)<<1
                        px[c*8+x,r*8+y]=PAL[(P[q*4+v] if v else P[0])&0x3F]
        return im
    def kind(s,tx,ty):                    # collision nibble of a 16x16 cell, whole-map coordinates (00:80D9)
        st=s.w*8;d=bank(0x3F) if s.world else s.b;v=d[s.coll-0x8000+ty*st+tx//2];return v&15 if tx&1 else v>>4
    def npcs(s):
        o=s.actors-0x8000;out=[]
        while s.b[o]!=0xFF and len(out)<25: out.append(s.b[o:o+10]);o+=10
        return out
    def image(s):
        if s.count>=2: return s.draw(s.room)
        im=Image.new('RGB',(256*s.w,240*s.ht))
        for k in s.screens(): im.paste(s.draw(k),(256*(k%s.w),240*(k//s.w)))
        return im
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--map');p.add_argument('--overlay',action='store_true');p.add_argument('--out',default='gfx/maps');o=p.parse_args();os.makedirs(o.out,exist_ok=True)
    for m in ([int(o.map,16)] if o.map else range(NMAPS)):
        M=Map(m);im=M.image();im.save('%s/map_%02X.png'%(o.out,m))
        print('%02X bank %02X hdr %04X %dx%d rooms %d room %d npcs %d'%(m,M.bank,M.hdr,M.w,M.ht,M.count,M.room,len(M.npcs())),im.size,flush=True)
