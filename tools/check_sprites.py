"""check_sprites.py   exact pixel comparison in tools/emu (same palette): enemies in random world battles vs extract_sprites.enemy();
field actors (a save whose 0300 page is a map's own actor list, laid out on screen) vs extract_sprites.frame()"""
import sys,random,os
sys.path.append('tools')
from multiprocessing import Pool
import importlib.util as u
import extract_sprites as E, decode_maps as M, late_game as L, save_format as S
from PIL import Image
from rom import bank
b4=bank(4);w=lambda a:b4[a-0x8000]|b4[a-0x7FFF]<<8
def boot(sav):
    sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m);n=m.NES()
    for f in range(760):
        if f==30:
            for i,x in enumerate(sav): n.wram[i]=x
        n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0
        n.frame()
    n.keys=0;return n
def shot(n,f): n.shot('out/'+f);return Image.open('out/'+f).convert('RGB').load()
def diff(P,im,x0,y0,mask=None):
    q=im.load();t=b=0
    for y in range(im.height):
        for x in range(im.width):
            if mask is None or q[x,y]!=mask: t+=1;b+=P[x0+x,y0+y]!=q[x,y]
    return b,t
def battle(a):
    x,y=a;px,py=(x*16-0x80)%4096,(y*16-0x70)%3840;n=boot(L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240))
    for i in range(2600):
        n.keys=(0x80,0x20,0x40,0x10)[(i//48)%4];n.frame()
        if n.ram[0x4F]==4: break
    else: return []
    n.keys=0
    for _ in range(420): n.frame()
    P=shot(n,'bt_%d_%d.png'%a);W=lambda a:n.wram[a-0x6000];t=w(0x903A+2*W(0x6F46));out=[]
    for k in range(W(0x6F4F)):
        e=W(0x6F50+k);im,_=E.enemy(e);out.append((e,)+diff(P,im,b4[t-0x8000+2*k],b4[t-0x7FFF+2*k]))
    return out
def field(m):
    Q=M.Map(m);d=Q.b;A=Q.npcs();sav=L.make(m,0x80,0x80,0);info=None
    for s in range(3):
        body,inf=S.read(sav,s);body=bytearray(body)
        for i,a in enumerate(A):
            q=bytearray(a);q[0]=0x40|(0x0F if i else 0);q[1]=(i*5)%12;q[3]=0;q[4],q[5],q[6],q[7]=16+(i%8)*28,0,24+(i//8)*28,0;body[0x500+10*i:0x50A+10*i]=q
        body[0x500+10*len(A):0x600]=b'\xFF'*(0x100-10*len(A));S.write(sav,s,body,inf)
    n=boot(sav);P=shot(n,'fs_%02X.png'%m);C=d[Q.chr1-0x8000:Q.chr1-0x7000].ljust(4096,b'\0');pl=d[Q.objpal-0x8000:Q.objpal-0x7FF0];b=t=0;bad=[];k=0
    for i in range(len(A)):
        a=n.ram[0x300+10*i:0x30A+10*i]
        p=a[8]|a[9]<<8
        if a[0]==0xFF: break
        if p<0x8000 or not a[0]&0x40 or a[5] or a[7] or a[6]>220 or a[4]>240 or a[3]: continue
        x=diff(P,E.frame(C,d[p-0x8000+8*a[1]:p-0x7FF8+8*a[1]],pl),a[4],a[6]-2,E.BG);b+=x[0];t+=x[1];k+=1
        if x[0]: bad.append((i,a[4],a[6],a[1],x))
    return m,n.ram[0x89],k,b,t,bad
if __name__=='__main__':
    import check_areas as A
    with Pool(os.cpu_count(),maxtasksperchild=1) as p:
        for x in p.imap(field,[0x09,0x14,0x30,0x40,0x5C,0x82],1): print('map %02X (shown %02X): %d actors, %d of %d pixels differ'%x[:5],x[5],flush=True)
        rnd=random.Random(5);R=A.regions(0);c=[q for q in R if sum((q[0]+d,q[1]+e) in R for d in range(-2,3) for e in range(-2,3))>=22];res={}
        for x in p.imap(battle,rnd.sample(c,32),1):
            for e,v,n in x: res.setdefault(e,[]).append(v)
        print('enemies seen',len(res),{e:res[e] for e in sorted(res)})
