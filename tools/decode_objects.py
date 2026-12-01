"""decode_objects.py [--out F]  map object records: bank 01, w[8000] -> table[map $89] -> 10-byte records, FF ends (00:D97A)"""
import sys,argparse
from rom import *
import decode_dialogue as D
d=bank(1);w=lambda a:d[a-0x8000]|d[a-0x7FFF]<<8
def maps():
    t=w(0x8000);a=t;lim=0x10000;out=[]
    while a+1<lim and len(out)<256:
        p=w(a)
        out.append(p if p>=0x8000 else None);a+=2
        if p>t: lim=min(lim,p)
    return out
def recs(p):
    o=p-0x8000;out=[]
    while o+10<=0x8000 and d[o]!=0xFF and len(out)<250: out.append(d[o:o+10]);o+=10
    return out
def msgs(r):
    t=r[0]&15
    if t==1: return [(r[2],r[3]),(r[2],r[4])]
    if t==15: return [(r[8],(r[7]+0x50)&255)]
    if t==3:
        s=r[8]
        if r[7]==0: return [(s,r[9])]
        if r[7]==2: return [(s,i) for i in range(r[2],r[3])]
        return [(s,r[3]),(s,r[5]),(s,r[9])]
    return []
def describe(r):
    t=r[0]&15;pos='at %d,%d'%(r[6]|r[7]<<8,r[8]|r[9]<<8)
    if t==0: return 'door -> map %02X, arrive x %02X y %02X dir %d mode %d, %s'%(r[1],r[2]&0xF0,r[3]&0xF0,(r[3]&15)-1,r[2]&15,pos)
    if t==1: return 'shop: '+('items','equipment','weapon level-up','spell level-up')[r[1]]+' '+pos
    if t==2: return 'inn (100 gil) '+pos
    return ''
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--out');o=p.parse_args();f=open(o.out,'w') if o.out else None
    import collections;c=collections.Counter();bad=[];ref=set();M=maps();T=[D.table(s)for s in range(16)]
    for m,q in enumerate(M):
        if q is None: continue
        if f:f.write('map %02X @01:%04X\n'%(m,q))
        for r in recs(q):
            c[r[0]&15]+=1
            if f:f.write(('  '+r.hex(' ')+'  '+describe(r)).rstrip()+'\n')
            for s,i in msgs(r):
                ok=s<16 and i<len(T[s][2]) and T[s][2][i]
                if not ok: bad.append((m,r.hex(' '),s,i));continue
                ref.add((s,i))
                if f:f.write('      [%d:%d] %s\n'%(s,i,' || '.join(' / '.join(x for x in pg if x) for pg in D.layout(T[s][0],T[s][2][i])['pages'])))
    print('maps',len(M),'record types',dict(c),'messages',len(ref),'bad refs',len(bad));print(*bad[:8],sep='\n')
