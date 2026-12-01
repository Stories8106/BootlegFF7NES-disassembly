"""check_src.py [--full] [--frames N]   everything src/ must pass, in one run (`make check`; `make check-full`)

  1. tools: ca65/ld65 (tools/cc65/usr/bin, else on PATH), Python 3 with Pillow
  2. the ROM: rom/ff7_demake.nes is FF7 Demake V1.40 (SHA-256 below); it is not in the repository
  3. a clean build (build/obj and build/gfx removed first) reassembles byte-identical: `make`
  4. every CHR PNG converts back to the bytes it came from (png2chr(chr2png(x)) == x, on the built files)
  5. a moved build links: the shift test's moved source (1-3 bytes inserted, or a block moved, in every bank)
     assembles and links (tools/shift_test.py --only-build)
  6. labels.csv and src/ agree: every ROM label name in labels.csv is used in src/ (a warning, not a failure:
     names inside an instruction or table are written start+offset)
  --full: also the shift test proper (Nestopia core in emulators/nestopia, see README.md): the moved ROM plays
     N frames (default 60000) the same as the original
Exit status 0 when every check passes. Handy as a git pre-commit hook (README.md)."""
import sys,os,re,glob,csv,shutil,hashlib,subprocess,argparse
T_=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T_);sys.path.insert(0,T_)
SHA256='cee9f01cbc9f4422cff328b4794c5540fa93765f2d18355f71b272335215dbb4'
ROM=os.path.join(ROOT,'rom/ff7_demake.nes')
fails=[]

def say(ok,what,detail=''):
    print('%s %s%s'%('ok  ' if ok else 'FAIL',what,'  ('+detail+')' if detail else ''),flush=True)
    if not ok:fails.append(what)
    return ok

def cc65():
    local=os.path.join(ROOT,'tools/cc65/usr/bin')
    if os.path.exists(os.path.join(local,'ca65')):return local
    w=shutil.which('ca65');return os.path.dirname(w) if w and shutil.which('ld65') else None

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--full',action='store_true');ap.add_argument('--frames',type=int,default=60000)
    o=ap.parse_args()
    cc=cc65()
    v=subprocess.run([os.path.join(cc,'ca65'),'--version'],capture_output=True,text=True).stderr.strip() if cc else ''
    say(bool(cc),'cc65 (ca65/ld65)',v or 'not found: install cc65 or unpack it into tools/cc65 (README.md)')
    try:
        import PIL;say(True,'Python %d.%d, Pillow'%sys.version_info[:2],PIL.__version__)
    except ImportError:say(False,'Pillow','pip install pillow')
    if not os.path.exists(ROM):say(False,'rom/ff7_demake.nes','missing: put your copy there');return
    h=hashlib.sha256(open(ROM,'rb').read()).hexdigest()
    if not say(h==SHA256,'rom/ff7_demake.nes is V1.40','SHA-256 %s'%h[:16]+('' if h==SHA256 else ', expected '+SHA256[:16])):return
    if fails:return
    for d in('build/obj','build/gfx'):shutil.rmtree(os.path.join(ROOT,d),ignore_errors=True)
    if os.path.exists(os.path.join(ROOT,'build/ff7_demake.nes')):os.remove(os.path.join(ROOT,'build/ff7_demake.nes'))
    r=subprocess.run(['make','-s','CC65='+os.path.relpath(cc,ROOT) if cc.startswith(ROOT) else 'CC65='+cc],cwd=ROOT,capture_output=True,text=True)
    out=(r.stdout+r.stderr).strip().split('\n')
    if not say(r.returncode==0 and 'OK:' in r.stdout,'clean build is byte-identical',next((l for l in out if 'differ' in l or 'rror' in l),out[-1])):return
    import src_gfx as G
    bad=[];n=0
    for p in glob.glob(os.path.join(ROOT,'src/gfx/**/*.png'),recursive=True):
        c=os.path.join(ROOT,'build',os.path.relpath(p,os.path.join(ROOT,'src'))[:-4]+'.chr');data=open(c,'rb').read()
        tmp=c+'.check.png';n+=1
        from PIL import Image
        im=Image.open(p)
        if im.info.get('format')=='glyph16':G.glyph2png(data,tmp)
        else:G.chr2png(data,tmp,int(im.info.get('skip',0)))
        if G.png2chr(tmp)!=data:bad.append(os.path.relpath(p,ROOT))
        os.remove(tmp)
    say(not bad,'%d graphics PNGs convert both ways'%n,', '.join(bad[:5]))
    r=subprocess.run([sys.executable,os.path.join(T_,'shift_test.py'),'--only-build'],cwd=ROOT,capture_output=True,text=True)
    say(r.returncode==0,'moved build assembles and links',(r.stdout+r.stderr).strip().split('\n')[-1][:150])
    text='\n'.join(open(f).read() for f in glob.glob(os.path.join(ROOT,'src/*.asm'))+glob.glob(os.path.join(ROOT,'src/*.inc')))
    used=set(re.findall(r'[A-Za-z_][A-Za-z0-9_]*',text))
    miss=[r[2] for r in csv.reader(open(os.path.join(ROOT,'labels.csv'))) if len(r)>2 and r[0]!='bank' and r[2] not in used]
    print('%s labels.csv names in src/: %d missing%s'%('ok  ' if not miss else 'warn',len(miss),' ('+', '.join(miss[:8])+(' ...' if len(miss)>8 else '')+')' if miss else ''))
    if o.full:
        core=os.environ.get('NESTOPIA_CORE',os.path.join(ROOT,'emulators/nestopia/nestopia_libretro.so'))
        if not say(os.path.exists(core),'Nestopia libretro core',core):return
        r=subprocess.run([sys.executable,os.path.join(T_,'shift_test.py'),'--frames',str(o.frames)],cwd=ROOT,capture_output=True,text=True)
        say(r.returncode==0,'shift test, %d frames'%o.frames,(r.stdout+r.stderr).strip().split('\n')[-1][:200])

if __name__=='__main__':
    main()
    print('\n%s'%('all checks passed' if not fails else '%d check(s) failed: %s'%(len(fails),'; '.join(fails))))
    sys.exit(1 if fails else 0)
