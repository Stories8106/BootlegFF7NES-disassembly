"""decode_dialogue.py [--set N [--id N]] [--audit] [--out FILE.tsv] [--find TEXT]
Mirrors 03:9147 (string engine), 03:9262 (lookup), 03:D8B0 (newline), 03:D910 (wrap)."""
import sys,argparse
from rom import *
SETS=[tuple(bank(3)[0x1242+i*2:0x1244+i*2]) for i in range(16)]   # 03:9242 indexed by $56
def w(d,a): return d[a-0x8000]|d[a-0x7FFF]<<8
def table(n):
    b,g=SETS[n]; d=bank(b); t=w(d,0x8000+g*2)
    ptrs=[];lim=0x10000;a=t
    while a+1<min(lim,0x10000):
        p=w(d,a)
        a+=2; ptrs.append(p if p>=0x8000 else None)   # null / '00' ASCII padding = unused id
        if len(ptrs)==256: break                     # id is one byte
        if p<0x8000: continue
        if p>t: lim=min(lim,p)
    return b,t,ptrs
def layout(b,p):
    """-> dict(portrait, draws=[(cursor,ch)], pages, raw, warn). cursor = row*20+col at draw time"""
    d=bank(b); a=p; por=None; warn=[]
    if d[a-0x8000]==0x40: por=d[a-0x7FFF]-0x30; a+=2
    cur=0; pages=[]; pg=[[' ']*20 for _ in range(4)]; draws=[]; dirty=False
    while True:
        if a>0xFFFF: warn.append('ran off bank');break
        c=d[a-0x8000]; a+=1
        if c<=0x0D: break
        wide=c>=0xB0; c2=None
        if wide: c2=d[(a-0x8000)&0x7FFF]; a+=1; warn.append('2-byte %02X%02X'%(c,c2))
        if c==0x5C: cur=((-(-cur//20))*20-2)&255
        if cur>=0x100-2: warn.append('newline at page start')
        if cur%20==19: cur+=1
        draws.append((cur,c))
        r,col=divmod(cur,20)
        if r<4: pg[r][col]='' if c==0x5C else ('{%02X%02X}'%(c,c2) if wide else chr(c) if c<0x7F else '{%02X}'%c)
        elif c!=0x5C: warn.append('draw at row %d'%r)
        cur=(cur+(2 if wide else 1))&255; dirty=True
        if cur>=0x4F: pages.append(pg);pg=[[' ']*20 for _ in range(4)];cur=0;dirty=False
    if cur: pages.append(pg)
    return dict(portrait=por,draws=draws,pages=[[''.join(l).rstrip() for l in q] for q in pages],end=a,warn=warn)
def choice(b,p):
    """03:9B08 two-option box: exactly 16 cells per option, no terminator. cursor 02.. and 16.."""
    d=bank(b)[p-0x8000:]; i=0; out=[]
    for start,stop in((2,0x12),(0x16,0x26)):
        cur=start
        while cur<stop:
            c=d[i]; i+=1; out.append((cur,c))
            if c>=0xB0: i+=1; cur+=1
            cur+=1
    return out
def banner(b,p):
    """03:9C8A one-line location banner: up to 11 cells, ends at <=0D"""
    d=bank(b)[p-0x8000:]; i=cur=0; out=[]
    while cur<0x0B and d[i]>0x0D:
        c=d[i]; i+=1; out.append((cur,c))
        if c>=0xB0: i+=1; cur+=1
        cur+=1
    return out
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--set',type=int);p.add_argument('--id',type=int);p.add_argument('--audit',action='store_true');p.add_argument('--out');p.add_argument('--find');o=p.parse_args()
    f=open(o.out,'w') if o.out else None
    if f:f.write('set\tid\tbank\taddr\tportrait\ttext\twarnings\n')
    tot=0;W={};pors={}
    for s in range(16) if o.set is None else [o.set]:
        b,t,ps=table(s); bad=0
        for i,q in enumerate(ps):
            if q is None: continue
            r=layout(b,q);tot+=1;bad+=bool(r['warn'])
            pors[r['portrait']]=pors.get(r['portrait'],0)+1
            for x in r['warn']: W.setdefault(x.split()[0]+' '+' '.join(x.split()[1:2]) if not x.startswith('2-') else '2-byte glyph',[]).append((s,i))
            txt=' || '.join(' / '.join(l for l in pg if l) for pg in r['pages'])
            if f:f.write('%d\t%d\t%02X\t%04X\t%s\t%s\t%s\n'%(s,i,b,q,'' if r['portrait'] is None else r['portrait'],txt,'; '.join(r['warn'])))
            if o.id==i or (o.find and o.find in txt):print('set %d id %d %02X:%04X portrait %s: %s %s'%(s,i,b,q,r['portrait'],txt,r['warn'] or ''))
        if o.audit:print('set %2d bank %02X table %04X strings %3d of %3d ids  with warnings %d'%(s,b,t,sum(q is not None for q in ps),len(ps),bad))
    if o.audit:
        print('total',tot);print('portraits',dict(sorted(pors.items(),key=lambda x:(x[0] is None,x[0] or 0))))
        for k,v in W.items():print('WARN',k,len(v),v[:6])
