"""Random battle against level 200+ enemies with level 20 weapons (15, 31, 47 wrap in the original), played with A; logs every HP change."""
import sys;sys.path.append('tools')
import late_game as L
w=(15,31,47,59,73,86,100);P=[];E=[]
N=0
for start in [(x,y) for x in (0x30,0x50,0x70,0x90,0xB0,0xD0) for y in (0x40,0x60,0x90,0xC0)]:
    if N>=3: break
    r=L.Run(L.make(0,*start,0x37,weapons=w,level=99))
    p=r.st()
    for k in('right','left','down','up'): r.go(40,[k])
    if r.st()==p and r.R[0x4F]!=4: continue
    for i in range(160):
        r.go(30,[('left','up','right','down')[i%4]])
        if r.R[0x4F]==4: break
    else: continue
    N+=1;r.go(200);ne=r.w(0x6F4F);lv=[r.w(0x6F56+j) for j in range(ne)]
    hp=lambda:[r.w(0x604A+c)|r.w(0x6051+c)<<8 for c in(0,2,3)];eh=lambda:[r.w(0x6F5C+j)|r.w(0x6F62+j)<<8 for j in range(ne)]
    a,b=hp(),eh();print('enemies',[r.w(0x6F50+j) for j in range(ne)],'levels',lv,'hp',b)
    for i in range(260):
        r.tap('A',10);c,d=hp(),eh()
        for j in range(3):
            if c[j]<a[j]: E.append(a[j]-c[j])
        for j in range(ne):
            if d[j]<b[j]: P.append(b[j]-d[j])
        a,b=c,d
        if r.R[0x4F]!=4: break
    print(' ended' if r.R[0x4F]!=4 else ' still fighting','party',a,'enemy hp',b,flush=True)
print('party hits',P);print('enemy hits',E)
