"""decode_menu_text.py [--group N] [--out F]   bank 06: 8000[group] -> table[id] -> string ended by 0D (04:8B09)."""
import sys,argparse
from rom import *
d=bank(6); w=lambda a:d[a-0x8000]|d[a-0x7FFF]<<8
def groups():
    g=[];a=0x8000
    while w(a)!=0xFFFF: g.append(w(a));a+=2
    return g
def table(n):
    G=groups();t=G[n];a=t;lim=0x10000;out=[]
    while a+1<lim and len(out)<256:
        p=w(a)
        if p<0x8000 or (p>t and p<a): break
        out.append(p);a+=2
        if p>t: lim=min(lim,p)
    return out
def text(p):
    s='';a=p
    while a<0x10000 and d[a-0x8000]!=0x0D:
        c=d[a-0x8000];a+=1
        if c>=0xB0: s+='{%02X%02X}'%(c,d[a-0x8000]);a+=1
        else: s+=chr(c) if 0x20<=c<0x7F else '{%02X}'%c
        if len(s)>400:break
    return s,a+1
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--group',type=int);p.add_argument('--out');o=p.parse_args()
    f=open(o.out,'w') if o.out else None
    if f:f.write('group\tid\taddr\ttext\n')
    for g in range(len(groups())) if o.group is None else [o.group]:
        t=table(g);T=[text(q)[0] for q in t]
        print('group %2d table %04X n=%3d long=%d wide=%d'%(g,groups()[g],len(t),sum(len(x)>40 for x in T),sum('{' in x for x in T)),'| '.join(x.strip() for x in (T if o.group is not None else T[:9])))
        if f:
            for i,(q,x) in enumerate(zip(t,T)):f.write('%d\t%d\t%04X\t%s\n'%(g,i,q,x))
