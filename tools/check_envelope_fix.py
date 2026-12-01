"""check_envelope_fix.py   fix 24 (tools/make_bugfix.py): null envelope slots read a zero table, not zero page.
Runs all 31 songs (3000 frames) and 45 effects on the game's own driver (tools/sound.py) on the fixed ROM and on a
copy of it without fix 24 (build/fixed_no24.nes: its bytes put back from the original, so fix 22 is in both), with zero page $00-$0F cleared and then filled with random bytes (5 seeds), and compares the APU writes:
- cleared: fixed == without fix 24 (the zero table reads what cleared zero page held);
- random: the fixed ROM writes the same as with it cleared (the volume no longer depends on zero page), and it never
  reads through a pointer below $0100; the songs that change without fix 24 are listed.
Needs rom/ff7_demake_fixed.nes (python3 tools/make_bugfix.py)."""
import sys,os,subprocess,json,random
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T)
READS={0xA957,0xA96A,0xA97E,0xA98A,0xAA5F}          # EnvelopeStep / ChannelVolume reads through (C7),y

def dump(seed):
    """this process's ROM (FF7_ROM): {item: hash of its APU writes}, count of zero-page envelope reads"""
    sys.path.insert(0,T);import sound as S,hashlib
    zr=[0]
    class Z(S.Snd):
        def __init__(s):
            super().__init__()
            if seed:
                r=random.Random(seed)
                for a in range(16):s.ram[a]=r.randrange(256)
        def step(s):
            if s.pc in READS and (s.ram[0xC7]|s.ram[0xC8]<<8)<0x100:zr[0]+=1
            super().step()
    S.Snd=Z;out={}
    for s in range(31):
        n=Z();n.call(S.PLAY,s);h=hashlib.md5()
        for f in range(3000):
            n.log=[];n.call(S.UPDATE);h.update(repr(n.log).encode())
        out['song %d'%s]=h.hexdigest()
    for s in range(45):out['effect %d'%s]=hashlib.md5(repr(S.run_fx(s)).encode()).hexdigest()
    return out,zr[0]

if __name__=='__main__':
    if len(sys.argv)>1:print(json.dumps(dump(int(sys.argv[1]))));sys.exit()
    fixed=os.path.join(ROOT,'rom/ff7_demake_fixed.nes')
    def run(rom,seed):
        r=subprocess.run([sys.executable,__file__,str(seed)],env=dict(os.environ,FF7_ROM=rom),capture_output=True,text=True,check=True)
        return json.loads(r.stdout)
    org=open(os.path.join(ROOT,'rom/ff7_demake.nes'),'rb').read();d=bytearray(open(fixed,'rb').read())
    for a,n in((0xDD48,22),(0xA942,10),(0xAA1B,10)):o=16+3*0x8000+a-0x8000;d[o:o+n]=org[o:o+n]   # fix 24's three edits
    os.makedirs(os.path.join(ROOT,'build'),exist_ok=True);no24=os.path.join(ROOT,'build/fixed_no24.nes');open(no24,'wb').write(d)
    o0,oz=run(no24,0);f0,fz=run(fixed,0);bad=0
    d=[k for k in o0 if o0[k]!=f0[k]]
    print('zero page cleared: %d of %d songs/effects differ (want 0); zero-page envelope reads: without fix 24 %d, fixed %d'%(len(d),len(o0),oz,fz),' '.join(d))
    bad+=len(d)+fz
    for seed in range(1,6):
        o,oz=run(no24,seed);f,fz=run(fixed,seed)
        od=[k for k in o if o[k]!=o0[k]];fd=[k for k in f if f[k]!=f0[k]]
        print('seed %d: without fix 24 changes in %d (%s); fixed changes in %d (want 0); fixed zero-page reads %d'%(seed,len(od),', '.join(od[:8])+(' ...' if len(od)>8 else ''),len(fd),fz))
        bad+=len(fd)+fz
    print('OK' if not bad else 'FAILED');sys.exit(1 if bad else 0)
