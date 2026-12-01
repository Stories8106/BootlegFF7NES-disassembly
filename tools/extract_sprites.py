"""extract_sprites.py   gfx/enemies/*.png (ids 8-99), gfx/battle_screen.png, gfx/battle_party.png, gfx/field_sprites.png
Enemy record: banks 34 (id < 35h) / 33 (id-35h), ptr w[8000+2*i]: rows, cols, tile count, offsets to CHR, attributes, palette (8 bytes), tile map.
Field actor (077A list): bytes 8-9 -> frames of 8 bytes (4 tiles TL TR BL BR: tile, attr) indexed by byte 1; tiles from the map's OBJ page (077C), palettes 07D0."""
import os,sys
from PIL import Image,ImageDraw
from rom import bank
import decode_maps as M, decode_battle as T
PAL=M.PAL;BG=(60,60,70)
def w(d,a): return d[a-0x8000]|d[a-0x7FFF]<<8
def tile(px,C,t,x0,y0,pal,flip=0,trans=True,behind=None):
    for y in range(8):
        lo,hi=C[t*16+y],C[t*16+8+y]
        for x in range(8):
            v=(lo>>(7-x)&1)|(hi>>(7-x)&1)<<1
            if v or not trans: px[x0+(7-x if flip&0x40 else x),y0+(7-y if flip&0x80 else y)]=PAL[pal[v]&0x3F]
def enemy(e):
    d=bank(0x34 if e<0x35 else 0x33);p=w(d,0x8000+2*(e if e<0x35 else e-0x35));r=d[p-0x8000:]
    rows,cols,n,ch,at,pa,nt=r[:7];C=r[ch:ch+n*16];P=r[pa:pa+8];R=rows*8;W=cols*8
    im=Image.new('RGB',(W,R),PAL[P[0]&0x3F]);px=im.load()
    for y in range(rows):
        for x in range(cols):
            t=r[nt+y*cols+x];bx,by=x//2,y//2;a=r[at+(by>>1)*((cols+3)>>2)+(bx>>1)];q=a>>(((by&1)*2+(bx&1))*2)&1
            if t<n: tile(px,C,t,x*8,y*8,P[q*4:q*4+4],trans=False)
    return im,(rows,cols,n)
def screen(i,d=bank(5)):
    p=w(d,0x8000);o,b,nt,pl=[w(d,p+8*i+2*j) for j in range(4)];C=d[b-0x8000:b-0x7000];A=d[nt-0x8000:nt-0x8000+1024];P=d[pl-0x8000:pl-0x7FE0]
    im=Image.new('RGB',(256,240));px=im.load()
    for r in range(30):
        for c in range(32):
            q=A[960+(r//4)*8+c//4]>>((r&2)*2+(c&2))&3;tile(px,C,A[r*32+c],c*8,r*8,[P[0]]+list(P[q*4+1:q*4+4]),trans=False)
    return im,d[o-0x8000:o-0x7000],P
def frame(C,fr,P,n=4):
    im=Image.new('RGB',(16,16),BG);px=im.load()
    for i in range(4):
        t,a=fr[2*i],fr[2*i+1];q=(a&3)*4
        tile(px,C,t,(i&1)*8,(i>>1)*8,[0]+list(P[q+1:q+4]),a)
    return im
def field(m):
    Q=M.Map(m);d=Q.b;C=d[Q.chr1-0x8000:Q.chr1-0x7000].ljust(4096,b'\0');P=d[Q.objpal-0x8000:Q.objpal-0x7FF0];out=[]
    for i,a in enumerate(Q.npcs()):
        p=a[8]|a[9]<<8
        if p<0x8000: continue
        out.append((i,a,[frame(C,d[p-0x8000+8*k:p-0x7FF8+8*k],P) for k in range(12)]))
    return out
if __name__=='__main__':
    os.makedirs('gfx/enemies',exist_ok=True)
    N=T.names(10);ims=[]
    for e in range(8,100):
        try: im,s=enemy(e)
        except Exception as x: print('enemy',e,x);continue
        im.save('gfx/enemies/%02d.png'%e);ims.append((e,im,N[e] if e<len(N) else ''))
    print('enemies',len(ims))
    o=Image.new('RGB',(1200,1600),(40,40,40));d=ImageDraw.Draw(o);x=y=h=0
    for e,im,nm in ims:
        W=max(im.width,72)+6
        if x+W>o.width: x=0;y+=h;h=0
        o.paste(im,(x+2,y+13));d.text((x+2,y),'%d %s'%(e,nm[:11]),fill='white');x+=W;h=max(h,im.height+18)
    o=o.crop((0,0,o.width,y+h))
    o.save('gfx/enemies_sheet.png')
    im,C,P=screen(5);im.save('gfx/battle_screen.png')
    o=Image.new('RGB',(3*36,7*28),BG);px=o.load();b4=bank(4)
    for c in range(7):
        q=w(b4,0x9234+2*c);ln=[0,0x18,0x30]            # F510: ready, attack, down; later offsets run past the data
        for k,off in enumerate(ln):
            f=b4[q-0x8000+off:q-0x8000+off+24]
            for i in range(12):
                t,a=f[2*i],f[2*i+1];pp=P[16+(a&3)*4:20+(a&3)*4]
                if 16*t+16<=len(C): tile(px,C,t,k*36+(i%4)*8,c*28+(i//4)*8,pp,a)
    o.resize((o.width*3,o.height*3),0).save('gfx/battle_party.png')
    seen={};tot=0
    for m in range(M.NMAPS):
        for i,a,fr in field(m):
            tot+=1;key=b''.join(f.tobytes() for f in fr)
            seen.setdefault(key,(m,i,fr,[]))[3].append('%02X:%d'%(m,i))
    L=list(seen.values());print('field actors',tot,'distinct',len(L))
    cols=4;o=Image.new('RGB',(cols*260,((len(L)+cols-1)//cols)*20),BG);d=ImageDraw.Draw(o)
    for k,(m,i,fr,ws) in enumerate(L):
        x,y=k%cols*260,k//cols*20;d.text((x,y+4),'%02X:%d'%(m,i),fill='white')
        for j,f in enumerate(fr): o.paste(f,(x+44+j*17,y+2))
    o.save('gfx/field_sprites.png');print(o.size)
