"""src_gfx.py: graphics in src/ as their own files, included with .incbin (used by make_src.py).

  python3 tools/src_gfx.py png2chr IN.png OUT.chr     PNG (4 grays, 16 tiles a row) -> NES 2bpp CHR; the Makefile runs it
  python3 tools/src_gfx.py chr2png IN.chr OUT.png     the other way

What becomes a file (decoders: decode_maps.py, extract_sprites.py, extract_portraits.py):
  src/gfx/maps/*.png      map BG CHR sets (header CHR pointers, the $51 bank for room sets) and OBJ CHR (header byte 12)
  src/gfx/maps/*.nam      map nametables (960 tile bytes + the 64-byte attribute block when it follows; else .nt + .atr)
  src/gfx/world/*.nt,.atr world map nametables (banks 37-3E) and attribute blocks (bank 36)
  src/gfx/screens/*       full screens 0-6 (bank 05; 5 is the battle screen) and 7-11 (bank 01): CHR, 1 KB nametable
  src/gfx/font.png        bank 0F font, 8000 up to the dialogue tables
  src/gfx/portraits/*.png bank 35 portrait tiles (the 4 palette bytes in front stay in the source)
  src/gfx/enemies/*.png   tiles of the enemy graphics records (banks 33/34; header, map, attributes, palette stay)
  src/gfx/anims/*.png     tiles of the battle animation graphics (bank 32, bank 35 entries 45-59; same record format)
  src/data/collision/*.col collision maps (bank 3F: the world; else the map's bank), binary
  src/gfx/glyphs/*.png    the two-byte glyph font, banks 08/09: 16x16 glyphs, 2 colors (PNG 'format' = glyph16)
The game uploads whole 4 KB pages, but a page often runs on into other data; a region ends at the next thing this
or another decoder knows (item, table, code, pointer byte, another region), so files never overlap anything.
CHR is the source of truth as PNG: index 0-3 = the 2-bit pixel value (shown as 4 grays); the tile count is kept in
the PNG's 'tiles' text chunk (without it, every tile in the image is written); 'skip' = blank tiles in front that keep
the game's tile numbering when the data starts after a table (the font: tile n of the image is character n)."""
import sys,os,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from PIL import Image,PngImagePlugin

GRAYS=[(0,0,0),(85,85,85),(170,170,170),(255,255,255)]

def chr2png(data,fn,skip=0):
    """skip: blank tiles in front, so the image keeps the game's tile numbering (they are not written back)"""
    data=bytes(16*skip)+data;n=len(data)//16;W=16;H=(n+W-1)//W
    im=Image.new('P',(W*8,H*8),0);im.putpalette([c for g in GRAYS for c in g])
    px=im.load()
    for t in range(n):
        for y in range(8):
            lo,hi=data[16*t+y],data[16*t+8+y]
            for x in range(8):px[t%W*8+x,t//W*8+y]=(lo>>(7-x)&1)|(hi>>(7-x)&1)<<1
    info=PngImagePlugin.PngInfo();info.add_text('tiles',str(n))
    if skip:info.add_text('skip',str(skip))
    im.save(fn,pnginfo=info)

def glyph2png(data,fn):
    """two-byte glyph font (banks 08/09): pairs of 16x16 glyphs in 64 bytes, 4 tiles (TL TR BL BR) of 16 bytes, the
    even glyph in the first 8 bytes of each and the odd one in the last 8 (1bpp). Image: 32 glyphs a row,
    index = the stored bit (1 drawn black)"""
    n=len(data)//32;W=32;H=(n+W-1)//W
    im=Image.new("P",(W*16,H*16),0);im.putpalette([255,255,255,0,0,0]);px=im.load()
    for g in range(n):
        base=(g>>1)*64+(g&1)*8
        for t in range(4):
            for y in range(8):
                v=data[base+16*t+y]
                for x in range(8):px[g%W*16+(t&1)*8+x,g//W*16+(t>>1)*8+y]=v>>(7-x)&1
    info=PngImagePlugin.PngInfo();info.add_text('format','glyph16');info.add_text('glyphs',str(n));im.save(fn,pnginfo=info)

def png2glyph(im):
    W=im.width//16;n=int(im.info['glyphs']);px=im.load();out=bytearray(32*n)
    for g in range(n):
        base=(g>>1)*64+(g&1)*8
        for t in range(4):
            for y in range(8):
                v=0
                for x in range(8):v|=(px[g%W*16+(t&1)*8+x,g//W*16+(t>>1)*8+y]&1)<<(7-x)
                out[base+16*t+y]=v
    return bytes(out)

def png2chr(fn):
    im=Image.open(fn)
    if im.info.get('format')=='glyph16':return png2glyph(im)
    if im.mode!='P':raise SystemExit('%s: needs an indexed PNG with 4 colors (index = pixel value)'%fn)
    W=im.width//8;n=int(im.info.get('tiles',W*(im.height//8)));px=im.load();out=bytearray()
    for t in range(int(im.info.get('skip',0)),n):
        lo=bytearray(8);hi=bytearray(8)
        for y in range(8):
            for x in range(8):
                v=px[t%W*8+x,t//W*8+y]
                if v>3:raise SystemExit('%s: pixel value %d at tile %d (only 0-3)'%(fn,v,t))
                lo[y]|=(v&1)<<(7-x);hi[y]|=(v>>1)<<(7-x)
        out+=lo+hi
    return bytes(out)

def candidates():
    """[(bank, address, max length, path without extension, kind 'chr'/'bin', ends early ok)]"""
    import decode_maps as DM
    from rom import bank
    out=[]
    w=lambda d,a:d[a-0x8000]|d[a-0x7FFF]<<8
    for m in range(DM.NMAPS):
        try:Q=DM.Map(m)
        except Exception:continue
        cb=DM.rec(m)[1]&0x3F if Q.count>=2 else Q.bank
        if Q.coll>=0x8000:                         # collision: a nibble per 16x16 cell, 8 bytes per screen width a row
            out.append((0x3F if Q.world else Q.bank,Q.coll,(8*16*240) if Q.world else 8*Q.h[0]*15*Q.h[1],'data/collision/%02X'%m,'col'))
        for k,p in enumerate(Q.chr):
            if p>=0x8000:out.append((cb,p,0x1000,'maps/bg_%02X_%04X'%(cb,p),'chr'))
        if Q.chr1>=0x8000:out.append((Q.bank,Q.chr1,0x1000,'maps/obj_%02X_%04X'%(Q.bank,Q.chr1),'chr'))
        if Q.world:
            for k in range(256):
                d=0x37+k//32;p=w(bank(d),0x8000+2*(k%32));out.append((d,p,960,'world/nt_%02X'%k,'nt'))
                at=w(Q.b,Q.at[0]+2*k);out.append((Q.bank,at,64,'world/atr_%02X'%k,'atr'))
            continue
        for k,(p,a) in enumerate(zip(Q.nt,Q.at)):
            if a==p+960:out.append((Q.bank,p,1024,'maps/%02X_%d'%(m,k),'nam'))
            else:out+=[(Q.bank,p,960,'maps/%02X_%d'%(m,k),'nt'),(Q.bank,a,64,'maps/%02X_%d'%(m,k),'atr')]
    for sb,tab,cnt,first in ((5,0x8000,7,0),(1,0x8004,5,7)):   # full screens: 0-6 bank 05, 7+ bank 01 (0E:DE2C)
        d5=bank(sb);t=w(d5,tab)
        for i in range(cnt):
            o,b,nt,pl=[w(d5,t+8*i+2*j) for j in range(4)];k=first+i
            out.append((sb,b,0x1000,'screens/%d_bg'%k,'chr'))
            if o!=b:out.append((sb,o,0x1000,'screens/%d_obj'%k,'chr'))
            out.append((sb,nt,1024,'screens/%d'%k,'nam'))
    out.append((0x0F,0x8000,0x1000,'font','chr'))
    out+=[(0x08,0x8000,0x8000,'glyphs/08','glyph'),(0x09,0x8000,0x8000,'glyphs/09','glyph')]
    # graphics records (src_data.gfx_records: enemies 33/34, battle animations 32/35): the tiles become a file
    import src_data as SD
    for b,n,i,p,r,name,path in SD.gfx_records():out.append((b,p+r[3],16*r[2],'%s/%02X_%04X'%(path,b,p),'chr'))
    d=bank(0x35)
    for i in list(range(1,37))+list(range(61,71)):
        p=w(d,0x8000+2*i);out.append((0x35,p+4,256,'portraits/%02d'%i,'chr'))
    return out

SKIP={}
EXT={'col':'.col','chr':'.chr','glyph':'.chr','nam':'.nam','nt':'.nt','atr':'.atr'}

def regions(banks,data,R):
    """-> {bank: {address: (length, file name relative to src/ or build/, kind)}}, nothing overlapping anything"""
    cand=candidates();res=collections.defaultdict(dict)
    starts=collections.defaultdict(set)
    for b,a,n,p,k in cand:starts[b].add(a)
    seen={}
    for b,a,n,p,k in sorted(cand,key=lambda x:(x[0],x[1],-x[2])):
        if (b,a) in seen:continue
        d=data[b];B=banks[b];a0=a
        from make_src import FIXED
        if k=='chr':                                 # CHR starting under a table (the font under 0F's dialogue groups):
            for _ in range(8):                       # start at the first whole tile after it
                end=max([x+2*m for x,(m,_) in d.words.items() if x<=a<x+2*m]+[x+L for x,(L,_,_) in d.items.items() if x<=a<x+L]+[0])
                if end<=a:break
                a=a0+(end-a0+15)//16*16
            n-=a-a0
        if any(x<=a<x+L for x,(L,_,_) in res[b].items()):continue
        if any(lo<=a<=hi for lo,hi,_ in B.blocks):continue
        stop={x for x in starts[b] if x>a}|{x for x in d.items if x>a}|{x for x in d.words if x>a}|{lo for lo,hi,_ in B.blocks if lo>a}|{FIXED[b]}
        lim=min([a+n,0x10000]+list(stop))
        e=a
        while e<lim and not B.code[e] and e not in R.get(b,{}):e+=1
        if any(x<a<x+L for x,(L,_,_) in d.items.items()) or any(x<=a<x+2*m for x,(m,_) in d.words.items()):continue
        L=e-a
        if k=='chr':L-=L%16
        if k=='glyph':L-=L%64
        if L<(16 if k in('chr','glyph') else n):continue          # nametables and attribute blocks only whole
        seen[(b,a)]=1;res[b][a]=(L,('' if p.startswith('data/') else 'gfx/')+p+EXT[k],k);SKIP[(b,a)]=(a-a0)//16
    return res

def write(out_src,res,banks):
    """files for the regions: CHR as PNG (src/gfx/..png), the rest as binary (src/gfx/..., src/data/...); both folders
    are generated, so they are cleared first"""
    import shutil
    for x in('gfx','data'):shutil.rmtree(os.path.join(out_src,x),ignore_errors=True)
    for b,rs in res.items():
        buf=banks[b].buf
        for a,(L,fn,k) in rs.items():
            data=bytes(buf[a-0x8000:a-0x8000+L])
            path=os.path.join(out_src,fn[:-4]+'.png' if k in('chr','glyph') else fn)
            os.makedirs(os.path.dirname(path),exist_ok=True)
            if k=='chr':chr2png(data,path,SKIP.get((b,a),0))
            elif k=='glyph':glyph2png(data,path)
            else:open(path,'wb').write(data)

if __name__=='__main__':
    if len(sys.argv)==4 and sys.argv[1]=='png2chr':
        os.makedirs(os.path.dirname(sys.argv[3]) or '.',exist_ok=True);open(sys.argv[3],'wb').write(png2chr(sys.argv[2]))
    elif len(sys.argv)==4 and sys.argv[1]=='chr2png':chr2png(open(sys.argv[2],'rb').read(),sys.argv[3])
    else:print(__doc__)
