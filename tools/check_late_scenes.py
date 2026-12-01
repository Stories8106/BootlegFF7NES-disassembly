"""Story scenes from edited saves with real input: scene 'mother' (map 61) or 'canyon' (map 3B, script CD)."""
import sys;sys.path.append('tools')
import late_game as L
if sys.argv[1]=='mother':
    r=L.Run(L.make(0x11,0x10,0xA0,1,facing=8,setf=range(1,0x2D),party=(0,)));r.go(40,['up']);r.go(200);print(r.st())      # through the real door
    r.go(90,['up'])
    wx=lambda:(r.R[0x304]+(r.R[0x18]|r.R[0x19]<<8),r.R[0x306]+(r.R[0x1A]|r.R[0x1B]<<8));bad=0;import random;q=random.Random(3)
    tgt=[(0xB0,0x60),(0xD0,0x60),(0xC0,0x50),(0xC0,0x70)]
    import collections
    for step in range(700):                                   # greedy walk with random detours to a tile next to her
        x,y=wx()
        if (x,y) in tgt: break
        dx,dy=0xB0-x,0x60-y;k=('right' if dx>0 else 'left') if abs(dx)>=abs(dy) else ('down' if dy>0 else 'up')
        if q.random()<.45: k=q.choice(['up','left','right']+(['down'] if y<0xA0 else []))
        r.go(8,[k]);r.go(10)
    x,y=wx();print('next to her at',x,y);k='right' if x<0xC0 else 'left' if x>0xC0 else 'down' if y<0x60 else 'up';r.tap(k,20)
    for _ in range(6): r.tap('A',80);print(r.st(),flush=True)
    r.shot('m');p=r.st();r.go(40,['down']);r.go(40,['left']);r.go(40,['up']);print('moves',p!=r.st())
else:
    r=L.Run(L.make(0x3B,0x40,0xA0,2,facing=5,clear=[0xB5]));print(r.st());r.go(40,['down'])
    for i in range(60): r.tap('A',25)
    print(r.st(),'B5',r.flag(0xB5),'script',hex(r.R[0xA7]|r.R[0xA8]<<8));r.shot('c');p=r.st()
    for k in('up','down','left','right'): r.go(40,[k])
    print('moves',p!=r.st())
