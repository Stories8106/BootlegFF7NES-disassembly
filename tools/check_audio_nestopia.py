"""check_audio_nestopia.py [songs|fx|all] [N..]   compare tools/sound.py's music and effects with an independent emulator.

Nestopia side: a temporary copy of the ROM has the title screen's music call (0E:9709 LDA #1; JSR DE05) changed to
play song N (LDA #N) or effect N (LDA #N; JSR FEDE). Nestopia powers on with one channel left on (its
nestopia_audio_vol_* options) and its sound is recorded; per frame (800 samples at 48 kHz) the channel's loudness (RMS
after removing the mean) and pitch (median spacing of rising zero crossings, over 3 frames when one frame holds too few waves) are measured.
Our side: the per-frame channel state the WAVs are rendered from (sound.APU fed with the driver's writes from
sound.run / run_fx): sounding or not, frequency, volume, duty.
Alignment: 45 frames (the patched title call always runs at the same frame; songs all align best there). A note is
printed when another offset would agree better.
Per channel, a frame is a mismatch when no frame of ours within +-1 agrees:
  onoff   sounding in one and silent in the other (silent = below 3% of the channel's loudest frame in that run; pulse and triangle also count as silent without a
          measurable pitch unless above 9%)
  pitch   both sounding, ours sounding in f-1..f+1 (a 3-frame window across a gap measures nothing), measured pitch (rising crossings) more than 0.5 semitone outside the range ours takes over
          frames f-1..f+1 (sweep units move every half frame; a frame can hold the end of one note and the start of
          the next; pulse / triangle)
  level   ours sounding in f-1..f+1 (not a partial frame), loudness more than 3 dB off our volume (scaled by one factor per channel and run; pulse loudness
          includes the duty: RMS ~ volume * sqrt(d(1-d)))
Nestopia measurements are cached in out/nst_audio/. Report: out/audio_nestopia.txt."""
import sys,os,json,math,array,multiprocessing as MP
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
CH=['sq1','sq2','tri','noise'];SPF=800;SR=48000
LOOP={}
for l in open('out/music/loops.txt'):
    p=l.split()
    if 'restarts' in l: LOOP[int(p[1].rstrip(':'))]=int(p[-1].rstrip(')'))
OFF=16+0xE*0x8000+(0x9709-0x8000)
def romcopy(kind,n,ch):
    d=bytearray(open('rom/ff7_demake.nes','rb').read());assert d[OFF:OFF+5]==bytes.fromhex('a90120 05de'.replace(' ',''))
    d[OFF:OFF+5]=bytes([0xA9,n,0x20,0x05,0xDE]) if kind=='song' else bytes([0xA9,n,0x20,0xDE,0xFE])
    fn='out/nst_audio/rom_%s_%02d_%s.nes'%(kind,n,ch);open(fn,'wb').write(d);return fn
def frames_for(kind,n): return 60+(LOOP.get(n,3600)+120 if kind=='song' else 160)
def measure(x):
    """x: samples -> (rms, Hz or None)"""
    N=len(x)
    if N<2: return 0.0,None
    m=sum(x)/N;r=math.sqrt(max(0.0,sum(v*v for v in x)/N-m*m))
    if r<1: return r,None
    h=0.2*r;st=None;cr=[]
    for i,v in enumerate(x):
        v-=m
        if st is None: st=v>0 if abs(v)>h else None;continue
        if st and v<-h: st=False
        elif not st and v>h: st=True;cr.append(i)
    if len(cr)<3: return r,None
    iv=sorted(cr[i+1]-cr[i] for i in range(len(cr)-1));m=iv[len(iv)//2];k=[v for v in iv if abs(v-m)<=0.1*m]
    return r,SR*len(k)/sum(k)
def job(a):
    kind,n,ch=a;fn='out/nst_audio/%s_%02d_%s.json'%(kind,n,ch)
    if os.path.exists(fn): return a
    from nestopia import Nestopia
    r=romcopy(kind,n,ch);nt=Nestopia(r,opts={'nestopia_audio_vol_'+c:(100 if c==ch else 0) for c in CH});nt.aud=[];os.unlink(r)
    nt.frame(frames_for(kind,n))
    raw=array.array('h',b''.join(nt.aud));x=[raw[i] for i in range(0,len(raw),2)];F=len(x)//SPF;out=[]
    for f in range(F):
        r1,p1=measure(x[f*SPF:(f+1)*SPF])
        if p1 is None and r1>=1 and 0<f<F-1: p1=measure(x[(f-1)*SPF:(f+2)*SPF])[1]
        out.append((round(r1,1),round(p1,2) if p1 else None))
    json.dump({'song_at_end':nt.wram[0xF15],'f':out},open(fn,'w'));return a
def ours(kind,n):
    import sound as S
    F=S.run(n,LOOP[n]+120)[0] if kind=='song' else S.run_fx(n)
    a=S.APU();st=[]
    for W in F:
        for r,v in W: a.w(r,v)
        hz=[[],[]]
        for k in range(4):
            for c in (0,1): hz[c].append(S.CPU/(16*(a.t[c]+1)))
            a.quarter(k in (1,3))
        row=[]
        for c in (0,1):
            v=a.env[c].vol(a.r[c*4]) if a.len[c] else 0;d=(0.125,0.25,0.5,0.75)[a.r[c*4]>>6];hz[c].append(S.CPU/(16*(a.t[c]+1)))
            row.append((v>0 and not a.muted(c),(min(hz[c]),max(hz[c])),v*math.sqrt(d*(1-d))))
        on=bool(a.len[2] and a.lin) and a.t[2]>=2;t=S.CPU/(32*(a.t[2]+1));row.append((on,(t,t),1.0 if on else 0))
        v=a.env[3].vol(a.r[12]) if a.len[3] else 0;row.append((v>0,None,v))
        st.append(row)
    return st
def compare(kind,n):
    M=[json.load(open('out/nst_audio/%s_%02d_%s.json'%(kind,n,c))) for c in CH];O=ours(kind,n)
    snd=[[r for r,p in m['f']] for m in M];thr=[max(30.0,0.03*max(s or [0])) for s in snd]
    # pulse / triangle: sounding needs a measurable pitch, or clearly more than the threshold (a stopped triangle's
    # held level leaks through the output filter as a fading step with no waves in it)
    for c in range(3): snd[c]=[r if p or r>3*thr[c] else 0.0 for r,p in M[c]['f']]
    def agree(off):
        return sum((snd[c][f+off]>thr[c])==O[f][c][0] for c in range(4) for f in range(len(O)) if 0<=f+off<len(snd[c]))
    best=max(range(0,120),key=agree);off=45   # the title makes its call at the same frame every time
    if agree(best)>agree(45): print('  (%s %d: on/off would agree better at offset %d: %d vs %d frames)'%(kind,n,best,agree(best),agree(45)))
    res={}
    for c in range(4):
        m=M[c]['f'];L=[f for f in range(len(O)) if f+off<len(m)]
        sc=sorted(m[f+off][0]/O[f][c][2] for f in L if O[f][c][0] and m[f+off][0]>thr[c] and O[f][c][2]>0)
        k=sc[len(sc)//2] if sc else 1.0;bad={'onoff':[],'pitch':[],'level':[]};on=0
        for f in L:
            r,p=m[f+off];hear=snd[c][f+off]>thr[c];on+=hear
            near=[O[g][c] for g in (f-1,f,f+1) if 0<=g<len(O)]
            if not any(o[0]==hear for o in near): bad['onoff'].append(f);continue
            if not hear: continue
            ok=[o for o in near if o[0]]
            if not ok: continue
            if c<3 and p and len(near)==3 and all(o[0] for o in near):
                lo,hi=min(o[1][0] for o in ok),max(o[1][1] for o in ok)
                if not 12*math.log2(lo/p)-0.5<=0<=12*math.log2(hi/p)+0.5: bad['pitch'].append(f)
            steady=len(near)==3 and all(o[0] for o in near)
            if steady and not any(o[2]>0 and abs(20*math.log10(r/(k*o[2])))<=3 for o in ok): bad['level'].append(f)
        res[CH[c]]=(on,bad)
    return off,res,[m['song_at_end'] for m in M]
def spans(L):
    out=[]
    for f in L:
        if out and f-out[-1][1]<=2: out[-1][1]=f
        else: out.append([f,f])
    return ' '.join('%.2f'%(a/60) if a==b else '%.2f-%.2f'%(a/60,b/60) for a,b in out[:6])+(' ...' if len(out)>6 else '')
if __name__=='__main__':
    os.makedirs('out/nst_audio',exist_ok=True)
    what=sys.argv[1] if len(sys.argv)>1 else 'all';nums=[int(a) for a in sys.argv[2:]]
    items=([('song',s) for s in (nums or range(31))] if what in ('songs','all') else [])+([('fx',e) for e in (nums or range(45))] if what in ('fx','all') else [])
    with MP.Pool(10) as P: list(P.imap_unordered(job,[(k,n,c) for k,n in items for c in CH]))
    rep=open('out/audio_nestopia.txt','w');tot={'frames':0,'onoff':0,'pitch':0,'level':0}
    def say(t): print(t,flush=True);rep.write(t+'\n')
    for k,n in items:
        off,res,ends=compare(k,n);parts=[]
        for ch,(on,bad) in res.items():
            tot['frames']+=on
            for q in bad: tot[q]+=len(bad[q])
            nb=sum(len(v) for v in bad.values())
            parts.append('%s %d on%s'%(ch,on,'' if not nb else ' ['+'; '.join('%s %d at %s'%(q,len(v),spans(v)) for q,v in bad.items() if v)+']'))
        say('%s %2d (offset %d%s): %s'%(k,n,off,'' if k=='fx' or all(e==n for e in ends) else ', SONG CHANGED to %s'%ends,', '.join(parts)))
    say('total sounding frames %d; mismatches: on/off %d, pitch %d, level %d'%(tot['frames'],tot['onoff'],tot['pitch'],tot['level']))
