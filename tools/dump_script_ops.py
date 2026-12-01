"""Field script opcode table 00:8919 (bank 0). Per handler: possible advances (LDA #n / JMP $88D9), calls."""
import sys
from rom import *; from instruction_set import *
BANK=int(sys.argv[1],16) if __name__=="__main__" and len(sys.argv)>1 else 0
CFG={0:(0x8919,0x88D9,(0x889C,0x88C7),(0xCC51,0xCD51,0xCE51)),2:(0x8C69,0x8C29,(0x8BEC,0x8C17),(0xD701,0xD801,0xD8FF))}
d=bank(BANK); T,ADV,GOTO,TABS=CFG[BANK]
def rd(a): return d[a-0x8000]|d[a-0x7FFF]<<8
def walk(h):
    adv=set();calls=set();seen=set();st=[(h,None)];ends=set()
    while st:
        a,acc=st.pop()
        if a in seen or not 0x8000<=a<0xFFC0: continue
        seen.add(a)
        if len(seen)>400: break
        L,o,m,v=decode(d,a-0x8000,a)
        if m is None: ends.add('bad'); continue
        if o=='LDA': acc=v if m=='imm' else None
        elif o in('TYA','PLA','TXA','ADC','SBC'): acc=None if o!='TYA' else 'Y'
        if o=='JSR': calls.add(v); acc=None
        if o=='JMP' and m=='abs':
            if v==ADV: adv.add(acc if acc is not None else '?'); continue
            if v in GOTO: ends.add('goto%04X'%v); continue
            st.append((v,acc)); continue
        if o in('RTS','RTI','BRK') or (o=='JMP'): ends.add(o); continue
        if m=='rel': st.append((v,acc))
        st.append((a+L,acc))
    return adv,calls,ends
def ops():
    out=[];a=T;lim=0xFFFF
    while a<lim:
        h=rd(a); out.append(h); lim=min(lim,h) if h>T else lim; a+=2
    return out
if __name__=='__main__':
    for i,h in enumerate(ops()):
        adv,c,e=walk(h)
        print('%02X %04X adv=%s end=%s calls=%s'%(i,h,sorted(map(str,adv)),sorted(e),' '.join('%04X'%x for x in sorted(c))[:70]))
