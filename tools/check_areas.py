"""check_areas.py   world map 00: for each encounter area ($17 = top-left screen), cells the player can stand on per travel mode, and which land regions (connected on foot) they belong to"""
import sys
import decode_maps as M
from rom import bank
b0=bank(0);W=M.Map(0);P=lambda v,m:b0[0x7EF+5*v+m]!=0
K=[[W.kind(x,y) for x in range(256)] for y in range(240)]
def area(x,y,cx=0x80,cy=0x70): return ((((y*16-cy)%3840)//240)<<4)|(((x*16-cx)%4096)//256)
def regions(mode):
    R={};n=0
    for y in range(240):
        for x in range(256):
            if P(K[y][x],mode) and (x,y) not in R:
                n+=1;st=[(x,y)];R[x,y]=n
                while st:
                    a,b=st.pop()
                    for c,d in((1,0),(-1,0),(0,1),(0,-1)):
                        q=((a+c)%256,(b+d)%240)
                        if q not in R and P(K[q[1]][q[0]],mode): R[q]=n;st.append(q)
    return R
if __name__=='__main__':
    from collections import Counter
    import check_doors as C
    for mode in range(5):
        R=regions(mode);sz=Counter(R.values());by={}
        for (x,y),r in R.items(): by.setdefault(area(x,y),Counter())[r]+=1
        print('mode',mode,'regions',len(sz),'largest',sz.most_common(8))
        for a in(0x17,0x37,0x67): print('   area %02X'%a,dict(by.get(a,{})),[(r,sz[r]) for r in by.get(a,{})])
        if mode==0:
            doors={}
            for k,s,x,y,i,r in C.TH[0]:
                if k=='D' and C.inmap(0,x,y): doors.setdefault(R.get((x>>4,y>>4)),[]).append('%02X'%r[1])
            print('   doors per region',doors)
