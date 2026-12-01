"""World-map areas whose level range was broken: start there, walk with real input until random battles, print enemy levels."""
import sys,random;sys.path.append('tools')
import late_game as L, decode_battle as T
for scr in (0x17,0x27,0x37,0x67):
    got=[];rnd=random.Random(scr);used=0;free=0
    for x in (0x30,0x50,0x70,0x90,0xB0,0xD0):
        for y in (0x40,0x60,0x90,0xC0):
            if len(got)>=4: break
            r=L.Run(L.make(0,x,y,scr));p=r.st();used+=1
            for k in('right','left','down','up'): r.go(40,[k])
            if r.st()==p and r.R[0x4F]!=4: continue
            free+=1
            for i in range(60):
                k=('right','down','left','up')[i%4]
                r.go(30,[k])
                d=r.R[0x17]-scr                       # steer back onto the area
                for _ in range(6):
                    d=r.R[0x17]-scr
                    if not d or r.R[0x4F]==4: break
                    r.go(24,['right' if (d&15)>7 else 'left'] if d&15 else ['down' if d<0 else 'up'])
                if r.R[0x4F]==4:
                    r.go(200);got.append((hex(r.R[0x17]),[r.w(0x6F50+j) for j in range(r.w(0x6F4F))],[r.w(0x6F56+j) for j in range(r.w(0x6F4F))]));break
    print('area %02X range %s'%(scr,T.level_range(0,scr)),'starts',used,'walkable',free,got,flush=True)
