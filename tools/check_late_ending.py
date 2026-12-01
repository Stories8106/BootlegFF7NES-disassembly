"""Walk into the final scene from a late-game save and play it to the end by mashing A (Nestopia)."""
import sys;sys.path.append('tools')
import late_game as L
from PIL import Image
r=L.Run(L.make(0x4B,0x70,0xE0,1,clear=range(0xF4,256)));tag=sys.argv[1] if len(sys.argv)>1 else 'end'
for k in range(12):
    r.go(30,['up'])
    if r.flag(0xF4): break
im=Image.new('RGB',(256*8,240*5));k=0;last=None;n=0
for i in range(6000):
    r.tap('A',15)
    s=(r.R[0x4F],r.R[0x89],r.R[0xA7]|r.R[0xA8]<<8 if r.R[0x4F]==0 else 0)
    if s!=last:
        hp=[r.w(0x6F5C+j)|r.w(0x6F62+j)<<8 for j in range(r.w(0x6F4F)&7)];php=[r.w(0x604A+c)|r.w(0x6051+c)<<8 for c in(0,2,3)]
        print(r.f,'bank %X map %02X script %04X'%s,'enemies',[r.w(0x6F50+j) for j in range(r.w(0x6F4F)&7)],[r.w(0x6F56+j) for j in range(r.w(0x6F4F)&7)],hp,'party hp',php,flush=True);last=s
    if i%60==30 and k<40: r.shot('q');im.paste(Image.open('out/q.png'),(256*(k%8),240*(k//8)));k+=1
    if r.R[0x89]!=0x4B: n+=1
    if n==5: im=Image.new('RGB',(256*8,240*5));k=0
    if n>int(sys.argv[2] if len(sys.argv)>2 else 60): break
print('save copies valid',[L.S.valid(r.W[:0x2000],s) for s in range(3)])
r.shot('q');im.paste(Image.open('out/q.png'),(256*7,960));im.resize((1024,600)).save('out/%s.png'%tag);print(r.st())
