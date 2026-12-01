"""check_vibrato_fix.py   fix 22 (vibrato across the 64-note boundary) changes nothing else: run every song (one pass)
and every effect on rom/ff7_demake.nes and rom/ff7_demake_fixed.nes, compare the APU writes frame by frame, and check
that every frame that differs is one where the original driver's vibrato crossed the boundary (6E54 & 3F = 00 going
down or 3F going up, on music channels 0-2). Reports those frames per song and direction.
Runs itself once per ROM (the emulator reads FF7_ROM at import)."""
import sys,os,subprocess,pickle,collections
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T)
if len(sys.argv)>1 and sys.argv[1]=='--dump':
    sys.path.insert(0,T);import sound as S,decode_music as D
    out={}
    for s in range(D.NSONG):
        n=S.Snd();n.call(S.PLAY,s);W=n.wram;L=[list(n.log)];X=[set()]
        for f in range(1,300*60):
            pre=[(W[0xE30+x],W[0xEBF+x],W[0xE54+x],W[0xE5C+x]) for x in range(3)]
            n.restarted=0;n.log=[];n.call(S.UPDATE)
            if n.restarted: break
            fl=set()
            for x in range(3):
                for on,v,nt,fi in (pre[x],(W[0xE30+x],W[0xEBF+x],W[0xE54+x],W[0xE5C+x])):
                    if on&0x10 and v:
                        if v&0x80 and nt&0x3F==0 and fi+v<0x100: fl.add((x,'down',W[0xFE0+x]))
                        if not v&0x80 and nt&0x3F==0x3F and fi+v>=0x100: fl.add((x,'up',W[0xFE0+x]))
            L.append(n.log);X.append(fl)
        out[('song',s)]=(L,X)
    for e in range(D.NSFX): out[('fx',e)]=([[w] for w in S.run_fx(e)],None)
    pickle.dump(out,open(sys.argv[2],'wb'));sys.exit()
R={}
for k,rom in (('orig','rom/ff7_demake.nes'),('fixed','rom/ff7_demake_fixed.nes')):
    fn=os.path.join(ROOT,'out/vib_%s.pkl'%k)
    subprocess.run([sys.executable,__file__,'--dump',fn],check=True,env=dict(os.environ,FF7_ROM=os.path.join(ROOT,rom)))
    R[k]=pickle.load(open(fn,'rb'))
bad=0
for key in R['orig']:
    (Lo,Xo),(Lf,_)=R['orig'][key],R['fixed'][key]
    if len(Lo)!=len(Lf): print(key,'LENGTH DIFFERS',len(Lo),len(Lf));bad+=1;continue
    diff=[f for f in range(len(Lo)) if Lo[f]!=Lf[f]]
    if Xo is None:
        if diff: print(key,'effect differs at frames',diff[:10]);bad+=1
        continue
    flagged=[f for f in range(len(Xo)) if Xo[f]]
    stray=[f for f in diff if not Xo[f]]
    kinds=collections.Counter(('pulse1','pulse2','triangle')[x]+' %s from note %02X'%(d,h) for f in flagged for x,d,h in Xo[f])
    if diff or flagged or stray:
        print('song %2d: %d frames differ, %d crossing frames (%s)%s'%(key[1],len(diff),len(flagged),', '.join('%s: %d'%kv for kv in sorted(kinds.items())),
              '  STRAY DIFFERENCES at %s'%stray[:10] if stray else ''))
    bad+=bool(stray)
print('effects compared: 45;','OK: only vibrato-crossing frames changed' if not bad else '%d problems'%bad)
