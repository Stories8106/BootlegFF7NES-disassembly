"""check_vibrato_nestopia_diff.py   after check_vibrato_nestopia.py: compare its two Nestopia recordings per song
(out/nst_vib_SONG_orig.wav and _fixed.wav). Sample-exact comparison fails as soon as a write restarts a channel's
waveform (phase), even when it sounds the same, so this compares per frame (800 samples) what you hear:
- the best whole-frame shift between the two (is one recording a few frames behind?),
- loudness (RMS) and energy in 12 bands, one per octave-ish from 55 Hz to 7 kHz (Goertzel, 3 tones per band).
A frame "sounds different" when any band differs by more than 3 dB and that band holds at least 2% of the frame's
energy in either recording. Lists those frames as runs of seconds."""
import wave,array,glob,re,math
SR=48000;N=800
BANDS=[55*2**(i/1.0) for i in range(8)]  # 55..7040
def frames(fn):
    A=array.array('h',wave.open(fn).readframes(10**9));return [A[f*N:(f+1)*N] for f in range(len(A)//N)]
W=[0.5-0.5*math.cos(2*math.pi*i/(N-1)) for i in range(N)]
CO={}
def spec(fr):
    s=[v*w for v,w in zip(fr,W)];out=[]
    for lo in BANDS:
        e=0.0
        for hz in (lo*1.19,lo*1.41,lo*1.68):
            c=CO.setdefault(hz,2*math.cos(2*math.pi*hz/SR));p=q=0.0
            for v in s: p,q=v+c*p-q,p
            e+=p*p+q*q-c*p*q
        out.append(e)
    return out
for fo in sorted(glob.glob('out/nst_vib_*_orig.wav')):
    s=int(re.search(r'_(\d+)_orig',fo).group(1));A=frames(fo);B=frames(fo.replace('_orig','_fixed'))
    # best shift over the first 10 s by loudness envelope
    rms=lambda F:[math.sqrt(sum(v*v for v in f)/N) for f in F];ra,rb=rms(A),rms(B)
    def err(k): P=[(ra[i],rb[i+k]) for i in range(max(0,-k),min(600,len(ra),len(rb)-k))];return sum(abs(x-y) for x,y in P)/max(1,len(P))
    k=min(range(-8,9),key=err)
    n=min(len(A),len(B)-k)-max(0,-k);bad=[]
    for i in range(max(0,-k),max(0,-k)+n):
        a,b=spec(A[i]),spec(B[i+k]);ta,tb=sum(a)+1,sum(b)+1
        if any(abs(10*math.log10((x+1)/(y+1)))>3 and (x/ta>0.02 or y/tb>0.02) for x,y in zip(a,b)): bad.append(i)
    runs=[]
    for f in bad:
        if runs and f-runs[-1][1]<=3: runs[-1][1]=f
        else: runs.append([f,f])
    print('song %2d: shift %d frames, %d of %d frames sound different, in %d places: %s'%(s,k,len(bad),n,len(runs),' '.join('%.1f-%.1fs'%(a/60,b/60) for a,b in runs[:14])+(' ...' if len(runs)>14 else '')),flush=True)
