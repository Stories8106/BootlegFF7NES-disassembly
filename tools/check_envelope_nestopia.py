"""check_envelope_nestopia.py [N] [FRAMES]   fix 24 in Nestopia: N bot states (default 40, spread over out/play_boost by
frame) are each loaded on the fixed ROM and on build/fixed_no24.nes (the fixed ROM without fix 24, written by
tools/check_envelope_fix.py) and run FRAMES frames (default 1500) with the same presses (walk a direction for 40
frames, press A, turn: map changes, battles and their songs come up). Every frame compares the picture, the sound
shadows 6ECE-6EED and RAM + WRAM, leaving out what fix 24 itself changes: zero page $00-$0F (what the original read),
$C7/$C8 (the driver's read pointer: now DDC0 instead of 0000 for a null slot; reloaded before every use) and the stack
page (the helper's JSR return address). Reports per state: identical, or the first frame that differs, what (sound /
picture / RAM, with the RAM addresses) and how many frames of picture differ from there."""
import sys,os,subprocess,json,glob,hashlib
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T)
KEYS=[('up',),('right',),('down',),('left',)]

def run(rom,state,frames):
    from nestopia import Nestopia
    n=Nestopia(rom);n.load(open(state,'rb').read());out=[]
    for f in range(frames):
        k=KEYS[f//41%4] if f%41<40 else ('A',)
        n.frame(1,k)
        r=bytearray(n.ram);r[0:16]=bytes(16);r[0xC7:0xC9]=bytes(2);r[0x100:0x200]=bytes(256);r=bytes(r)+bytes(n.wram)
        out.append([hashlib.md5(n.img[0]).hexdigest()[:10] if n.img else '-',bytes(n.wram[0xECE:0xEEE]).hex(),r.hex()])
    return out

if __name__=='__main__':
    if sys.argv[1:2]==['--run']:print(json.dumps(run(sys.argv[2],sys.argv[3],int(sys.argv[4]))));sys.exit()
    N=int(sys.argv[1]) if len(sys.argv)>1 else 40;F=int(sys.argv[2]) if len(sys.argv)>2 else 1500
    fixed=os.path.join(ROOT,'rom/ff7_demake_fixed.nes');no24=os.path.join(ROOT,'build/fixed_no24.nes')
    assert os.path.exists(no24),'run tools/check_envelope_fix.py first (writes build/fixed_no24.nes)'
    S=sorted(glob.glob(os.path.join(ROOT,'out/play_boost/state_*.bin')),key=lambda p:int(p.rsplit('_',1)[1][:-4]))
    S=[S[i*len(S)//N] for i in range(N)];same=0
    for st in S:
        a,b=(json.loads(subprocess.run([sys.executable,__file__,'--run',r,st,str(F)],capture_output=True,text=True,check=True).stdout) for r in(no24,fixed))
        d=next((i for i in range(F) if a[i]!=b[i]),None);name=os.path.basename(st)[:-4]
        if d is None:same+=1;print(name,'identical',flush=True);continue
        what=[w for j,w in enumerate(('picture','sound','RAM')) if a[d][j]!=b[d][j]]
        if 'RAM' in what:
            x,y=bytes.fromhex(a[d][2]),bytes.fromhex(b[d][2])
            what[-1]+=' '+' '.join('%04X'%(i if i<0x800 else i-0x800+0x6000) for i in range(len(x)) if x[i]!=y[i])[:120]
        later=sum(1 for i in range(d,F) if a[i][0]!=b[i][0])
        print(name,'differs from frame %d (%s); %d frames of picture differ from there'%(d,'+'.join(what),later),flush=True)
    print('%d of %d states identical for %d frames'%(same,N,F))
