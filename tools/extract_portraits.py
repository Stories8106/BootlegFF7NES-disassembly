"""Portraits: bank 35 ptr table; 4 palette bytes (one per row) + 16 2bpp tiles row-major (03:9705/979D). -> gfx/portraits.png, out/portraits.tsv
OBJ palettes are whatever the field has loaded; pass a capture from check_all (out/objpal.bin) if present."""
import sys,os,re,collections
from PIL import Image
from rom import *
import decode_dialogue as D
d=bank(0x35)
def portrait(i):
    p=d[i*2]|d[i*2+1]<<8; o=p-0x8000; return d[o:o+4],d[o+4:o+260]
def ids(): return [i for i in list(range(1,37))+list(range(61,71))]
if __name__=='__main__':
    sys.path.append('tools/emu')
    pal=open('out/objpal.bin','rb').read()
    import importlib.util as u
    sp=u.spec_from_file_location('nesemu',os.path.join(ROOT,'tools/emu/__main__.py'));m=u.module_from_spec(sp);sp.loader.exec_module(m)
    S=3;L=ids();W=10
    im=Image.new('RGB',(W*34,(len(L)+W-1)//W*34),(90,90,90));px=im.load()
    for k,i in enumerate(L):
        at,t=portrait(i)
        for n in range(16):
            for y in range(8):
                for x in range(8):
                    c=t[n*16+y]>>(7-x)&1|(t[n*16+y+8]>>(7-x)&1)<<1
                    v=m.PAL[pal[(at[n//4]&3)*4+c]] if c else 0xFFFFFF
                    px[k%W*34+n%4*8+x+1,k//W*34+n//4*8+y+1]=(v>>16,v>>8&255,v&255)
    im.resize((im.width*S,im.height*S),0).save('gfx/portraits.png')
    V=collections.defaultdict(collections.Counter)
    for s in range(16):
        b,t,ps=D.table(s)
        for q in ps:
            if not q: continue
            r=D.layout(b,q)
            if r['portrait'] is None: continue
            x=r['pages'][0][0] if r['pages'] else ''
            g=re.match(r"([A-Z][A-Za-z`]+):",x)
            V[r['portrait']][g.group(1) if g else None]+=1
    with open('out/portraits.tsv','w') as f:
        for i in L:
            n=[(k,c) for k,c in V[i].most_common() if k][:3];f.write('%d\t%d\t%s\n'%(i,sum(V[i].values()),n));print(i,sum(V[i].values()),n)
