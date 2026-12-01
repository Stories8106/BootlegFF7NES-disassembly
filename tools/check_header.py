import collections, math
d=open('rom/ff7_demake.nes','rb').read()
h=d[:16]; print('hdr',h.hex(' '))
nes2=(h[7]&0xC)==8
m=(h[6]>>4)|(h[7]&0xF0)|((h[8]&15)<<8 if nes2 else 0)
print('nes2',nes2,'mapper',m,'sub',h[8]>>4 if nes2 else None,'PRG16',h[4],'CHR8',h[5],'flags6 %02x'%h[6],'size',len(d))
p=d[16:]
for B in (0x2000,0x4000,0x8000):
    n=len(p)//B; s=[]
    for i in range(n):
        b=p[(i+1)*B-6:(i+1)*B]; v=[b[j]|b[j+1]<<8 for j in (0,2,4)]
        if all(x>=0x8000 for x in v) and v!=[0xffff]*3: s.append('%02X:'%i+'/'.join('%04X'%x for x in v))
    print('B=%X'%B,n,'banks; vec candidates:',s[-40:])
for i in range(len(p)//0x2000):
    b=p[i*0x2000:(i+1)*0x2000]; c=collections.Counter(b)
    e=-sum(v/8192*math.log2(v/8192) for v in c.values())
    k,v=c.most_common(1)[0]
    print('%02X e%.1f %02X:%d%%'%(i,e,k,v*100//8192),end=' | ' if i%6!=5 else '\n')
