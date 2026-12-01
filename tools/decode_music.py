"""decode_music.py [N|all] [--sfx] [--stats]   list the song data (or, with --sfx, the sound effects) of the bank 03 driver
Song n: header at 03:[B8A1+2n]: FF (music), then per track: channel 0-3, 16-bit offset from the header; FF ends.
Effect n (0-44, played by 03:9CFE): header at 03:[B142+2n]: priority (40-4F; an effect only takes a track whose
current priority is not higher), then (track 4-7, offset) pairs, FF. Tracks 4-7 replace channels 0-3 while they play.
Effect track bytes: 00-3F wait that many frames (ends the frame); 40-BF set pitch to the byte (P..), keep reading;
commands as below, except E0-E3 write the channel's APU register 1/2/3/0 directly (1 arg).
Track bytes (driver 03:A2FB):  00-3F length L (ticks) for the next notes;  40-7F note, plays L ticks;
80-BF note + flags byte (40 gate = min(L, C8 value), 80 tie/no release, 20 sets bit 2 of the channel state);
C0-E5 commands (table 03:A3ED, NAMES below; args in bytes); offsets in jumps are from the song header.
Note number = byte + transpose - 40 (03:FF16 splits it into 6E54 = low 6 bits, 6FE0 = 40 if >= 80); period table
03:AD5D (low) / 03:FF34 (high), note 0 = A1 on the pulses (55 Hz), A0 on the triangle; on the noise channel it picks
an entry of the drum table chosen by INSTR (03:ADDF). Names below include the transpose in reading order."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank
B3=bank(3);B=lambda a:B3[a-0x8000];W=lambda a:B(a)|B(a+1)<<8
SONGS=0xB8A1;NSONG=31;SFX=0xB142;NSFX=45
#        op: (name, arg bytes for channels 0-2, for channel 3)
OPS={0xC0:('PITCH',1,1),0xC1:('PITCH+',1,1),0xC2:('FINE',1,1),0xC3:('FINE+',1,1),0xC4:('VOL',1,1),0xC5:('VOL+',1,1),
0xC6:('VOLOFS',1,1),0xC7:('GATE',1,1),0xC8:('GATEMAX',1,1),0xC9:('REST',0,0),0xCA:('KEY_ON',0,0),0xCB:('RELEASE',0,0),
0xCC:('TEMPO',1,1),0xCD:('INSTR',2,2),0xCE:('LOOP_A',3,3),0xCF:('LOOP_B',3,3),0xD0:('END_SONG',0,0),0xD1:('CALL',4,4),
0xD2:('TRANSPOSE+',1,1),0xD3:('END_TRACK',0,0),0xD4:('SWEEP',1,1),0xD5:('PAUSE_ALL',0,0),0xD6:('HOLD_ON',0,0),
0xD7:('HOLD_OFF',0,0),0xD8:('TRANSPOSE',1,1),0xD9:('PLAY_SFX',1,1),0xDA:('REPEAT',1,1),0xDB:('VIBRATO',4,5),
0xDC:('VIB_ON',0,0),0xDD:('VIB_OFF',0,0),0xDE:('RELTIME',1,1),0xDF:('LOOP_BREAK',3,3),0xE0:('SFX_REG1',0,0),
0xE1:('SFX_REG2',0,0),0xE2:('SFX_REG3',0,0),0xE3:('SFX_REG0',0,0),0xE4:('E4',0,0),0xE5:('E5',0,0)}
NN=['A','A#','B','C','C#','D','D#','E','F','F#','G','G#']
def nname(n): return '%s%d'%(NN[n%12],(n+9)//12+1)
def header(s,sfx=False):
    h=W((SFX if sfx else SONGS)+2*s);y=1
    if B(h+y)&0x80: y=3
    T=[]
    while B(h+y)<0x80: T.append((B(h+y),h+(W(h+y+1)))) ;y+=3
    return h,T
def track(h,ch,start,limit=4000):
    """-> list of (addr, text, kind) in reading order; follows nothing, stops at END_SONG/END_TRACK or a backward
    infinite loop; records jump targets"""
    out=[];a=start;seen=set();tr=0
    while len(out)<limit:
        if a in seen: break
        seen.add(a);b=B(a)
        if ch>=4 and b<0x40: out.append((a,'W%d'%b,'len'));a+=1;continue
        if ch>=4 and b<0xC0: out.append((a,'P%02X'%b,'note'));a+=1;continue
        if b<0x40: out.append((a,'L%d'%b,'len'));a+=1;continue
        if b<0xC0:
            n=(b+tr&255)-0x40
            t='drum%d'%n if ch==3 else nname(n-12 if ch==2 else n) if 0<=n<0x5E else 'note%02X?'%(b+tr&255)
            out.append((a,t+(' [%02X]'%B(a+1) if b&0x80 else ''),'note'));a+=2 if b&0x80 else 1;continue
        if b not in OPS: out.append((a,'?? %02X'%b,'bad'));break
        name,n0,n3=OPS[b];k=n3 if ch>=3 else n0
        if ch>=4 and 0xE0<=b<=0xE3: k=1
        arg=[B(a+1+i) for i in range(k)]
        if b in(0xCE,0xCF): t='%s x%d -> %04X'%(name,arg[0],h+(arg[1]|arg[2]<<8))
        elif b==0xDF: t='%s %d -> %04X'%(name,arg[0],h+(arg[1]|arg[2]<<8))
        elif b==0xD1: t='%s %04X..%04X'%(name,h+(arg[0]|arg[1]<<8),h+(arg[2]|arg[3]<<8))
        else: t=name+(' '+' '.join('%02X'%x for x in arg) if arg else '')
        if b==0xD8: tr=arg[0]
        if b==0xD2: tr=tr+arg[0]&255
        out.append((a,t,'op'));a+=1+k
        if b in(0xD0,0xD3): break
    return out
def targets(h,L):
    T=[]
    for a,t,k in L:
        if k=='op' and '->' in t: T.append(int(t.split('-> ')[1],16))
        if k=='op' and t.startswith('CALL'): T.append(int(t.split()[1].split('..')[0],16))
    return T
def reach(h,ch,start):
    """-> list of segments (start, items): the track plus every loop/call target not already decoded"""
    segs=[];done=set();todo=[start]
    while todo:
        a=todo.pop(0)
        if a in done: continue
        L=track(h,ch,a);segs.append((a,L));done|={x for x,_,_ in L}
        todo+=[t for t in targets(h,L) if t not in done]
    return segs
if __name__=='__main__':
    sfx='--sfx' in sys.argv;A=[a for a in sys.argv[1:] if not a.startswith('--')];arg=A[0] if A else 'all'
    S=range(NSFX if sfx else NSONG) if arg=='all' else [int(arg,0)]
    import collections;C=collections.Counter();notes=collections.Counter()
    for s in S:
        h,T=header(s,sfx);print('== %s %d  header 03:%04X%s'%('effect' if sfx else 'song',s,h,'  priority %02X'%B(h) if sfx else ''))
        for ch,st in T:
            for i,(a0,L) in enumerate(reach(h,ch,st)):
                for a,t,k in L:
                    if k=='op': C[t.split()[0]]+=1
                    if k=='note': notes[ch]+=1
                if '--stats' in sys.argv: continue
                print('  ch%d %04X:'%(ch,a0) if i==0 else '      %04X:'%a0,' '.join(t if k!='op' else '{'+t+'}' for a,t,k in L))
    if '--stats' in sys.argv or arg=='all': print('ops used:',dict(C.most_common()))
