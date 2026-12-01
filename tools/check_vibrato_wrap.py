"""check_vibrato_wrap.py   count frames where the driver's vibrato borrow wraps a note (03:AB17 / AC48: SBC #0 on 6E54
without touching 6FE0): a music channel 0-2 with vibrato running (6E30 bit 4), offset 6EBF negative and fine 6E5C +
offset not carrying, on a note whose low 6 bits (6E54) are 0. Note 40 (C#7 on a pulse) becomes index 7F = period 0
(silent); note 00 (A1) becomes index 3F (C#6: five octaves up). Only frames where that channel is sounding count
(sound.APU fed with the same writes: pulse envelope volume > 0 and length running; triangle length and linear counter)."""
import sys,collections
sys.path.append('tools')
import sound as S, decode_music as D
tot=collections.Counter()
for s in range(D.NSONG):
    n=S.Snd();n.call(S.PLAY,s);W=n.wram;C=collections.Counter();first={};a=S.APU()
    for r,v in n.log: a.w(r,v)
    for f in range(1,300*60):
        n.restarted=0;n.log=[];n.call(S.UPDATE)
        if n.restarted: break
        for r,v in n.log: a.w(r,v)
        for k in range(4): a.quarter(k in (1,3))
        on=[bool(a.len[0] and a.env[0].vol(a.r[0])),bool(a.len[1] and a.env[1].vol(a.r[4])),bool(a.len[2] and a.lin)]
        for x in range(3):
            v=W[0xEBF+x]
            if on[x] and W[0xE30+x]&0x10 and v&0x80 and W[0xE54+x]==0 and W[0xE5C+x]+v<0x100 and not W[0xE34+x]:
                k=('pulse%d'%(x+1) if x<2 else 'triangle','note %02X'%W[0xFE0+x]);C[k]+=1;first.setdefault(k,f)
    if C: print('song %2d:'%s,', '.join('%s %s: %d frames (first at %.1f s)'%(a,b,c,first[(a,b)]/60) for (a,b),c in sorted(C.items())),flush=True)
    tot.update(C)
print('total',dict(tot))
