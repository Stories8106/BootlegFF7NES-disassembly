"""screen_text.py   read the numbers the game shows on a Nestopia frame (menus, shops: text on the 8x8 tile grid).
A cell is an 8x8 bitmap of its bright pixels (r+g > 300: white and green text; the blue background and grey frames
are dark). Digit shapes were taken from the main menu's Gil line in Nestopia (gil 1234567 and 8901234; --calibrate
redoes that). numbers(img) -> [(row, col, text)] for every run of digit cells; text(img) prints the grid with
digits read and other glyph cells as '#'."""
import sys,os
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_)
DIGITS={}                                                   # filled from DIGITS_HEX below
DIGITS_HEX={'0': '3e63636363633e00', '1': '1838181818183c00', '2': '3e63630618307f00', '3': '3e63031e03633e00', '4': '0e1e3626667f0600', '5': '7f607e6303633e00', '6': '3e63607e63633e00', '7': '7f63060c0c181800', '8': '3e63633e63633e00', '9': '3e63633f03633e00'}
def cells(img,x0=0,y0=0):
    """img: PIL RGB image of one 256x240 frame -> 30 x 32 list of 8-byte bitmaps (None when empty)"""
    p=img.load();G=[]
    for r in range(30):
        row=[]
        for c in range(32):
            b=bytes(sum(1<<(7-x) for x in range(8) if sum(p[x0+8*c+x,y0+8*r+y][:2])>300) for y in range(8))
            row.append(b if any(b) else None)
        G.append(row)
    return G
def cell(n,r,c):
    """one 8x8 cell of Nestopia n's current frame, straight from its frame buffer: the same bitmap cells() gives for the PNG
    (red + green > 300 after the shot() conversion), or None when empty. ~1000x cheaper than frame() + cells()"""
    d,w,h,p=n.img;f=n.fmt;out=[]
    for y in range(8):
        o=(8*r+y)*p;v=0
        for x in range(8):
            X=8*c+x
            if f==1: q=d[o+4*X]|d[o+4*X+1]<<8|d[o+4*X+2]<<16;rg=(q>>16&255)+(q>>8&255)
            else:
                q=d[o+2*X]|d[o+2*X+1]<<8
                rg=((q>>11)<<3)+((q>>5&63)<<2) if f==2 else ((q>>10&31)<<3)+((q>>5&31)<<3)
            if rg>300: v|=1<<(7-x)
        out.append(v)
    b=bytes(out);return b if any(b) else None
def load():
    for d,h in DIGITS_HEX.items(): DIGITS[bytes.fromhex(h)]=d
load()
def numbers(img,x0=0,y0=0):
    G=cells(img,x0,y0);out=[]
    for r,row in enumerate(G):
        c=0
        while c<32:
            if row[c] in DIGITS:
                s=c;t=''
                while c<32 and row[c] in DIGITS: t+=DIGITS[row[c]];c+=1
                out.append((r,s,t))
            else: c+=1
    return out
def text(img,x0=0,y0=0):
    return '\n'.join('%2d '%r+''.join(DIGITS.get(b,'#') if b else '.' for b in row) for r,row in enumerate(cells(img,x0,y0)))
def frame(n):
    """Nestopia object -> PIL image of its current frame"""
    from PIL import Image
    n.shot('out/_screen_text.png');return Image.open('out/_screen_text.png').convert('RGB')
def calibrate():
    import late_game as L, save_format as S
    found={}
    for gil,s in ((1234567,'1234567'),(8901234,'8901234')):
        sav=L.make(0x79,72,112,0,0,0,facing=4,gil=gil);r=L.Run(sav);r.tap('start',60)
        G=cells(frame(r.n));row=G[26]
        for k,ch in enumerate(s):
            b=row[8+k];assert b,(gil,k)
            if ch in found: assert found[ch]==b,('digit shapes differ',ch)
            found[ch]=b
    assert len(found)==10;return {d:found[d].hex() for d in sorted(found)}
if __name__=='__main__':
    if '--calibrate' in sys.argv:
        d=calibrate();src=open(__file__).read();i=src.index('DIGITS_HEX={');j=src.index('\n',i)
        open(__file__,'w').write(src[:i]+'DIGITS_HEX='+repr(d)+src[j:]);print('stored',d)
    else:
        from PIL import Image
        im=Image.open(sys.argv[1]).convert('RGB');x0,y0=(int(v) for v in sys.argv[2:4]) if len(sys.argv)>3 else (0,0)
        print(text(im,x0,y0));print(numbers(im,x0,y0))
