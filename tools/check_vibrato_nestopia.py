"""check_vibrato_nestopia.py [SONG..]   fix 22 heard through an independent emulator: for each song with the C#7 vibrato
drop-out (0 10 14 15 20 26 28), make a save on a map that plays it, Continue in Nestopia on rom/ff7_demake.nes and on
rom/ff7_demake_fixed.nes, and play one pass of the song while recording Nestopia's own sound.
"C#7 frames": the driver holds note 40 (6FE0 = 40, 6E54 & 3F = 0) with vibrato on (6E30 bit 4) on pulse 1 or 2, the
channel is not lent to an effect and its volume shadow is not 0. For each such frame the sound's energy between 1900
and 2600 Hz (C#7 = 2217 Hz, vibrato included) is measured on Nestopia's output, one frame later as well (the NMI's APU
writes land at the start of the next frame's audio). A frame counts as a drop-out when both are below 15% of the median
over that song's C#7 frames on the fixed ROM. Also writes out/nst_vib_SONG_{orig,fixed}.wav (mono, 48 kHz)."""
import sys,os,wave,struct
import math,array,statistics
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
import late_game as L, decode_maps as M
from rom import bank
SONGS=[int(a) for a in sys.argv[1:]] or [0,10,14,15,20,26,28]
LOOP={}
for l in open('out/music/loops.txt'):
    p=l.split()
    if 'restarts' in l: LOOP[int(p[1].rstrip(':'))]=int(p[-1].rstrip(')'))
b0=bank(0);MAPS={}
for m in range(166): MAPS.setdefault(b0[0xE146-0x8000+m],[]).append(m)
def run(rom,m,frames):
    L.ROM=rom;Q=M.Map(m);r=L.Run(L.make(m,0x80,0x70));W=r.W;n=r.n;fps,sr=n.rate();spf=int(sr/fps)
    song=W[0xF15];n.aud=[];hold=[]
    for f in range(frames):
        n.frame(1)
        st=[]
        for x in (0,1):
            on=W[0xE30+x]&0x10 and W[0xFE0+x]==0x40 and W[0xE54+x]&0x3F==0 and not W[0xE34+x] and W[0xECE+4*x]&0x0F
            st.append(bool(on))
        hold.append(st)
    raw=array.array('h',b''.join(n.aud));a=[(raw[i]+raw[i+1])/2 for i in range(0,len(raw),2)]
    return song,W[0xF15],a,spf,sr,hold,r.st()
def band(a,spf,sr,f):
    s=a[f*spf:(f+1)*spf]
    if len(s)<spf: return 0.0
    N=len(s);s=[v*(0.5-0.5*math.cos(2*math.pi*i/(N-1))) for i,v in enumerate(s)];e=0.0
    for hz in range(1900,2601,25):
        c=2*math.cos(2*math.pi*hz/sr);p=q=0.0
        for v in s: p,q=v+c*p-q,p
        e+=p*p+q*q-c*p*q
    return e
def wav(fn,a,sr):
    with wave.open(fn,'wb') as w: w.setnchannels(1);w.setsampwidth(2);w.setframerate(int(sr));w.writeframes(array.array('h',(max(-32768,min(32767,int(v))) for v in a)).tobytes())
tot={'orig':0,'fixed':0}
for s in SONGS:
    for m in MAPS.get(s,[]):
        res={}
        for k,rom in (('orig','rom/ff7_demake.nes'),('fixed','rom/ff7_demake_fixed.nes')):
            res[k]=run(rom,m,LOOP[s]+60)
        if res['orig'][0]==s and res['fixed'][0]==s: break
        print('song %d: map %02X plays song %d, trying another map'%(s,m,res['orig'][0]))
    else: print('song %d: no map found that plays it'%s);continue
    E={k:[(f,band(a,spf,sr,f),band(a,spf,sr,f+1)) for f in range(len(h)) if any(h[f])] for k,(_,_,a,spf,sr,h,_) in res.items()}
    med=statistics.median([max(p,q) for f,p,q in E['fixed']]) if E['fixed'] else 0
    out=[]
    for k in ('orig','fixed'):
        drop=[f for f,p,q in E[k] if p<0.15*med and q<0.15*med];tot[k]+=len(drop)
        out.append('%s %d of %d C#7 frames silent%s'%(k,len(drop),len(E[k]),' (first at %.1f s)'%(drop[0]/60) if drop else ''))
        wav('out/nst_vib_%02d_%s.wav'%(s,k),res[k][2],res[k][4])
    print('song %2d on map %02X (still song %d / %d at the end): %s'%(s,m,res['orig'][1],res['fixed'][1],'; '.join(out)),flush=True)
print('total silent C#7 frames in Nestopia: original %d, fixed %d'%(tot['orig'],tot['fixed']))
