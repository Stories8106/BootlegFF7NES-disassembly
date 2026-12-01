"""check_fix_divergence.py   --dump FILE: walk the world map from a fixed save exactly as check_sfx.py's battle scenario
does (same inputs) and record RAM (0000-07FF) and WRAM (6000-7FFF) at every frame. Without arguments, does that on
rom/ff7_demake.nes and rom/ff7_demake_fixed.nes and prints the first frame and addresses where they differ, ignoring the
sound driver's own WRAM (6E00-6FFF)."""
import sys,os,subprocess,pickle
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T)
if len(sys.argv)>1:
    sys.path.insert(0,T);os.chdir(ROOT)
    import check_sfx as X, late_game as L, check_areas as AR, random
    R=AR.regions(0);c=[q for q in R if sum((q[0]+d,q[1]+e) in R for d in range(-2,3) for e in range(-2,3))>=22]
    x,y=random.Random(5).sample(c,8)[0];px,py=(x*16-0x80)%4096,(y*16-0x70)%3840
    sav=L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240,level=20);n=X.N();S=[]
    for f in range(760):
        if f==30:
            for i,v in enumerate(sav): n.wram[i]=v
        n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0;n.frame();S.append((bytes(n.ram[:0x800]),bytes(n.wram)))
    for i in range(1500):
        n.keys=(0x80,0x20,0x40,0x10)[(i//48)%4];n.frame();S.append((bytes(n.ram[:0x800]),bytes(n.wram)))
    pickle.dump(S,open(sys.argv[2],'wb'));sys.exit()
D={}
for k,rom in (('orig','rom/ff7_demake.nes'),('fixed','rom/ff7_demake_fixed.nes')):
    fn=os.path.join(ROOT,'out/div_%s.pkl'%k)
    subprocess.run([sys.executable,__file__,'--dump',fn],check=True,env=dict(os.environ,FF7_ROM=os.path.join(ROOT,rom)))
    D[k]=pickle.load(open(fn,'rb'))
for f,((ra,wa),(rb,wb)) in enumerate(zip(D['orig'],D['fixed'])):
    d=['%04X'%i for i in range(0x800) if ra[i]!=rb[i] and not 0x100<=i<0x200]+['%04X'%(0x6000+i) for i in range(len(wa)) if wa[i]!=wb[i] and not 0xE00<=i<0x1000]
    s=['%04X'%i for i in range(0x100,0x200) if ra[i]!=rb[i]]
    if d:
        print('first difference at frame %d (power-on = 0, walking starts at 760; %d): %s  [stack page also: %s]'%(f,f,' '.join(d[:20]),' '.join(s[:8]) or '-'))
        if len(sys.argv)<2: pass
        break
else: print('no difference outside the sound driver in %d frames'%len(D['orig']))
