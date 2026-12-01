"""check_vibrato_nestopia_channels.py   fix 22 in Nestopia, one sound channel at a time. Mixed recordings can't be
compared sample by sample or even band by band: a write that restarts a pulse's waveform changes how the two pulses
add up (phase), without changing any note. So each song (map as in check_vibrato_nestopia.py) is recorded with only
pulse 1, only pulse 2, only the triangle or only the noise left on (Nestopia's own volume options), on both ROMs, and
compared per frame (800 samples): loudness (RMS, dB) and pitch (zero crossings). A frame differs when the channel is
audible (RMS > 200) in either ROM and the loudness differs by more than 3 dB or the pitch by more than a semitone.
Differing pulse frames are split into those within 2 frames of a C#7 vibrato frame (the fix) and the rest.
Recordings: out/nstch/SONG_ROM_CH.wav."""
import sys,os,wave,array,math,json,multiprocessing as MP
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
SONGMAP={0:0x01,10:0x35,14:0x0A,15:0x36,20:0x0F,26:0x3A,28:0x32}
CH=['sq1','sq2','tri','noise'];ROMS={'orig':'rom/ff7_demake.nes','fixed':'rom/ff7_demake_fixed.nes'}
LOOP={}
for l in open('out/music/loops.txt'):
    p=l.split()
    if 'restarts' in l: LOOP[int(p[1].rstrip(':'))]=int(p[-1].rstrip(')'))
def job(a):
    s,rk,ch=a;import late_game as L;from nestopia import Nestopia
    n=Nestopia(ROMS[rk],opts={'nestopia_audio_vol_'+c:(100 if c==ch else 0) for c in CH});W=n.wram
    for i,x in enumerate(L.make(SONGMAP[s],0x80,0x70)): W[i]=x
    for k,keys in ((276,()),(6,['down']),(24,()),(6,['start']),(500,())): n.frame(k,list(keys))
    n.aud=[];hold=[]
    for f in range(LOOP[s]+60):
        n.frame(1);hold.append([bool(W[0xE30+x]&0x10 and W[0xFE0+x]==0x40 and W[0xE54+x]&0x3F==0 and not W[0xE34+x] and W[0xECE+4*x]&0x0F) for x in (0,1)])
    raw=array.array('h',b''.join(n.aud));mono=array.array('h',(raw[i] for i in range(0,len(raw),2)))
    fn='out/nstch/%02d_%s_%s.wav'%(s,rk,ch)
    with wave.open(fn,'wb') as w: w.setnchannels(1);w.setsampwidth(2);w.setframerate(48000);w.writeframes(mono.tobytes())
    json.dump({'song':W[0xF15],'hold':hold},open(fn[:-4]+'.json','w'));return a
def feats(fn):
    A=array.array('h',wave.open(fn).readframes(10**9));out=[]
    for f in range(len(A)//800):
        x=A[f*800:(f+1)*800];m=sum(x)/800;y=[v-m for v in x];r=math.sqrt(sum(v*v for v in y)/800)
        z=sum(1 for i in range(1,800) if (y[i-1]<0)!=(y[i]<0));out.append((r,z))
    return out
if __name__=='__main__':
    os.makedirs('out/nstch',exist_ok=True)
    J=[(s,rk,ch) for s in SONGMAP for rk in ROMS for ch in CH]
    with MP.Pool(10) as P:
        for a in P.imap_unordered(job,J): pass
    tot={}
    for s in SONGMAP:
        H=json.load(open('out/nstch/%02d_orig_sq1.json'%s))['hold'];line=[]
        for ci,ch in enumerate(CH):
            a,b=feats('out/nstch/%02d_orig_%s.wav'%(s,ch)),feats('out/nstch/%02d_fixed_%s.wav'%(s,ch));d=[]
            for f in range(min(len(a),len(b))):
                (ra,za),(rb,zb)=a[f],b[f]
                if max(ra,rb)<=200: continue
                if min(ra,rb)<1 or abs(20*math.log10(ra/rb))>3 or (min(ra,rb)>200 and min(za,zb)>0 and abs(12*math.log2(za/zb))>1 and abs(za-zb)>2): d.append(f)
            if ci<2:
                near=[f for f in d if any(H[g][ci] for g in range(max(0,f-2),min(len(H),f+3)))];other=[f for f in d if f not in near]
                line.append('%s %d differ (%d at C#7, %d elsewhere%s)'%(ch,len(d),len(near),len(other),': '+' '.join('%.2fs'%(f/60) for f in other[:6]) if other else ''))
                tot[ch+' elsewhere']=tot.get(ch+' elsewhere',0)+len(other);tot[ch+' at C#7']=tot.get(ch+' at C#7',0)+len(near)
            else:
                line.append('%s %d differ%s'%(ch,len(d),': '+' '.join('%.2fs'%(f/60) for f in d[:6]) if d else ''));tot[ch]=tot.get(ch,0)+len(d)
        print('song %2d: %s'%(s,'; '.join(line)),flush=True)
    print('total:',tot)
