"""check_note_end_shift.py   after check_vibrato_nestopia_channels.py: for every frame it flags outside the C#7 notes,
find where the sound stops inside that frame in each ROM's one-channel recording (last sample that still changes) and
print how far apart the two stop points are, in samples and milliseconds (48 kHz). A note that stops a few ms earlier
or later explains the loudness difference of a cut-off frame without any wrong note."""
import sys,os,math,array,wave,json,collections
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
import check_vibrato_nestopia_channels as K
def samples(fn): return array.array('h',wave.open(fn).readframes(10**9))
def stop(x):
    last=None
    for i in range(1,len(x)):
        if x[i]!=x[i-1]: last=i
    return last
D=collections.Counter();rows=0;other=[]
for s in K.SONGMAP:
    H=json.load(open('out/nstch/%02d_orig_sq1.json'%s))['hold']
    for ci,ch in enumerate(K.CH):
        A,B=samples('out/nstch/%02d_orig_%s.wav'%(s,ch)),samples('out/nstch/%02d_fixed_%s.wav'%(s,ch))
        fa,fb=K.feats('out/nstch/%02d_orig_%s.wav'%(s,ch)),K.feats('out/nstch/%02d_fixed_%s.wav'%(s,ch))
        for f in range(min(len(fa),len(fb))):
            (ra,za),(rb,zb)=fa[f],fb[f]
            if max(ra,rb)<=200: continue
            if not (min(ra,rb)<1 or abs(20*math.log10(ra/rb))>3 or (min(ra,rb)>200 and min(za,zb)>0 and abs(12*math.log2(za/zb))>1 and abs(za-zb)>2)): continue
            if ci<2 and any(H[g][ci] for g in range(max(0,f-2),min(len(H),f+3))): continue
            # window: this frame and the next (a stop can spill over)
            xa,xb=A[f*800:(f+2)*800],B[f*800:(f+2)*800];sa,sb=stop(xa),stop(xb)
            quiet_after=all(fa[g][0]<200 and fb[g][0]<200 for g in range(f+1,min(f+3,len(fa))))
            if sa is None or sb is None or not quiet_after: other.append((s,ch,round(f/60,2),sa,sb,quiet_after));continue
            D[(ch,abs(sa-sb))]+=1;rows+=1
print('note-end frames: %d; stop point moved by (samples at 48 kHz):'%rows)
for ch in K.CH:
    v=sorted((d,c) for (k,d),c in D.items() if k==ch)
    if v: print('  %-5s'%ch,', '.join('%d (%.1f ms) x%d'%(d,d/48,c) for d,c in v))
# the rest: the channel keeps sounding. Compare a 0.1 s window (several waves even for the lowest triangle notes)
def win(x):
    m=sum(x)/len(x);y=[v-m for v in x];r=math.sqrt(sum(v*v for v in y)/len(y));z=sum(1 for i in range(1,len(y)) if (y[i-1]<0)!=(y[i]<0));return r,z
same=0;diff=[]
for s_,ch,t,sa,sb,q in other:
    f=round(t*60);A=samples('out/nstch/%02d_orig_%s.wav'%(s_,ch));B=samples('out/nstch/%02d_fixed_%s.wav'%(s_,ch))
    (ra,za),(rb,zb)=win(A[f*800:f*800+4800]),win(B[f*800:f*800+4800])
    ok=min(ra,rb)>0 and abs(20*math.log10(max(ra,1)/max(rb,1)))<=1.5 and abs(za-zb)<=max(2,0.06*max(za,zb))
    same+=ok
    if not ok: diff.append((s_,ch,t,round(ra),za,round(rb),zb))
# what is left: measure without the held level (a stopped triangle holds a DC level that depends on phase; DC is
# inaudible): RMS of the sample-to-sample change over the same 0.1 s
def drms(x): return math.sqrt(sum((x[i]-x[i-1])**2 for i in range(1,len(x)))/(len(x)-1))
left=[]
for s_,ch,t,ra,za,rb,zb in diff:
    f=round(t*60);A=samples('out/nstch/%02d_orig_%s.wav'%(s_,ch));B=samples('out/nstch/%02d_fixed_%s.wav'%(s_,ch))
    da,db=drms(A[f*800:f*800+4800]),drms(B[f*800:f*800+4800]);left.append((s_,t,round(20*math.log10(da/db),2)))
print('without the held level, dB difference over 0.1 s:',left)
print('still sounding: %d frames; over 0.1 s the same loudness (within 1.5 dB) and pitch: %d; not the same: %s'%(len(other),same,diff))
