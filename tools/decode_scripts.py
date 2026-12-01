"""decode_scripts.py BANK(0|2) [--script ID] [--out F] [--refs]   field scripts (opcode table 00:8919 / 02:8C69)
Script id 00-FF -> tables at T[0],T[1]; 'event' ids -> T[2]. Conditional ops end the script early at runtime;
this listing continues linearly past them."""
import sys,argparse
from rom import *
TABS={0:(0xCC51,0xCD51,0xCE51),2:(0xD701,0xD801,0xD8FF)}
LEN={0x01:7,0x02:2,0x03:2,0x05:2,0x06:2,0x07:2,0x08:4,0x09:7,0x0B:2,0x0C:3,0x0D:1,0x0E:2,0x0F:2,0x10:2,0x11:1,0x12:1,0x13:4,0x14:4,0x15:2,0x16:4,0x17:1,0x18:7,0x19:2,0x1A:4,0x1B:2,0x1C:3,0x1D:1,0x1E:4,0x1F:2,0x20:2,0x21:4,0x22:3,0x23:5,0x24:6,0x25:3,0x26:5,0x27:3,0x28:6,0x29:4,0x2A:3,0x2C:2,0x2D:1,0x2E:1,0x2F:2,0x30:1,0x31:2,0x32:2,0x33:3,0x37:2,0x38:2,0x39:2,0x3C:2,0x3D:2,0x3E:1,0x3F:4,0xFE:2}
NAME={0x02:'REQUIRE_SET',0x03:'REQUIRE_CLEAR',0x05:'TAKE_DOOR',0x04:'MSG_LIST',0x06:'SET_FLAG',0x0D:'REQUIRE_A_BUTTON',0x10:'REQUIRE_FACING',0x21:'GIVE_GIL',0x24:'TAKE_GIL',0x07:'CLEAR_FLAG',0x11:'FADE_OUT',0x12:'FADE_IN',0x13:'BATTLE',0x1A:'YESNO_CONTINUE',0x23:'YESNO_GOTO',0x28:'MSG_ONCE',0x29:'MSG_RANGE',0x3B:'RESET',0x1C:'PARTY_ADD',0x1F:'PARTY_REMOVE',0xFE:'CALL'}
def rd(d,a): return d[a-0x8000]|d[a-0x7FFF]<<8
def entries(b):
    d=bank(b);t=TABS[b];out=[]
    for k,a in enumerate(t):
        n=(t[k+1]-a)//2 if k<2 else 256; lim=0x10000
        for i in range(n):
            p=rd(d,a+2*i)
            if k==2 and (a+2*i>=lim or (b==0 and i>=0x68)): break
            if k==2 and b==0 and 0x18<=i<0x64: continue   # 00: ids 18-63 are +1 placeholders into code at D0AC; 64-67 are
                                                           # the hacker's added events (FF30 FD, C1DD Lugia, FF8B, FBE1), run
                                                           # as E4-E7: RunEvent's ASL drops bit 7
            if k==2 and p>a: lim=min(lim,p)
            if p>=0x8000: out.append((k,i,p))
    return out
def step(d,a):
    """-> (op,args,length,ends)"""
    o=a-0x8000;op=d[o]
    if op==0xFF: return op,b'',1,True
    if op in(0x04,0x0A,0x34,0x3A):
        e=o+1+(op in(0x04,0x34,0x3A))
        while e<0x7FFF and d[e]!=0xFF: e+=1
        n=e-o+1+(op==0x3A)
    elif op==0x2B: n=d[o+1]+2
    elif op in(0x00,0x35,0x36,0x3B): return op,b'',1,True
    elif op in LEN: n=LEN[op]          # runtime drops bit 7 (ASL); >=40 here means code, so report it as bad
    else: return op,b'',1,None
    return op,d[o+1:o+n],n,False
def run(b,p):
    d=bank(b);a=p;out=[]
    while a<0xFFFF and len(out)<400:
        op,g,n,e=step(d,a); out.append((a,op,g))
        if e is None or e: return out,e is None
        a+=n
    return out,True
def msgs(op,g):
    if op==0x04: return [(g[0],x) for x in g[1:-1]]
    if op in(0x1A,0x23): return [(g[0],g[1])]
    if op==0x28: return [(g[1],g[3]+i) for i in range(g[2])]+[(g[1],g[4])]
    if op==0x29: return [(g[0],g[1]+i) for i in range(g[2])]
    return []
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('bank',type=int);p.add_argument('--script');p.add_argument('--out');p.add_argument('--refs',action='store_true');o=p.parse_args()
    import decode_dialogue as D
    T={};f=open(o.out,'w') if o.out else None;bad=0;tot=0;ref=set();oor=set()
    E=entries(o.bank)
    for k,i,q in E:
        ins,b=run(o.bank,q);tot+=1;bad+=b;nm='%s%02X'%('E' if k==2 else '',i+(0x80 if k==1 else 0))
        L=['script %s @%02X:%04X%s'%(nm,o.bank,q,'  *BAD*' if b else '')]
        for a,op,g in ins:
            s='  %04X %02X %-14s %s'%(a,op,NAME.get(op,'END' if op==255 else ''),g.hex(' '))
            for st,m in msgs(op,g):
                if st>15: oor.add((nm,st,m));continue
                if st not in T:T[st]=D.table(st)
                bk,_,ps=T[st]
                if m<len(ps) and ps[m]: ref.add((st,m));s+='\n        [%d:%d] '%(st,m)+' || '.join(' / '.join(x for x in pg if x) for pg in D.layout(bk,ps[m])['pages'])
                else: oor.add((nm,st,m))
            L.append(s)
        if f:f.write('\n'.join(L)+'\n\n')
        if o.script==nm:print('\n'.join(L))
    print('bank %02X scripts %d bad %d, distinct messages referenced %d, out-of-range refs %d %s'%(o.bank,tot,bad,len(ref),len(oor),sorted(oor)[:8]))
