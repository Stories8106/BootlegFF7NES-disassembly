"""Drive a Nestopia libretro core (independent emulator). Set .aud = [] to collect its sound: one bytes object per batch, 16-bit stereo; rate() gives (fps, sample rate). opts sets core options, e.g. {'nestopia_audio_vol_sq2':0} to mute pulse 2. Core: NESTOPIA_CORE, else emulators/nestopia/nestopia_libretro.so (Ubuntu libretro-nestopia 1.53.2, git-ignored). Buttons use the game's bits: A80 B40 Sel20 Sta10 U8 D4 L2 R1 -> names here."""
import ctypes as C,os,zlib,struct
BT={'B':0,'sel':2,'start':3,'up':4,'down':5,'left':6,'right':7,'A':8}
class Info(C.Structure): _fields_=[('path',C.c_char_p),('data',C.c_void_p),('size',C.c_size_t),('meta',C.c_char_p)]
ENV=C.CFUNCTYPE(C.c_bool,C.c_uint,C.c_void_p);VID=C.CFUNCTYPE(None,C.c_void_p,C.c_uint,C.c_uint,C.c_size_t)
AUD=C.CFUNCTYPE(None,C.c_int16,C.c_int16);AUB=C.CFUNCTYPE(C.c_size_t,C.c_void_p,C.c_size_t);POL=C.CFUNCTYPE(None);INP=C.CFUNCTYPE(C.c_int16,C.c_uint,C.c_uint,C.c_uint,C.c_uint)
LOG=C.CFUNCTYPE(None,C.c_int,C.c_char_p)                    # retro_log_printf_t (variadic; the format string is enough here)
DEFAULT_CORE=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'emulators/nestopia/nestopia_libretro.so')
class Nestopia:
    def __init__(s,rom,core=None,opts=None):
        core=core or os.environ.get('NESTOPIA_CORE') or DEFAULT_CORE;s.keys=set();s.fmt=0;s.img=None;s.dir=os.path.dirname(os.path.abspath(core)).encode()
        s.L=L=C.CDLL(core)
        def env(c,d):
            if c==10: s.fmt=C.cast(d,C.POINTER(C.c_int))[0];return True
            if c in(9,31): C.cast(d,C.POINTER(C.c_char_p))[0]=s.dir;return True
            if c==15 and s.opts:
                v=C.cast(d,C.POINTER(C.c_char_p*2))[0];k=v[0].decode()
                if k in s.opts: s._ov=C.c_char_p(str(s.opts[k]).encode());C.cast(d,C.POINTER(C.c_void_p*2))[0][1]=C.cast(s._ov,C.c_void_p).value;return True
            if c==17 and s.opts: C.cast(d,C.POINTER(C.c_bool))[0]=False;return True
            if c==27: C.cast(d,C.POINTER(C.c_void_p))[0]=C.cast(s.logcb,C.c_void_p).value;return True   # GET_LOG_INTERFACE: without it the
            return False                                                       # core calls a NULL log_cb, e.g. on the game's unofficial NOP 64 (04:E9DF, level up)
        def vid(p,w,h,pitch):
            if p: s.img=(C.string_at(p,pitch*h),w,h,pitch)
        def aub(d,n):
            if s.aud is not None: s.aud.append(C.string_at(d,4*n))
            return n
        s.aud=None;s.opts=opts or {};s.log=[]
        s.logcb=LOG(lambda lvl,fmt:s.log.append((lvl,fmt.decode(errors='replace') if fmt else '')))
        s.cb=(ENV(env),VID(vid),AUD(lambda a,b:None),AUB(aub),POL(lambda:None),INP(lambda p,dv,i,k:1 if p==0 and dv==1 and k in s.keys else 0))
        for n,c in zip(('environment','video_refresh','audio_sample','audio_sample_batch','input_poll','input_state'),s.cb): getattr(L,'retro_set_'+n)(c)
        L.retro_init();s.data=open(rom,'rb').read();s.buf=C.create_string_buffer(s.data,len(s.data))
        L.retro_load_game.restype=C.c_bool;L.retro_load_game.argtypes=[C.POINTER(Info)]
        if not L.retro_load_game(C.byref(Info(rom.encode(),C.cast(s.buf,C.c_void_p),len(s.data),None))): raise SystemExit('core refused ROM')
        L.retro_get_memory_data.restype=C.c_void_p;L.retro_get_memory_size.restype=C.c_size_t;L.retro_serialize_size.restype=C.c_size_t
        s.mem={k:(L.retro_get_memory_data(k),L.retro_get_memory_size(k)) for k in(0,2)}
        s.ram=(C.c_uint8*s.mem[2][1]).from_address(s.mem[2][0])
        s.wram=(C.c_uint8*s.mem[0][1]).from_address(s.mem[0][0]) if s.mem[0][0] else None
    def frame(s,n=1,keys=()):
        s.keys={BT[k] for k in keys}
        for _ in range(n): s.L.retro_run()
    def rate(s):
        class AV(C.Structure): _fields_=[('bw',C.c_uint),('bh',C.c_uint),('mw',C.c_uint),('mh',C.c_uint),('ar',C.c_float),('fps',C.c_double),('sr',C.c_double)]
        v=AV();s.L.retro_get_system_av_info(C.byref(v));return v.fps,v.sr
    def save(s):
        n=s.L.retro_serialize_size();b=C.create_string_buffer(n);s.L.retro_serialize(b,C.c_size_t(n));return b
    def load(s,b): s.L.retro_unserialize(b,C.c_size_t(len(b)))
    def shot(s,fn):
        d,w,h,p=s.img;o=b''
        for y in range(h):
            o+=b'\0'
            for x in range(w):
                if s.fmt==1: v=struct.unpack_from('<I',d,y*p+x*4)[0];o+=bytes((v>>16&255,v>>8&255,v&255))
                else: v=struct.unpack_from('<H',d,y*p+x*2)[0];o+=bytes(((v>>11)<<3,(v>>5&63)<<2,(v&31)<<3)) if s.fmt==2 else bytes(((v>>10&31)<<3,(v>>5&31)<<3,(v&31)<<3))
        ch=lambda t,b:struct.pack('>I',len(b))+t+b+struct.pack('>I',zlib.crc32(t+b))
        open(fn,'wb').write(b'\x89PNG\r\n\x1a\n'+ch(b'IHDR',struct.pack('>IIBBBBB',w,h,8,2,0,0,0))+ch(b'IDAT',zlib.compress(o))+ch(b'IEND',b''))
