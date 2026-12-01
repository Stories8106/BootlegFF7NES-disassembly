"""Scriptable NES core (mapper 163 only; approximate: 2 cycles+ per instr, frame-level PPU).
python3 tools/emu --frames N [--keys F:BTN:LEN,...] [--shot F:FILE.png ...] [--switches] [--calls FILE]
BTN bits: A1 B2 Sel4 Sta8 U10 D20 L40 R80 (hex)"""
import sys,os,argparse,zlib,struct,collections
sys.path.insert(0,os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from rom import PRG,label; from instruction_set import OPS,LEN
OPS=dict(OPS)                                      # + the unofficial NOPs real 6502s run: the demake's own patch at 04:E9DD
for _o,_m in [(0x04,'zp'),(0x44,'zp'),(0x64,'zp'),(0x0C,'abs'),(0x80,'imm'),(0x82,'imm'),(0x89,'imm'),(0xC2,'imm'),(0xE2,'imm')]+\
             [(o,'zpx') for o in (0x14,0x34,0x54,0x74,0xD4,0xF4)]+[(o,'imp') for o in (0x1A,0x3A,0x5A,0x7A,0xDA,0xFA)]+\
             [(o,'abx') for o in (0x1C,0x3C,0x5C,0x7C,0xDC,0xFC)]:   # (EA EA 64 = NOP NOP NOP-zp, which also swallows its INY)
    OPS.setdefault(_o,('NOP',_m))
PAL=[int(x,16) for x in "626262 001FB2 2404C8 5200B2 730076 800024 730B00 522800 244400 005700 005C00 005324 003C76 000000 000000 000000 ABABAB 0D57FF 4B30FF 8A13FF BC08D6 D21269 C72E00 9D5400 607B00 209800 00A300 009942 007DB4 000000 000000 000000 FFFFFF 53AEFF 9085FF D365FF FF57FF FF5DCF FF7757 FA9E00 BDC700 7AE700 43F611 26EF7E 2CD5F6 4E4E4E 000000 000000 FFFFFF B6E1FF CED1FF E9C3FF FFBCFF FFBDF4 FFC6C3 FFD59A E9E681 CEF481 B6FB9A A9FAC3 A9F0F4 B8B8B8 000000 000000".split()]
class NES:
    def __init__(s):
        s.ram=bytearray(0x800); s.wram=bytearray(0x2000); s.chr=bytearray(0x2000); s.nt=bytearray(0x800); s.pal=bytearray(32); s.oam=bytearray(256)
        s.lo=0xF; s.hi=0; s.ctrl=s.mask=s.stat=s.oama=0; s.v=s.t=0; s.w=0; s.fx=0; s.buf=0
        s.keys=0; s.sh=0; s.strobe=0; s.sx=s.sy=0; s.sw=collections.Counter(); s.calls=collections.Counter(); s.cover=set()
        s.a=s.x=s.y=0; s.sp=0xFD; s.n=s.z=s.c=s.ov=s.d=0; s.i=1; s.cyc=0; s.trace=0; s.setb(); s.pc=s.r(0xFFFC)|s.r(0xFFFD)<<8
    def setb(s): s.b=((s.hi&3)<<4)|(s.lo&15); s.off=s.b*0x8000-0x8000
    def nti(s,a): return a&0x7FF   # iNES flag: vertical mirroring
    def pr(s,a):
        a&=0x3FFF
        if a<0x2000:return s.chr[a]
        if a<0x3F00:return s.nt[s.nti(a)]
        return s.pal[a&15 if a&3==0 else a&31]
    def pw(s,a,v):
        a&=0x3FFF
        if a<0x2000:s.chr[a]=v
        elif a<0x3F00:s.nt[s.nti(a)]=v
        else:s.pal[a&15 if a&3==0 else a&31]=v&63
    def r(s,a):
        if a>=0x8000:return PRG[s.off+a]
        if a<0x2000:return s.ram[a&0x7FF]
        if a>=0x6000:return s.wram[a-0x6000]
        if a<0x4000:
            a&=7
            if a==2: v=s.stat; s.stat&=0x7F; s.w=0; return v
            if a==4:return s.oam[s.oama]
            if a==7:
                v=s.buf; s.buf=s.pr(s.v)
                if s.v&0x3FFF>=0x3F00:v=s.pr(s.v); 
                s.v+=32 if s.ctrl&4 else 1; return v
            return 0
        if a==0x4016:
            v=s.sh&1; s.sh=s.sh>>1|0x80; return v|0x40
        if a in(0x5100,0x5500): return 4
        return 0
    def wr(s,a,v):
        if a<0x2000:s.ram[a&0x7FF]=v
        elif 0x6000<=a<0x8000:s.wram[a-0x6000]=v
        elif a<0x4000:
            a&=7
            if a==0:
                s.ctrl=v; s.t=s.t&0xF3FF|(v&3)<<10
            elif a==1:s.mask=v
            elif a==3:s.oama=v
            elif a==4:s.oam[s.oama]=v;s.oama=s.oama+1&255
            elif a==5:
                if s.w==0:s.sx=v;s.t=s.t&0x7FE0|v>>3
                else:s.sy=v;s.t=s.t&0x0C1F|(v&7)<<12|(v&0xF8)<<2
                s.w^=1
            elif a==6:
                if s.w==0:s.t=s.t&255|(v&63)<<8
                else:s.t=s.t&0xFF00|v;s.v=s.t
                s.w^=1
            elif a==7:s.pw(s.v,v);s.v+=32 if s.ctrl&4 else 1
        elif a==0x4014:
            for i in range(256):s.oam[s.oama+i&255]=s.r(v<<8|i)
            s.cyc+=513
        elif a==0x4016:
            if v&1 or s.strobe:s.sh=s.keys
            s.strobe=v&1
        elif 0x5000<=a<0x6000:
            g=a&0x7300; o=s.b
            if g==0x5000:s.lo=v
            elif g==0x5200:s.hi=v
            s.setb()
            if s.b!=o:s.sw[(o,s.b)]+=1
    def load(s,data):
        """load a Nestopia save state (tools/nestopia.py save(): NST chunks). Only what this core models: CPU registers, RAM,
        WRAM, CHR-RAM, nametables, palette, OAM, PPU control/mask/status/scroll, the PRG bank. APU state is dropped"""
        import struct as S
        def chunks(b):
            i=0;out={}
            while i+8<=len(b):
                n=S.unpack('<I',b[i+4:i+8])[0];out.setdefault(b[i:i+3].decode('latin-1'),b[i+8:i+8+n]);i+=8+n
            return out
        def raw(b):return zlib.decompress(b[1:]) if b[0]==1 else b[1:]
        top=chunks(bytes(data[8:]));cpu=chunks(top['CPU']);ppu=chunks(top['PPU']);mpr=chunks(chunks(top['IMG'])['MPR'])
        r=cpu['REG'];s.pc=r[0]|r[1]<<8;s.sp,s.a,s.x,s.y=r[2],r[3],r[4],r[5];s.setP(r[6])
        s.ram[:]=raw(cpu['RAM']);s.wram[:]=raw(mpr['WRM']);s.chr[:]=raw(mpr['VRM']);s.nt[:]=raw(ppu['NMT']);s.pal[:]=raw(ppu['PAL'])[:32];s.oam[:]=raw(ppu['OAM'])[:256]
        g=ppu['REG'];s.ctrl,s.mask,s.stat,s.oama=g[0],g[1],g[2],g[3];s.v=g[4]|g[5]<<8;s.t=g[6]|g[7]<<8;s.fx=g[8]&7;s.w=g[8]>>3&1;s.buf=g[10]
        s.sx=(s.t&31)<<3|s.fx;s.sy=(s.t>>5&31)<<3|s.t>>12&7
        k=chunks(mpr['PRG'])['BNK'];b=(k[1]|k[2]<<8)>>2          # 4 x (type, 8 KB page u16)
        s.lo=s.lo&0xF0|b&15;s.hi=b>>4;s.setb();s.cyc=0
    def push(s,v):s.ram[0x100|s.sp]=v;s.sp=s.sp-1&255
    def pop(s):s.sp=s.sp+1&255;return s.ram[0x100|s.sp]
    def P(s,b):return s.n<<7|s.ov<<6|32|b<<4|s.d<<3|s.i<<2|s.z<<1|s.c
    def setP(s,v):s.n=v>>7;s.ov=v>>6&1;s.d=v>>3&1;s.i=v>>2&1;s.z=v>>1&1;s.c=v&1
    def nmi(s):
        s.push(s.pc>>8);s.push(s.pc&255);s.push(s.P(0));s.i=1;s.pc=s.r(0xFFFA)|s.r(0xFFFB)<<8;s.cyc+=7
    def step(s):
        pc=s.pc;r=s.r;op=r(pc)
        if op not in OPS:raise RuntimeError('illegal %02X at %02X:%04X'%(op,s.b,pc))
        n,m=OPS[op];L=LEN[m];s.pc=pc+L&0xFFFF;s.cyc+=L+1
        if pc>=0x8000:s.cover.add((s.b,pc))
        if s.trace:s.trace-=1;print('%02X:%04X %s A%02X X%02X Y%02X'%(s.b,pc,n,s.a,s.x,s.y))
        e=None
        if m=='imm':e=pc+1
        elif m=='zp':e=r(pc+1)
        elif m=='zpx':e=r(pc+1)+s.x&255
        elif m=='zpy':e=r(pc+1)+s.y&255
        elif m=='abs':e=r(pc+1)|r(pc+2)<<8
        elif m=='abx':e=(r(pc+1)|r(pc+2)<<8)+s.x&0xFFFF;s.cyc+=1
        elif m=='aby':e=(r(pc+1)|r(pc+2)<<8)+s.y&0xFFFF;s.cyc+=1
        elif m=='izx':q=r(pc+1)+s.x&255;e=r(q)|r(q+1&255)<<8;s.cyc+=2
        elif m=='izy':q=r(pc+1);e=(r(q)|r(q+1&255)<<8)+s.y&0xFFFF;s.cyc+=3
        elif m=='ind':q=r(pc+1)|r(pc+2)<<8;e=r(q)|r(q&0xFF00|q+1&255)<<8
        elif m=='rel':
            q=r(pc+1);e=pc+2+(q-256 if q>127 else q)&0xFFFF
            f={'BCC':not s.c,'BCS':s.c,'BEQ':s.z,'BNE':not s.z,'BMI':s.n,'BPL':not s.n,'BVC':not s.ov,'BVS':s.ov}[n]
            if f:s.pc=e;s.cyc+=1
            return
        k=n
        v=None
        if k in('LDA','LDX','LDY'):
            v=r(e);setattr(s,k[2].lower(),v)
        elif k=='STA':s.wr(e,s.a);return
        elif k=='STX':s.wr(e,s.x);return
        elif k=='STY':s.wr(e,s.y);return
        elif k=='JMP':s.pc=e;return
        elif k=='JSR':
            q=s.pc-1;s.push(q>>8);s.push(q&255);s.pc=e;s.cyc+=2;s.calls[(s.b if e>=0x8000 else -1,e)]+=1;return
        elif k=='RTS':s.pc=(s.pop()|s.pop()<<8)+1&0xFFFF;s.cyc+=4;return
        elif k=='RTI':s.setP(s.pop());s.pc=s.pop()|s.pop()<<8;s.cyc+=4;return
        elif k in('CMP','CPX','CPY'):
            q=(s.a if k=='CMP' else s.x if k=='CPX' else s.y)-r(e);s.c=int(q>=0);v=q&255
        elif k in('ADC','SBC'):
            q=r(e)^(255 if k=='SBC' else 0);t=s.a+q+s.c;s.ov=int(((s.a^t)&(q^t)&128)!=0);s.c=t>>8;v=s.a=t&255
        elif k=='AND':v=s.a=s.a&r(e)
        elif k=='ORA':v=s.a=s.a|r(e)
        elif k=='EOR':v=s.a=s.a^r(e)
        elif k in('INC','DEC'):v=r(e)+(1 if k=='INC' else -1)&255;s.wr(e,v);s.cyc+=2
        elif k in('ASL','LSR','ROL','ROR'):
            q=s.a if m=='acc' else r(e);c=s.c
            if k in('ASL','ROL'):s.c=q>>7;v=(q<<1|(c if k=='ROL' else 0))&255
            else:s.c=q&1;v=q>>1|(c<<7 if k=='ROR' else 0)
            if m=='acc':s.a=v
            else:s.wr(e,v);s.cyc+=2
        elif k in('INX','DEX'):v=s.x=s.x+(1 if k=='INX' else -1)&255
        elif k in('INY','DEY'):v=s.y=s.y+(1 if k=='INY' else -1)&255
        elif k=='TAX':v=s.x=s.a
        elif k=='TAY':v=s.y=s.a
        elif k=='TXA':v=s.a=s.x
        elif k=='TYA':v=s.a=s.y
        elif k=='TSX':v=s.x=s.sp
        elif k=='TXS':s.sp=s.x;return
        elif k=='PHA':s.push(s.a);return
        elif k=='PLA':v=s.a=s.pop()
        elif k=='PHP':s.push(s.P(1));return
        elif k=='PLP':s.setP(s.pop());return
        elif k=='BIT':q=r(e);s.z=int(not q&s.a);s.n=q>>7;s.ov=q>>6&1;return
        elif k[0:2] in('CL','SE'):
            setattr(s,{'C':'c','I':'i','D':'d','V':'ov'}[k[2]],int(k[0]=='S'));return
        elif k=='NOP':return
        else:raise RuntimeError('BRK at %02X:%04X'%(s.b,pc))
        s.z=int(v==0);s.n=v>>7
    def frame(s):
        # vblank first, then visible, so shot() samples state at end of visible area
        end=s.cyc+2270; s.stat=(s.stat|0x80)&~0x40
        if s.ctrl&0x80:s.nmi()
        while s.cyc<end:s.step()
        s.stat&=0x1F; end+=27510; hit=s.cyc+3500
        while s.cyc<end:
            s.step()
            if hit and s.cyc>=hit:hit=0;s.stat|=0x40 if s.mask&0x18==0x18 else 0
    def shot(s,fn):
        px=[[s.pal[0]]*256 for _ in range(240)];op=[[0]*256 for _ in range(240)]
        auto=s.lo&0x80; base0=0x1000 if s.ctrl&0x10 else 0
        if s.mask&8:
            for y in range(240):
                Y=y+s.sy+(240 if s.ctrl&2 else 0)
                for x in range(256):
                    X=x+s.sx+(256 if s.ctrl&1 else 0);X&=511;Yy=Y%480
                    nb=0x2000+(0x400 if X>255 else 0)+(0x800 if Yy>=240 else 0);tx=(X&255)>>3;ty=(Yy%240)>>3
                    t=s.pr(nb+ty*32+tx);base=(0x1000 if y>=128 else 0) if auto else base0
                    a=base+t*16+(Yy&7);sh=7-(X&7);c=s.chr[a]>>sh&1|(s.chr[a+8]>>sh&1)<<1
                    if c:
                        at=s.pr(nb+0x3C0+(ty>>2)*8+(tx>>2))>>((ty&2)*2+(tx&2))&3;px[y][x]=s.pal[at*4+c];op[y][x]=1
        if s.mask&16:
            H=16 if s.ctrl&32 else 8
            for i in range(63,-1,-1):
                oy,t,f,ox=s.oam[i*4:i*4+4];oy+=1
                for j in range(H):
                    y=oy+j
                    if y>=240:break
                    q=H-1-j if f&128 else j
                    tt=((t&1)*0x1000+(t&0xFE)*16+(q&8)*2+(q&7)) if H==16 else (0x1000 if s.ctrl&8 else 0)+t*16+q
                    for k in range(8):
                        if ox+k>255:break
                        sh=k if f&64 else 7-k;c=s.chr[tt]>>sh&1|(s.chr[tt+8]>>sh&1)<<1
                        if c and not(f&32 and op[y][ox+k]):px[y][ox+k]=s.pal[16+(f&3)*4+c]
        raw=b''.join(b'\0'+b''.join(PAL[c].to_bytes(3,'big') for c in l) for l in px)
        ch=lambda t,d:struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d))
        open(fn,'wb').write(b'\x89PNG\r\n\x1a\n'+ch(b'IHDR',struct.pack('>IIBBBBB',256,240,8,2,0,0,0))+ch(b'IDAT',zlib.compress(raw))+ch(b'IEND',b''))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--frames',type=int,default=60);p.add_argument('--keys',default='');p.add_argument('--shot',nargs='*',default=[]);p.add_argument('--switches',action='store_true');p.add_argument('--calls');p.add_argument('--trace',type=int,default=0);a=p.parse_args()
    n=NES();n.trace=a.trace;ks=[(int(f),int(b,16),int(l)) for f,b,l in (k.split(':') for k in a.keys.split(',') if k)]
    sh=dict((int(x.split(':')[0]),x.split(':')[1]) for x in a.shot)
    for f in range(a.frames):
        n.keys=0
        for F,B,L in ks:
            if F<=f<F+L:n.keys|=B
        n.frame()
        if f in sh:n.shot(sh[f]);print('frame',f,'%02X:%04X'%(n.b,n.pc),'mask %02X ctrl %02X lo %02X'%(n.mask,n.ctrl,n.lo))
    cb=collections.Counter(b for b,_ in n.cover);print('code coverage (instrs) per bank:',{'%02X'%k:v for k,v in sorted(cb.items())})
    if a.switches:
        for (x,y),c in n.sw.most_common(30):print('bank %02X->%02X x%d'%(x,y,c))
    if a.calls:open(a.calls,'w').write(''.join('%02X:%04X %d\n'%(b&255,e,c) for (b,e),c in sorted(n.calls.items())))
