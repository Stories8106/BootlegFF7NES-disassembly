"""Menu icons (0F font, single cell) and two-byte glyphs (04:8BD9 / 8CA3): render_glyphs.py -> gfx/menu_glyphs.png"""
from PIL import Image,ImageDraw
from rom import bank
import os
def wide(hi,lo):
    i=(hi-0xB0)*94+lo-0xA1;b,i=8+i//1024,i%1024
    p=(i&~1)*32+(8 if i&1 else 0);return b,0x8000+p,[bank(b)[p+16*t:p+16*t+8] for t in range(4)]
def put(im,x,y,t,s=3,inv=True):
    for r in range(8):
        for c in range(8):
            v=t[r]>>(7-c)&1
            if v!=inv: im.paste((0,0,0),(x+c*s,y+r*s,x+c*s+s,y+r*s+s))
if __name__=='__main__':
    im=Image.new('RGB',(760,260),'white');d=ImageDraw.Draw(im);f=bank(15)
    for k,c in enumerate(list(range(0x7B,0x88))+[0x94]):
        x=10+k*52;put(im,x,10,f[c*16:c*16+8],4,False);d.text((x,60),'%02X'%c,fill='red')
    for k,g in enumerate([0xAF+i for i in range(7)]+[0xB7+i for i in range(12)]):
        x=10+(k%12)*60;y=90+(k//12)*80;b,a,T=wide(0xC0,g)
        for q,t in enumerate(T): put(im,x+24*(q&1),y+24*(q>>1),t)
        d.text((x,y+50),'C0%02X %X:%X'%(g,b,a),fill='red');print('C0%02X'%g,'%02X:%04X'%(b,a))
    os.makedirs('gfx',exist_ok=True);im.save('gfx/menu_glyphs.png')
