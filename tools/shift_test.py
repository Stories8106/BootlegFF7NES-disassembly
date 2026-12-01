"""shift_test.py [--frames N] [--banks 00,02,...] [--only-build]   is src/ shiftable? (the bar for a disassembly that can be edited)
1. copies src/ to build/shift/src and, in every bank, inserts 1-3 unused bytes early (before the first label from $8040
   on that follows the end of a routine or a data line, outside RAM blocks and the fixed tail) when the bank has free
   space, so nearly everything in it moves; a full bank (00, 02, 04, ...) instead has its first such block moved to the
   end of the bank, so everything between moves up; builds build/shift/ff7_shift.nes
2. plays the original ROM in Nestopia from power-on with the autoplay bot for N frames (default 60000), recording the
   keys and a hash of every frame (cached in build/shift/orig_N.txt)
3. replays those keys on the shifted ROM and compares every frame. Short runs of differing frames are timing (moved
   code crosses pages differently); a difference lasting 300 frames is a divergence, reported with both screenshots
   and the RAM bytes that differ (pointer values legitimately do).
4. compares the sound the same way: every frame, the sound driver's APU register shadows (WRAM 6ECE-6EED, 4 bytes for
   each of the 8 tracks: every APU write goes through them, 03:ApuWrite), from replaying the keys on both ROMs. Not
   the audio samples: those differ from the first note because moved code writes the registers a few cycles apart.
Only what the run reaches is tested; pointers into parts it never shows are covered by the tracer and static decoders."""
import sys,os,re,glob,shutil,subprocess,hashlib,argparse
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);ROOT=os.path.dirname(T_)
CC=os.path.join(ROOT,'tools/cc65/usr/bin')
if not os.path.exists(CC+'/ca65') and shutil.which('ca65'):CC=os.path.dirname(shutil.which('ca65'))   # cc65 on PATH
OUT=os.path.join(ROOT,'build/shift')

def boundaries(lines):
    """[(line index, address)]: labels in the movable part, outside RAM blocks, that nothing falls into (the line before
    ends a routine or is data), from $8040 on"""
    scope=0;prev='';addr=None;out=[]
    for i,l in enumerate(lines):
        s=l.split(';')[0].strip()
        if l.startswith('; ---- fixed from') or l.startswith('; free space'):break
        if s=='.scope':scope=1
        if s=='.endscope':scope=0;prev='data';continue
        m=re.search(r';\s*([0-9A-F]{4})\b',l)
        if re.match(r'^[A-Za-z_]\w*:$',s) and not scope and m is None and addr is not None and (prev=='end' or prev=='data'):
            nx=next((int(x.group(1),16) for x in (re.search(r';\s*([0-9A-F]{4})\b',y) for y in lines[i+1:i+4]) if x),None)
            if nx and nx>=0x8040:out.append((i,nx))
        if m and s:addr=int(m.group(1),16)
        if s and not s.endswith(':'):
            op=s.split()[0]
            prev='end' if op in('rts','rti','jmp') else 'data' if op in('.byte','.word','.res','.incbin') or op[:1].isupper() else 'code'   # macros (src/macros.inc) are data
    return out

def shift_bank(lines,bank,pinned=()):
    """insert 1-3 bytes at the first boundary when the bank has free space; else move the first boundary-to-boundary
    data block (8-600 bytes) to the last boundary. -> (new lines, description) or None"""
    free=[int(m.group(3)) for l in lines for m in [re.match(r'; free space: \$(\w+)-\$(\w+) \((\d+) bytes',l)] if m]
    B=boundaries(lines)
    pin=[i for i,l in enumerate(lines) if l.split(':')[0] in pinned and l.strip().endswith(':')]
    if pin:B=[x for x in B if x[0]>max(pin)]     # tables that must stay on their page (.assert <(X) = 0) stay put
    if not B:return None
    if free:
        i,a=B[0];n=min(free[0],1+bank%3)
        return lines[:i]+['    .res %d, $00   ; SHIFT TEST: %d inserted bytes, everything below moves'%(n,n)]+lines[i:],'%d byte(s) inserted at %04X'%(n,a)
    for k in range(len(B)-2):
        (i1,a1),(i2,a2)=B[k],B[k+1]
        data=all(not x.split(';')[0].strip() or x.split(';')[0].strip().endswith(':') or x.split(';')[0].strip().split()[0] in('.byte','.word','.res','.incbin') or x.split(';')[0].strip()[:1].isupper() for x in lines[B[k][0]:B[k+1][0]])
        if data and 8<=a2-a1<=600 and B[-1][1]>a2+0x400:                 # data only: no branches into or out of it
            i3,a3=B[-1];X=['; SHIFT TEST: block moved here from %04X'%a1]+lines[i1:i2]
            return lines[:i1]+lines[i2:i3]+X+lines[i3:],'block %04X-%04X (%d bytes) moved to %04X'%(a1,a2-1,a2-a1,a3)
    return None

def build_shifted(banks=None):
    os.makedirs(OUT+'/src',exist_ok=True);os.makedirs(OUT+'/obj',exist_ok=True)
    for f in glob.glob(ROOT+'/src/*'):
        if os.path.isfile(f):shutil.copy(f,OUT+'/src/')
    for x in('gfx','data'):shutil.copytree(ROOT+'/src/'+x,OUT+'/src/'+x,dirs_exist_ok=True)   # binaries; CHR comes from build/gfx (make)
    moved={};pinned=set()
    for f in glob.glob(OUT+'/src/bank_*.asm'):pinned|=set(re.findall(r'^\.assert <\((\w+)\) = 0,',open(f).read(),re.M))
    for f in sorted(glob.glob(OUT+'/src/bank_*.asm')):
        b=int(f[-6:-4],16)
        if banks is not None and b not in banks:continue
        r=shift_bank(open(f).read().split('\n'),b,pinned)
        if not r:continue
        open(f,'w').write('\n'.join(r[0]));moved[b]=r[1]
    objs=[]
    for f in sorted(glob.glob(OUT+'/src/*.asm')):
        o=OUT+'/obj/'+os.path.basename(f)[:-4]+'.o';objs.append(o)
        subprocess.run([CC+'/ca65','-g','-I',OUT+'/src','--bin-include-dir',ROOT+'/build','--bin-include-dir',OUT+'/src','-o',o,f],check=True)
    rom=OUT+'/ff7_shift.nes'
    subprocess.run([CC+'/ld65','-C',OUT+'/src/ff7.cfg','-o',rom,'-m',OUT+'/ff7_shift.map','--dbgfile',OUT+'/ff7_shift.dbg']+objs,check=True)
    a=open(ROOT+'/rom/ff7_demake.nes','rb').read();s=open(rom,'rb').read()
    for b,t in sorted(moved.items()):
        o=0x10+b*0x8000;print('bank %02X: %s; %d bytes differ'%(b,t,sum(x!=y for x,y in zip(a[o:o+0x8000],s[o:o+0x8000]))))
    print('shifted ROM: %s (%d banks moved; not moved: %s)'%(rom,len(moved),' '.join('%02X'%b for b in range(64) if b not in moved)))
    return rom

class Rec:
    """Nestopia with the bot's frame() interface, recording keys and frame hashes"""
    def __init__(s,rom):
        from nestopia import Nestopia
        s.n=Nestopia(rom);s.R=s.n.ram;s.W=s.n.wram;s.keys=[];s.hash=[]
    def frame(s,k=()):
        s.n.frame(1,list(k));s.keys.append(' '.join(k));s.hash.append(hashlib.md5(s.n.img[0]).hexdigest()[:12] if s.n.img else '-')
    def shot(s,f):s.n.shot(f)

def record(frames,start=None):
    """the bot's keys and frame hashes on the original ROM: from power-on, or (start = a bot state's name, see
    save_start) from Continue on the battery save made from that state"""
    fn=OUT+'/orig_%s%d.txt'%(start+'_' if start else '',frames)
    if os.path.exists(fn):return [l.rstrip('\n').split('\t') for l in open(fn)]
    import autoplay as AP,json
    E=Rec(ROOT+'/rom/ff7_demake.nes');B=AP.Bot(E,[],OUT+'/orig_log.txt');B.say=lambda *a:None
    if start:
        for i,x in enumerate(open(OUT+'/%s.sav'%start,'rb').read()):E.W[i]=x
        for n,k in CONTINUE:
            for _ in range(n):E.frame(k)
        B.unmeta(json.load(open(STATES[start][:-4]+'.json')));B.f=len(E.keys)
    else:
        for f in range(1400):B.frames(1,['start'] if 300<=f<306 or 780<=f<786 else ['A'] if f>=400 and (f-400)%60<5 and f<1180 else [])
    try:
        while B.f<frames:B.step()
    except AP.GameOver:pass
    rows=list(zip(E.hash,E.keys))[:frames]
    txt=''.join('%s\t%s\n'%r for r in rows);open(fn,'w').write(txt)
    if len(rows)<frames:   # the bot hit a game over: replay() asks for len(rows) frames, so cache that name too
        open(OUT+'/orig_%s%d.txt'%(start+'_' if start else '',len(rows)),'w').write(txt)
    return [list(r) for r in rows]

CONTINUE=((276,()),(6,('down',)),(24,()),(6,('start',)),(500,()))   # title: Continue (as tools/late_game.py)
STATES={}                                          # start name -> bot state file (filled by main)

def dbg_labels(fn):
    """{bank: {global label: address}} from a cc65 debug file (segments BANKxx / BANKxx_FIXED, ROM addresses)"""
    L=[l.rstrip('\n').split('\t',1) for l in open(fn)]
    seg={};out={}
    for k,r in L:
        if k=='seg':
            d=dict(x.split('=',1) for x in r.split(','));m=re.match(r'"BANK([0-9A-F]{2})',d['name'])
            if m:seg[d['id']]=int(m.group(1),16)
    for k,r in L:
        if k!='sym':continue
        d=dict(x.split('=',1) for x in r.split(','))
        if d.get('type')=='lab' and 'parent' not in d and d.get('seg') in seg and int(d['val'],16)>=0x8000:
            out.setdefault(seg[d['seg']],{})[d['name'].strip('"')]=int(d['val'],16)
    return out

def save_start(state,tag):
    """battery saves for a start from a bot state (out/play*/state_MM_F.bin, a field frame at a map entry): what the
    menu Save would write there (live 6000-64FF + the 0300 actor page, the info bytes; tools/save_format.py), plus
    7FE0-7FFF as the state holds them (battle scratch, the 7FF0 routine 09:F000 installs). OUT/tag.sav is for the
    original ROM. OUT/tag_shift.sav is the same save for the moved build: RAM holds ROM addresses, and these are
    translated by the nearest label below them in both builds' debug files: every actor's frames pointer (0300
    record bytes 8-9, read for 03:8212 by 00:F0CB from the map's bank: mapper 163 bank
    ($80&3)<<4 | ($50&15) with $80 = $50>>4, i.e. $50 & 3F; Continue restores $50 from the saved $86) and the 7FF0 routine (copied from 09:F0FF, which calls 04's
    NmiFlushVramQueue)."""
    import save_format as S
    from nestopia import Nestopia
    n=Nestopia(ROOT+'/rom/ff7_demake.nes');n.load(open(state,'rb').read());W,R=bytes(n.wram),bytes(n.ram)
    old=dbg_labels(ROOT+'/build/ff7_demake.dbg');new=dbg_labels(OUT+'/ff7_shift.dbg');rom=open(OUT+'/ff7_shift.nes','rb').read();moved=[]
    def reloc(b,a):
        nm,base=max(((x,v) for x,v in old[b].items() if v<=a),key=lambda x:x[1]);r=new[b][nm]+a-base
        if r!=a:moved.append('%02X:%04X->%04X (%s+%d)'%(b,a,r,nm,a-base))
        return r
    def image(fix):
        body=bytearray(W[0:0x500])+bytearray(R[0x300:0x400])
        info=bytearray(R[0x7FB:0x800])+bytearray(R[x] for x in(0x89,0x17,0x1D,0x1E,0x1C,0x86,0x87,0x8A))+bytes(3)
        d=bytearray(8192);d[0x1FE0:0x2000]=W[0x1FE0:0x2000]
        if fix:
            for k in range(25):
                o=0x500+10*k
                if body[o]==0xFF:continue
                p=body[o+8]|body[o+9]<<8
                if p>=0x8000:p=reloc(R[0x86]&0x3F,p);body[o+8]=p&255;body[o+9]=p>>8
            if any(d[0x1FF0:0x2000]):
                assert bytes(d[0x1FF0:0x1FFE])==bytes((0xA9,4,0x8D,0,0x50,0x20,0xD2,0xF3,0xA9,9,0x8D,0,0x50,0x60)),'7FF0 routine not the 09:F0FF one'
                a=reloc(9,0xF0FF)-0x8000+0x10+9*0x8000;d[0x1FF0:0x2000]=rom[a:a+16]
        for s in range(3):S.write(d,s,body,info)
        return d
    open(OUT+'/%s.sav'%tag,'wb').write(image(False));open(OUT+'/%s_shift.sav'%tag,'wb').write(image(True))
    print('save from %s: map %02X; addresses translated for the moved build: %s'%(os.path.basename(state),R[0x89],' '.join(sorted(set(moved))) or 'none'))

LONG=300                                            # frames: a difference lasting longer is a real divergence

SND=(0x6ECE,0x6EEE)                                # WRAM: APU register shadows of the 8 sound tracks

def play(rom,rows,at=None,dump=None,snd=None,sav=None):
    """replay the keys on rom (in a fresh process: the Nestopia core keeps global state). -> (frame where a difference
    from the recording has lasted LONG frames or None, [(first, last) runs of differing frames]). Moved code crosses
    pages differently, so a cycle here and there changes and loading screens can differ for a frame or two; those runs
    are listed but allowed. at: stop at that frame instead. dump: save screenshot + RAM where it stopped. snd: write
    the sound shadows of every frame there (hex, one line a frame)"""
    from nestopia import Nestopia
    n=Nestopia(rom);bad=None;runs=[];cur=None;S=open(snd,'w') if snd else None
    if sav:
        for i,x in enumerate(open(sav,'rb').read()):n.wram[i]=x
    for i,(h,k) in enumerate(rows):
        n.frame(1,k.split() if k else [])
        if S:S.write(bytes(n.wram[SND[0]-0x6000:SND[1]-0x6000]).hex()+'\n')
        hn=hashlib.md5(n.img[0]).hexdigest()[:12] if n.img else '-'
        if hn!=h:
            if cur is None:cur=[i,i];runs.append(cur)
            cur[1]=i
        else:cur=None
        if at is None and cur and i-cur[0]>=LONG:bad=i;break
        if i==at:bad=i;break
    if dump and bad is not None:n.shot(dump+'.png');open(dump+'.ram','wb').write(bytes(n.ram)+bytes(n.wram))
    return bad,[tuple(r) for r in runs]

def diff_runs(a,b):
    """-> (first frame of a difference lasting LONG frames or None, [(first, last) runs of differing frames])"""
    runs=[];cur=None
    for i,(x,y) in enumerate(zip(a,b)):
        if x!=y:
            if cur is None:cur=[i,i];runs.append(cur)
            cur[1]=i
            if i-cur[0]>=LONG:return cur[0],runs
        else:cur=None
    return None,runs

def short(runs):return ', '.join('%d-%d'%tuple(r) for r in runs[:30])+(' ...' if len(runs)>30 else '') or 'none'

def replay(rom,rows,start=None):
    import json
    cmd=lambda *a:[sys.executable,__file__]+[str(x) for x in a]+(['--start',start] if start else [])
    so=OUT+'/orig_%s%d_snd.txt'%(start+'_' if start else '',len(rows));ss=OUT+'/shift_snd.txt'
    po=None if os.path.exists(so) else subprocess.Popen(cmd('--play',ROOT+'/rom/ff7_demake.nes','--rows',len(rows),'--snd',so+'.tmp'),stdout=subprocess.DEVNULL)
    r=subprocess.run(cmd('--play',rom,'--rows',len(rows),'--dump',OUT+'/diff_shift','--snd',ss),capture_output=True,text=True)
    bad,runs=json.loads(r.stdout.strip().split('\n')[-1])
    if po:po.wait();os.replace(so+'.tmp',so)
    sb,sruns=diff_runs(open(so).read().split('\n'),open(ss).read().split('\n'))
    if sb is None:print('%d frames: sound (APU register shadows) the same except %d short run(s): %s'%(len(rows),len(sruns),short(sruns)))
    else:
        a=open(so).read().split('\n')[sb];b=open(ss).read().split('\n')[sb]
        print('SOUND DIVERGED from frame %d: APU shadows (track 0-7 x regs 0-3, from 6ECE) original %s, shifted %s'%(sb,a,b))
    run=lambda *a:json.loads(subprocess.run(cmd(*a),capture_output=True,text=True).stdout.strip().split('\n')[-1])
    if bad is None:
        print('%d frames: same as the original except %d short run(s) of differing frames (timing): %s'%(len(rows),len(runs),short(runs)));return sb
    run('--play',ROOT+'/rom/ff7_demake.nes','--rows',len(rows),'--at',bad,'--dump',OUT+'/diff_orig')
    o=open(OUT+'/diff_orig.ram','rb').read();n=open(OUT+'/diff_shift.ram','rb').read()
    d=[(a,o[a],n[a]) for a in range(len(o)) if o[a]!=n[a]]
    print('DIVERGED: frames differ from %d on (map %02X): build/shift/diff_orig.png vs diff_shift.png; RAM/WRAM (6000=800+) differs at %s'%(bad-LONG,o[0x89],' '.join('%03X:%02X/%02X'%x for x in d[:48])))
    return bad

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--frames',type=int,default=60000);ap.add_argument('--banks');ap.add_argument('--only-build',action='store_true')
    ap.add_argument('--from',dest='state',help='start from Continue on a battery save made from this bot state (out/play*/state_MM_F.bin + .json) instead of power-on')
    ap.add_argument('--no-build',action='store_true',help='use the moved ROM already in build/shift')
    ap.add_argument('--play');ap.add_argument('--rows',type=int);ap.add_argument('--at',type=int);ap.add_argument('--dump');ap.add_argument('--snd')
    ap.add_argument('--start');ap.add_argument('--mksave');o=ap.parse_args()
    if o.mksave:save_start(o.mksave,o.start);sys.exit()
    if o.play:
        import json;sav=OUT+'/%s%s.sav'%(o.start,'' if os.path.samefile(o.play,ROOT+'/rom/ff7_demake.nes') else '_shift') if o.start else None
        print(json.dumps(play(o.play,record(o.rows,o.start),o.at,o.dump,o.snd,sav)));sys.exit()
    rom=OUT+'/ff7_shift.nes' if o.no_build else build_shifted({int(x,16) for x in o.banks.split(',')} if o.banks else None)
    if o.only_build:sys.exit()
    start=None
    if o.state:
        start=os.path.basename(o.state)[:-4];STATES[start]=o.state
        subprocess.run([sys.executable,__file__,'--mksave',o.state,'--start',start],check=True)   # own process: one Nestopia core each
    rows=record(o.frames,start);print('original: %d frames recorded%s'%(len(rows),' from Continue on '+start if start else ''))
    sys.exit(1 if replay(rom,rows,start) is not None else 0)
