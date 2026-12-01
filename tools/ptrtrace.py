"""ptrtrace.py: find every ROM byte the game uses as half of a pointer, by running it (tools/emu + the autoplay bot) with a
shadow 'origin' on each register and RAM byte: the ROM location (bank, address) the value was loaded from, as long as it
was only copied (LDA/STA/TAX/PHA..., or ADC/AND/... with an immediate that left it unchanged, e.g. ADC #0). Whenever a 16-bit address in $8000-$FFFF is
used, the origins of its two bytes say which ROM bytes hold that pointer:
  (zp),y  (zp,x)   the two zero-page bytes
  JMP (abs)        the two bytes at abs
  code run from RAM   its operand bytes (the far-read stubs at $0100 and every other RAM routine have them patched in)
  RTS              the two stack bytes, when pushed from ROM data (address-1 jump tables)
Those ROM bytes are what make_src.py must write as <Label / >Label (or .word Label) for the source to be shiftable.

python3 tools/ptrtrace.py OUT.json STATE.bin|poweron|keys:FILE [...] [--frames N]
  resumes each Nestopia state (out/play*/state_*.bin + its .json bot memory) in tools/emu, lets the bot play N frames
  (default 3000), and merges what it saw into OUT.json:
  full:    [[lo_bank, lo_addr, hi_bank, hi_addr, delta, target_bank, target, count], ...]   the two bytes hold target+delta
           (delta -1: an RTS-style address)
  partial: [[[lo_origin or null, hi_origin or null, delta, pc_bank, pc], [bank, sample pointer], count], ...] one half unknown
           (computed: base + index), kept for review"""
import sys,os,json,collections,importlib.util as U
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_)
sp=U.spec_from_file_location('nesemu',os.path.join(T_,'emu','__main__.py'));EM=U.module_from_spec(sp);sp.loader.exec_module(EM)
OPS,LEN=EM.OPS,EM.LEN
NONE=-1

class Tracer(EM.NES):
    def __init__(s):
        s.sr=[NONE]*0x800;s.sww=[NONE]*0x2000;s.oa=s.ox=s.oy=NONE
        s.full=collections.Counter();s.part=collections.Counter();s.psample={}
        super().__init__()
    def org(s,e):
        if e>=0x8000:return s.b<<16|e
        if e<0x2000:return s.sr[e&0x7FF]
        if 0x6000<=e<0x8000:return s.sww[e-0x6000]
        return NONE
    def setorg(s,e,o):
        if e<0x2000:s.sr[e&0x7FF]=o
        elif 0x6000<=e<0x8000:s.sww[e-0x6000]=o
    def push(s,v,o=NONE):s.sr[0x100|s.sp]=o;s.ram[0x100|s.sp]=v;s.sp=s.sp-1&255
    def popo(s):s.sp=s.sp+1&255;return s.ram[0x100|s.sp],s.sr[0x100|s.sp]
    def use(s,ol,oh,p,delta,pc):
        if ol!=NONE and oh!=NONE:s.full[(ol,oh,delta,s.b,p)]+=1        # p: the address reached (RTS: pointer+1)
        elif ol!=NONE or oh!=NONE:
            k=(ol,oh,delta,s.b if pc>=0x8000 else -1,pc);s.part[k]+=1;s.psample.setdefault(k,(s.b,p))
    def step(s):
        pc=s.pc;r=s.r;op=r(pc)
        if op not in OPS:raise RuntimeError('illegal %02X at %02X:%04X'%(op,s.b,pc))
        n,m=OPS[op];L=LEN[m];s.pc=pc+L&0xFFFF;s.cyc+=L+1
        if pc>=0x8000:s.cover.add((s.b,pc))
        elif m in('abs','abx','aby','ind'):                 # code in RAM: its operand may be a patched-in pointer
            v=r(pc+1)|r(pc+2)<<8
            if v>=0x8000:s.use(s.org(pc+1),s.org(pc+2),v,0,pc)
        e=None
        if m=='imm':e=pc+1
        elif m=='zp':e=r(pc+1)
        elif m=='zpx':e=r(pc+1)+s.x&255
        elif m=='zpy':e=r(pc+1)+s.y&255
        elif m=='abs':e=r(pc+1)|r(pc+2)<<8
        elif m=='abx':e=(r(pc+1)|r(pc+2)<<8)+s.x&0xFFFF;s.cyc+=1
        elif m=='aby':e=(r(pc+1)|r(pc+2)<<8)+s.y&0xFFFF;s.cyc+=1
        elif m=='izx':
            q=r(pc+1)+s.x&255;p=r(q)|r(q+1&255)<<8;e=p;s.cyc+=2
            if p>=0x8000:s.use(s.sr[q],s.sr[q+1&255],p,0,pc)
        elif m=='izy':
            q=r(pc+1);p=r(q)|r(q+1&255)<<8;e=p+s.y&0xFFFF;s.cyc+=3
            if e>=0x8000:s.use(s.sr[q],s.sr[q+1&255],p,0,pc)
        elif m=='ind':
            q=r(pc+1)|r(pc+2)<<8;q2=q&0xFF00|q+1&255;e=r(q)|r(q2)<<8
            if e>=0x8000:s.use(s.org(q),s.org(q2),e,0,pc)
        elif m=='rel':
            q=r(pc+1);e=pc+2+(q-256 if q>127 else q)&0xFFFF
            f={'BCC':not s.c,'BCS':s.c,'BEQ':s.z,'BNE':not s.z,'BMI':s.n,'BPL':not s.n,'BVC':not s.ov,'BVS':s.ov}[n]
            if f:s.pc=e;s.cyc+=1
            return
        k=n;v=None
        if k in('LDA','LDX','LDY'):
            v=r(e);o=s.org(e) if (e>=0x8000 or e<0x2000 or e>=0x6000 or m=='imm') else NONE
            if k=='LDA':s.a=v;s.oa=o
            elif k=='LDX':s.x=v;s.ox=o
            else:s.y=v;s.oy=o
        elif k=='STA':s.setorg(e,s.oa);s.wr(e,s.a);return
        elif k=='STX':s.setorg(e,s.ox);s.wr(e,s.x);return
        elif k=='STY':s.setorg(e,s.oy);s.wr(e,s.y);return
        elif k=='JMP':s.pc=e;return
        elif k=='JSR':
            q=s.pc-1;s.push(q>>8);s.push(q&255);s.pc=e;s.cyc+=2;return
        elif k=='RTS':
            lo,ol=s.popo();hi,oh=s.popo();t=(lo|hi<<8)+1&0xFFFF;s.pc=t;s.cyc+=4
            if t>=0x8000 and (ol!=NONE or oh!=NONE):s.use(ol,oh,t,-1,pc)
            return
        elif k=='RTI':s.setP(s.pop());s.pc=s.pop()|s.pop()<<8;s.cyc+=4;return
        elif k in('CMP','CPX','CPY'):
            q=(s.a if k=='CMP' else s.x if k=='CPX' else s.y)-r(e);s.c=int(q>=0);v=q&255
        elif k in('ADC','SBC'):
            a0=s.a;q=r(e)^(255 if k=='SBC' else 0);t=s.a+q+s.c;s.ov=int(((s.a^t)&(q^t)&128)!=0);s.c=t>>8;v=s.a=t&255
            if v!=a0 or m!='imm':s.oa=NONE              # only ADC #0 / SBC #0 (carry into a high byte) keeps it: A + a
                                                        # pointer's zero low byte would pass A's origin on as the pointer's
        elif k in('AND','ORA','EOR'):
            a0=s.a;v=s.a=(a0&r(e)) if k=='AND' else (a0|r(e)) if k=='ORA' else (a0^r(e))
            if v!=a0 or m!='imm':s.oa=NONE
        elif k in('INC','DEC'):v=r(e)+(1 if k=='INC' else -1)&255;s.setorg(e,NONE);s.wr(e,v);s.cyc+=2
        elif k in('ASL','LSR','ROL','ROR'):
            q=s.a if m=='acc' else r(e);c=s.c
            if k in('ASL','ROL'):s.c=q>>7;v=(q<<1|(c if k=='ROL' else 0))&255
            else:s.c=q&1;v=q>>1|(c<<7 if k=='ROR' else 0)
            if m=='acc':
                s.a=v
                if v!=q:s.oa=NONE
            else:
                if v!=q:s.setorg(e,NONE)
                s.wr(e,v);s.cyc+=2
        elif k in('INX','DEX'):v=s.x=s.x+(1 if k=='INX' else -1)&255;s.ox=NONE
        elif k in('INY','DEY'):v=s.y=s.y+(1 if k=='INY' else -1)&255;s.oy=NONE
        elif k=='TAX':v=s.x=s.a;s.ox=s.oa
        elif k=='TAY':v=s.y=s.a;s.oy=s.oa
        elif k=='TXA':v=s.a=s.x;s.oa=s.ox
        elif k=='TYA':v=s.a=s.y;s.oa=s.oy
        elif k=='TSX':v=s.x=s.sp;s.ox=NONE
        elif k=='TXS':s.sp=s.x;return
        elif k=='PHA':s.push(s.a,s.oa);return
        elif k=='PLA':v,s.oa=s.popo();s.a=v
        elif k=='PHP':s.push(s.P(1));return
        elif k=='PLP':s.setP(s.pop());return
        elif k=='BIT':q=r(e);s.z=int(not q&s.a);s.n=q>>7;s.ov=q>>6&1;return
        elif k[0:2] in('CL','SE'):
            setattr(s,{'C':'c','I':'i','D':'d','V':'ov'}[k[2]],int(k[0]=='S'));return
        elif k=='NOP':return
        else:raise RuntimeError('BRK at %02X:%04X'%(s.b,pc))
        s.z=int(v==0);s.n=v>>7

def merge(out,t):
    d=json.load(open(out)) if os.path.exists(out) else {'v':2,'full':[],'partial':[],'runs':[]}
    F=collections.Counter({tuple(x[:7]):x[7] for x in d['full']})
    for (ol,oh,dl,tb,tg),c in t.full.items():F[(ol>>16,ol&0xFFFF,oh>>16,oh&0xFFFF,dl,tb,tg)]+=c
    P=collections.Counter();S={}
    for x in d['partial']:k=json.dumps(x[0]);P[k]+=x[2];S[k]=x[1]
    for (ol,oh,dl,pb,pc),c in t.part.items():
        k=json.dumps([None if ol==NONE else [ol>>16,ol&0xFFFF],None if oh==NONE else [oh>>16,oh&0xFFFF],dl,pb,pc])
        P[k]+=c;S.setdefault(k,list(t.psample[(ol,oh,dl,pb,pc)]))
    d['full']=[list(k)+[c] for k,c in sorted(F.items())]
    d['partial']=[[json.loads(k),S[k],c] for k,c in sorted(P.items())]
    return d

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser();ap.add_argument('out');ap.add_argument('states',nargs='+');ap.add_argument('--frames',type=int,default=3000);o=ap.parse_args()
    import autoplay as AP
    class E:
        def __init__(s):s.n=Tracer();s.R=s.n.ram;s.W=s.n.wram
        def frame(s,k=()):s.n.keys=sum(AP.NAMES[x] for x in k);s.n.frame()
        def shot(s,f):s.n.shot(f)
    for st in o.states:
        e=E();B=AP.Bot(e,[],os.devnull,True);B.say=lambda *a:None
        if st.startswith('keys:'):                         # keys:FILE = a recording from shift_test.py (hash<TAB>keys per frame)
            f0=0
            try:
                for l in open(st[5:]):
                    if B.f>=o.frames:break
                    k=l.rstrip('\n').split('\t')[1];B.frames(1,k.split() if k else [])
            except Exception as x:pass
            d=merge(o.out,e.n);d['runs'].append([st,B.f,len(e.n.cover),''])
            json.dump(d,open(o.out+'.tmp','w'));os.replace(o.out+'.tmp',o.out);print('%s: %d frames, %d pairs'%(st,B.f,len(e.n.full)));continue
        if st=='poweron':                                  # the title screen and New Game, as autoplay.py starts
            f0=0
            for f in range(1400):B.frames(1,['start'] if 300<=f<306 or 780<=f<786 else ['A'] if f>=400 and (f-400)%60<5 and f<1180 else [])
        else:e.n.load(open(st,'rb').read());B.unmeta(json.load(open(st[:-4]+'.json')));f0=B.f
        err=''
        try:
            while B.f<f0+o.frames:B.step()
        except Exception as x:err='%s: %s'%(type(x).__name__,x)
        d=merge(o.out,e.n)
        d['runs'].append([st,B.f-f0,len(e.n.cover),err])
        json.dump(d,open(o.out+'.tmp','w'));os.replace(o.out+'.tmp',o.out)
        print('%s: %d frames, %d instrs, %d pairs, %d partial %s'%(st,B.f-f0,len(e.n.cover),len(e.n.full),len(e.n.part),err),flush=True)
