"""check_audio.py [--rolls]   machine "listening" pass over everything tools/sound.py renders (I can't hear audio):
per song (one pass) and per effect, run the real driver, feed its APU writes to sound.APU and check each frame:
  range   an audible pulse/triangle note outside 27-8000 Hz
  muted   the driver asks for a note (volume > 0, length running) that the hardware would silence (pulse period < 8 or
          sweep overflow, triangle period < 2)
  spike   a channel jumps more than an octave for exactly one frame and comes back (possible glitch)
  gap     2 s or more with every channel silent inside a song
  decode  decode_music.py items it can't name (out-of-table notes, unknown bytes)
  restore an effect played over a song leaves the music's channels different from a run without the effect, 1 s later
--rolls also draws a piano roll per song (out/audio/roll_NN.png) and a sheet of all of them (out/audio/rolls.png).
FF7_ROM picks the ROM."""
import sys,os,math
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sound as S, decode_music as D
def states(F):
    a=S.APU();out=[]
    for W in F:
        for r,v in W: a.w(r,v)
        for k in range(4): a.quarter(k in (1,3))
        st=[]
        for c in (0,1):
            t=a.t[c];v=a.env[c].vol(a.r[c*4]) if a.len[c] else 0
            st.append((v>0 and not a.muted(c), S.CPU/(16*(t+1)), v, v>0 and a.muted(c)))
        t=a.t[2];on=bool(a.len[2] and a.lin)
        st.append((on and t>=2, S.CPU/(32*(t+1)), 15 if on else 0, on and t<2))
        v=a.env[3].vol(a.r[12]) if a.len[3] else 0
        st.append((v>0, a.r[14]&15, v, False))
        out.append(st)
    return out
def scan(F,song=True):
    P=states(F);rep={'range':0,'muted':0,'spike':0,'gap':[]};quiet=0
    for f,st in enumerate(P):
        for c in range(3):
            on,hz,v,mu=st[c]
            if on and not 27<=hz<=8000: rep['range']+=1
            if mu: rep['muted']+=1
            if 0<f<len(P)-1 and on and P[f-1][c][0] and P[f+1][c][0]:
                a,b,n=P[f-1][c][1],hz,P[f+1][c][1]
                if abs(math.log2(b/a))>1.05 and abs(math.log2(b/n))>1.05 and abs(math.log2(a/n))<0.1: rep['spike']+=1
        if any(s[0] for s in st):
            if song and quiet>=120 and f-quiet>2: rep['gap'].append((f-quiet,quiet))
            quiet=0
        else: quiet+=1
    return rep,P
def roll(P,fn,title):
    from PIL import Image,ImageDraw
    W=len(P)//2+1;H=200;im=Image.new('RGB',(W,H+12),(16,16,24));d=ImageDraw.Draw(im)
    col=[(255,90,90),(90,200,255),(120,255,120),(200,200,200)]
    for f,st in enumerate(P):
        x=f//2
        for c in range(3):
            on,hz,v,_=st[c]
            if on:
                n=12*math.log2(hz/27.5);y=H-int(n*H/96)
                if 0<=y<H: k=0.35+0.65*v/15;d.point((x,y),tuple(int(q*k) for q in col[c]))
        if st[3][0]: d.point((x,H-4-st[3][1]),col[3])
    d.text((2,H),title,fill=(220,220,220));im.save(fn);return im
if __name__=='__main__':
    rolls='--rolls' in sys.argv;os.makedirs('out/audio',exist_ok=True);bad=0;ims=[]
    for s in range(D.NSONG):
        F,R=S.run(s,300*60);rep,P=scan(F[:R[0]] if R else F)
        h,T=D.header(s);dec=[t for ch,st in T for _,L in D.reach(h,ch,st) for a,t,k in L if k=='bad' or '?' in t]
        flag=rep['range'] or rep['muted'] or rep['spike'] or rep['gap'] or dec
        bad+=bool(flag)
        print('song %2d %5.1f s: range %d muted %d spike %d gaps %s decode %s%s'%(s,len(P)/60,rep['range'],rep['muted'],rep['spike'],
              ['%.1fs@%.1f'%(q/60,f/60) for f,q in rep['gap']] or '-',dec or '-','  <-- look' if flag else ''),flush=True)
        if rolls: ims.append(roll(P,'out/audio/roll_%02d.png'%s,'song %d'%s))
    for e in range(D.NSFX):
        rep,P=scan(S.run_fx(e),False)
        h,T=D.header(e,True);dec=[t for ch,st in T for _,L in D.reach(h,ch,st) for a,t,k in L if k=='bad']
        flag=rep['range'] or rep['muted'] or rep['spike'] or dec;bad+=bool(flag)
        if flag: print('effect %2d: range %d muted %d spike %d decode %s  <-- look'%(e,rep['range'],rep['muted'],rep['spike'],dec or '-'))
    print('effects scanned: %d (only flagged ones are listed)'%D.NSFX)
    # restore: effect over music
    for song,fx,at in ((6,0,300),(6,17,600),(3,29,400),(1,24,500),(8,32,300),(6,41,900)):
        A=S.Snd();A.call(S.PLAY,song);B=S.Snd();B.call(S.PLAY,song)
        for f in range(at): A.call(S.UPDATE);B.call(S.UPDATE)
        B.call(S.PLAYFX,fx)
        for f in range(120): A.call(S.UPDATE);B.call(S.UPDATE)
        # compare the music driver's own view: register shadows and channel ownership
        same=bytes(A.wram[0xECE:0xEDE])==bytes(B.wram[0xECE:0xEDE]) and not any(B.wram[0xE34:0xE38]) and bytes(A.wram[0xE3C:0xE40])==bytes(B.wram[0xE3C:0xE40])
        # and what reaches the chip over the next second
        A.log=[];B.log=[]
        for f in range(60): A.call(S.UPDATE);B.call(S.UPDATE)
        def last(L):
            d={}
            for r,v in L: d[r]=v
            return d
        la,lb=last(A.log),last(B.log)
        diff={'%04X'%r:(la.get(r),lb.get(r)) for r in set(la)|set(lb) if la.get(r)!=lb.get(r)}
        ok=same and not diff;bad+=not ok
        print('restore: song %d + effect %d at frame %d: %s'%(song,fx,at,'music identical afterwards' if ok else 'DIFFERS %s shadows-equal=%s'%(diff,same)))
    if rolls:
        from PIL import Image
        w=max(i.width for i in ims);sheet=Image.new('RGB',(w,sum(i.height for i in ims)),(0,0,0));y=0
        for i in ims: sheet.paste(i,(0,y));y+=i.height
        sheet.save('out/audio/rolls.png')
    print('NOTHING FLAGGED' if not bad else '%d things to look at'%bad)
