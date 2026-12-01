"""check_area_battles.py   random battles in world areas 17, 37, 67 (on foot and by boat, 6022 = 0/2/4): prints area at battle and enemy levels. FF7_ROM picks the ROM."""
import sys,random;sys.path.append('tools')
import late_game as L, check_areas as A, decode_battle as T
from multiprocessing import Pool
def job(a):
    scr,mode,x,y=a
    # camera so that the player cell sits at sprite (80,70)
    px,py=(x*16-0x80)%4096,(y*16-0x70)%3840
    sav=L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240)
    r=L.Run(sav);r.W[0x22]=mode;r.go(5);p=r.st()
    for i in range(400):
        k=('right','down','left','up')[(i//3)%4] if i%2==0 else ('left','up','right','down')[(i//3)%4]
        r.go(16,[k])
        if r.R[0x4F]==4:
            r.go(200);return a,hex(r.R[0x17]),[r.w(0x6F56+j) for j in range(r.w(0x6F4F))],i,p
    return a,'none',r.st(),p
if __name__=='__main__':
    R={m:A.regions(m) for m in (0,2,4)};J=[]
    rnd=random.Random(1)
    for scr,mode in((0x17,2),(0x17,4),(0x37,0),(0x37,2),(0x67,0),(0x67,2)):
        c=[q for q in R[mode] if A.area(*q)==scr];
        if scr==0x67 and mode==0: c=[q for q in c if R[0][q]==12]
        # prefer cells deep inside
        c=[q for q in c if sum((q[0]+d,q[1]+e) in R[mode] for d in range(-2,3) for e in range(-2,3))>=(24 if mode else 8)] or c
        for q in rnd.sample(c,min(4,len(c))): J.append((scr,mode)+q)
    with Pool(8,maxtasksperchild=1) as p:
        for x in p.imap(job,J,1): print(x,flush=True)
    for s in(0x17,0x37,0x67): print('%02X range'%s,T.level_range(0,s))
