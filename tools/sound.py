"""sound.py   run the game's own sound driver (bank 03) on the tools/emu CPU and render what it writes to the APU.
python3 tools/sound.py SONG|all [--wav DIR] [--log] [--max-seconds N]
python3 tools/sound.py --sfx N|all [--wav DIR] [--log]   sound effects 0-44 (03:9CFE); with all, DIR/all_effects.wav
  plays them in order, 0.5 s apart
  SONG: 0-30, the number passed to 03:9D18 (the value the map table 00:E146 and other callers load).
  Per song: how long until END_SONG restarts it (03:A63E; every song loops from its start)., or until the song stops.
  --wav DIR writes DIR/song_NN.wav: one pass plus the start again, 4 s fading out (or the first 3 minutes if it never restarts),
  44.1 kHz mono.
  --log prints every APU write as frame: register=value.
FF7_ROM picks the ROM. The APU model is simple (frame-level timing, no DMC) but follows the NES rules for
envelope, length counter, sweep, linear counter, the noise LFSR and the nonlinear mixer."""
import sys,os,struct,argparse,math,importlib.util as u
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
sp=u.spec_from_file_location('nesemu',os.path.join(os.path.dirname(os.path.abspath(__file__)),'emu','__main__.py'))
E=u.module_from_spec(sp);sp.loader.exec_module(E)
PLAY,UPDATE,RET,PLAYFX=0x9D18,0x9D14,0x0001,0x9CFE
class Snd(E.NES):
    def __init__(s):
        super().__init__();s.lo=3;s.hi=0;s.setb();s.log=[];s.reads=None;s.restarted=0    # reads: set of (channel, address) at 03:A2FB
    def wr(s,a,v):
        if 0x4000<=a<=0x4017 and a!=0x4014 and a!=0x4016: s.log.append((a,v))
        super().wr(a,v)
    def call(s,addr,a=0):
        s.sp=0xFD;s.push(RET-1>>8&255);s.push(RET-1&255);s.a=a;s.pc=addr;k=0
        while s.pc!=RET:
            if s.pc==RESTART: s.restarted=1
            if s.reads is not None and s.pc==0xA2FB: s.reads.add((s.x,(s.ram[0xC7]|s.ram[0xC8]<<8)+s.y))
            s.step();k+=1
            if k>200000: raise RuntimeError('driver did not return from %04X'%addr)
RESTART=0xA63E                                         # END_SONG restarting the song (6E05 != 0)
def run(song,max_frames,passes=1):
    """-> (frames: list of APU write lists, frame 0 = the play call; restart frames). Stops at the `passes`th restart,
    when the song stops, or at max_frames."""
    n=Snd();n.call(PLAY,song);F=[n.log];R=[]
    for f in range(1,max_frames+1):
        n.log=[];n.call(UPDATE);F.append(n.log);W=n.wram
        if n.restarted: R.append(f);n.restarted=0
        if len(R)>=passes or not (W[0xEFE]&0x80) or not W[0xE04]: break
    return F,R
# ---------------------------------------------------------------- APU
CPU=1789773.0;SR=44100
LEN=[10,254,20,2,40,4,80,6,160,8,60,10,14,12,26,14,12,16,24,18,48,20,96,22,192,24,72,26,16,28,32,30]
DUTY=[[0,1,0,0,0,0,0,0],[0,1,1,0,0,0,0,0],[0,1,1,1,1,0,0,0],[1,0,0,1,1,1,1,1]]
TRI=list(range(15,-1,-1))+list(range(16))
NPER=[4,8,16,32,64,96,128,160,202,254,380,508,762,1016,2034,4068]
def lfsr(short):
    r=1;out=[];seen={}
    while r not in seen:
        seen[r]=len(out);out.append(0 if r&1 else 1)
        b=(r^(r>>(6 if short else 1)))&1;r=(r>>1)|(b<<14)
    return out[seen[r]:]
NSEQ=[lfsr(0),lfsr(1)]
class Env:
    def __init__(s): s.start=0;s.div=0;s.decay=0
    def clock(s,reg):
        p=reg&15
        if s.start: s.start=0;s.decay=15;s.div=p
        elif s.div==0:
            s.div=p
            if s.decay: s.decay-=1
            elif reg&0x20: s.decay=15
        else: s.div-=1
    def vol(s,reg): return reg&15 if reg&0x10 else s.decay
class APU:
    def __init__(s):
        s.r=[0]*0x18;s.en=0;s.len=[0]*4;s.env=[Env(),Env(),None,Env()];s.t=[0,0,0];s.lin=0;s.linrel=0
        s.ph=[0.0,0.0,0.0,0.0];s.swdiv=[0,0];s.swrel=[0,0]
    def w(s,a,v):
        r=a-0x4000;s.r[r]=v;c=r>>2
        if a==0x4015:
            s.en=v
            for k in range(4):
                if not v>>k&1: s.len[k]=0
            return
        if c<2:
            if r&3==1: s.swrel[c]=1
            if r&3==2: s.t[c]=s.t[c]&0x700|v
            if r&3==3:
                s.t[c]=s.t[c]&0xFF|(v&7)<<8;s.ph[c]=0.0;s.env[c].start=1
                if s.en>>c&1: s.len[c]=LEN[v>>3]
        elif c==2:
            if r==0xA: s.t[2]=s.t[2]&0x700|v
            if r==0xB:
                s.t[2]=s.t[2]&0xFF|(v&7)<<8;s.linrel=1
                if s.en>>2&1: s.len[2]=LEN[v>>3]
        elif c==3 and r==0xF:
            s.env[3].start=1
            if s.en>>3&1: s.len[3]=LEN[v>>3]
    def target(s,c):
        sw=s.r[c*4+1];d=s.t[c]>>(sw&7)
        return s.t[c]-d-(1 if c==0 else 0) if sw&8 else s.t[c]+d
    def muted(s,c): return s.t[c]<8 or (not s.r[c*4+1]&8 and s.target(c)>0x7FF)
    def quarter(s,half):
        for c in (0,1,3): s.env[c].clock(s.r[c*4])
        if s.linrel: s.lin=s.r[8]&0x7F
        elif s.lin: s.lin-=1
        if not s.r[8]&0x80: s.linrel=0
        if half:
            for c,h in ((0,0x20),(1,0x20),(2,0x80),(3,0x20)):
                if s.len[c] and not s.r[c*4]&h: s.len[c]-=1
            for c in (0,1):
                sw=s.r[c*4+1]
                if s.swdiv[c]==0 and sw&0x80 and sw&7 and not s.muted(c):
                    t=s.target(c)
                    if 0<=t<=0x7FF: s.t[c]=t
                if s.swdiv[c]==0 or s.swrel[c]: s.swdiv[c]=sw>>4&7;s.swrel[c]=0
                else: s.swdiv[c]-=1
    def render(s,n,out):
        V=[0,0,0,0];step=[0.0]*4;seq=[None]*4
        for c in (0,1):
            if s.len[c] and not s.muted(c): V[c]=s.env[c].vol(s.r[c*4]);step[c]=CPU/(2*(s.t[c]+1))/SR;seq[c]=DUTY[s.r[c*4]>>6]
        tri_on=s.len[2] and s.lin and s.t[2]>=2
        step[2]=CPU/(s.t[2]+1)/SR if tri_on else 0.0
        if s.len[3]: V[3]=s.env[3].vol(s.r[12])
        ns=NSEQ[s.r[14]>>7];step[3]=CPU/NPER[s.r[14]&15]/SR
        p0,p1,p2,p3=s.ph;s0,s1,s2,s3=step;q0,q1=seq[0] or DUTY[0],seq[1] or DUTY[0];v0,v1,v3=V[0],V[1],V[3];L=len(ns)
        for _ in range(n):
            a=q0[int(p0)&7]*v0+q1[int(p1)&7]*v1
            pu=95.88/(8128.0/a+100) if a else 0.0
            tv=TRI[int(p2)&31];nv=ns[int(p3)%L]*v3
            d=tv/8227.0+nv/12241.0
            out.append(pu+(159.79/(1/d+100) if d else 0.0))
            p0+=s0;p1+=s1;p2+=s2;p3+=s3
        s.ph=[p0%8,p1%8,p2%32,p3%L]
def render(F,fade_from=None):
    a=APU();out=[];per=SR/60.0;acc=0.0
    for f,W in enumerate(F):
        for r,v in W: a.w(r,v)
        acc+=per;n=int(acc);acc-=n;q=[n//4]*4;q[3]+=n-4*(n//4)
        for k in range(4): a.quarter(k in (1,3));a.render(q[k],out)
    # DC block (high-pass ~ 37 Hz) and scale
    R=math.exp(-2*math.pi*37/SR);y=0.0;x0=0.0;pcm=bytearray()
    N=len(out);fs=int(fade_from*SR/60) if fade_from is not None else N
    for i,x in enumerate(out):
        y=x-x0+R*y;x0=x;g=1.0 if i<fs else max(0.0,1-(i-fs)/max(1,N-fs))
        pcm+=struct.pack('<h',max(-32767,min(32767,int(y*g*52000))))
    return bytes(pcm)
def run_fx(fx,max_frames=600):
    """-> APU write lists for effect fx, until tracks 4-7 are idle and the channels are back to the music (+10 frames)"""
    n=Snd();n.call(PLAYFX,fx);F=[n.log]
    for f in range(max_frames):
        n.log=[];n.call(UPDATE);F.append(n.log)
        if not any(n.wram[0xE34+c] or n.wram[0xE30+4+c] for c in range(4)): break
    return F+[[]]*10
def wav(fn,pcm):
    with open(fn,'wb') as f:
        f.write(b'RIFF'+struct.pack('<I',36+len(pcm))+b'WAVEfmt '+struct.pack('<IHHIIHH',16,1,1,SR,SR*2,2,16)+b'data'+struct.pack('<I',len(pcm))+pcm)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('song');ap.add_argument('--sfx',action='store_true');ap.add_argument('--wav');ap.add_argument('--log',action='store_true');ap.add_argument('--max-seconds',type=int,default=600)
    A=ap.parse_args();S=range(45 if A.sfx else 31) if A.song=='all' else [int(A.song,0)]
    if A.sfx:
        allf=[]
        for s in S:
            F=run_fx(s);print('effect %2d: %d frames (%.2f s)'%(s,len(F)-11,(len(F)-11)/60),flush=True)
            if A.log:
                for f,W in enumerate(F):
                    if W: print('%5d: '%f+' '.join('%02X=%02X'%(r&0xFF,v) for r,v in W))
            if A.wav:
                os.makedirs(A.wav,exist_ok=True);wav(os.path.join(A.wav,'sfx_%02d.wav'%s),render(F));allf+=F+[[]]*20
        if A.wav and A.song=='all': wav(os.path.join(A.wav,'all_effects.wav'),render(allf))
        sys.exit()
    for s in S:
        F,R=run(s,A.max_seconds*60)
        if R: print('song %2d: restarts every %.1f s (frame %s)'%(s,R[0]/60,' '.join(map(str,R))),flush=True)
        elif len(F)<=A.max_seconds*60: print('song %2d: stops after %.1f s'%(s,len(F)/60),flush=True)
        else: print('song %2d: no restart within %d s (a track loops inside the song)'%(s,A.max_seconds),flush=True)
        if A.log:
            for f,W in enumerate(F):
                if W: print('%5d: '%f+' '.join('%02X=%02X'%(r&0xFF,v) for r,v in W))
        if A.wav:
            os.makedirs(A.wav,exist_ok=True)
            G=F[:R[-1]]+run(s,240)[0][1:] if R else F[:180*60]   # one pass plus the first 4 s again, faded; or 3 minutes
            wav(os.path.join(A.wav,'song_%02d.wav'%s),render(G,len(G)-240))
