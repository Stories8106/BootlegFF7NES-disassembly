"""check_music.py   for every song and every sound effect (03:9CFE), run the real driver (tools/sound.py) until it stops reaching new song bytes (checked
every 10 s, at most 400 s) and check that every address it reads as the start of a length/note/command (03:A2FB) is
one decode_music.py lists for that channel (the driver's own channel number 6E38, not X: INSTR on the noise channel
leaves X = table index, 03:A4E6). Reads made with X != channel are listed when the byte is a note or length,
because then the driver uses the wrong channel's variables."""
import sys
sys.path.append('tools')
import sound as S, decode_music as D
class Snd(S.Snd):
    def call(s,addr,a=0):
        s.sp=0xFD;s.push(S.RET-1>>8&255);s.push(S.RET-1&255);s.a=a;s.pc=addr
        while s.pc!=S.RET:
            if s.pc==0xA2FB:
                ch=s.wram[0xE38];ad=(s.ram[0xC7]|s.ram[0xC8]<<8)+s.y;s.reads.add((ch,ad))
                if s.x!=ch and s.r(ad)<0xC0: s.wrongx.add((ch,ad,s.x))
            s.step()
bad=0
for song in ([] if '--sfx' in sys.argv else range(D.NSONG)):
    h,T=D.header(song);items={ch:{a for _,L in D.reach(h,ch,st) for a,t,k in L} for ch,st in T}
    n=Snd();n.reads=set();n.wrongx=set();n.call(S.PLAY,song);last=-1
    for f in range(1,400*60):
        n.call(S.UPDATE)
        if f%600==0:
            if len(n.reads)==last: break
            last=len(n.reads)
    miss=sorted((c,a) for c,a in n.reads if a not in items.get(c,()))
    print('song %2d: driver read %4d places, decoder lists %4d, unlisted %d%s'%(song,len(n.reads),sum(map(len,items.values())),len(miss),
          ''.join(' ch%d:%04X'%m for m in miss[:6])),('  wrong X: '+' '.join('ch%d:%04X x=%d'%w for w in sorted(n.wrongx))) if n.wrongx else '',flush=True)
    bad+=len(miss)
for fx in range(D.NSFX):
    h,T=D.header(fx,True);items={ch:{a for _,L in D.reach(h,ch,st) for a,t,k in L} for ch,st in T}
    n=Snd();n.reads=set();n.wrongx=set();n.call(0x9CFE,fx);fr=0
    for fr in range(1,1200):
        n.call(S.UPDATE)
        if not any(n.wram[0xE34:0xE38]) and not any(n.wram[0xE30+c] for c in range(4,8)): break
    miss=sorted((c,a) for c,a in n.reads if a not in items.get(c,()))
    print('effect %2d: %3d frames, tracks %s, driver read %3d places, decoder lists %3d, unlisted %d%s'%(fx,fr,[c for c,_ in T],len(n.reads),sum(map(len,items.values())),len(miss),
          ''.join(' ch%d:%04X'%m for m in miss[:6])),('  wrong X: '+' '.join('ch%d:%04X x=%d'%w for w in sorted(n.wrongx))) if n.wrongx else '',flush=True)
    bad+=len(miss)
print('ALL MATCH' if not bad else '%d unlisted reads'%bad)
