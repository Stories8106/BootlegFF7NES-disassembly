"""check_vibrato_audible.py   after check_vibrato_fix.py (uses its out/vib_orig.pkl, out/vib_fixed.pkl): feed both ROMs'
APU writes to the APU model (check_audio.states) and list every frame where what the speaker gets differs - a channel
sounding in one and not the other, or at a different pitch / volume - with the pitches on both sides."""
import sys,os,pickle,collections,math
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T)
import check_audio as C
O=pickle.load(open(os.path.join(ROOT,'out/vib_orig.pkl'),'rb'));X=pickle.load(open(os.path.join(ROOT,'out/vib_fixed.pkl'),'rb'))
def nm(hz):
    n=round(12*math.log2(hz/27.5));return 'A A#B C C#D D#E F F#G G#'[2*(n%12):2*(n%12)+2].strip()+str((n+9)//12)
tot=collections.Counter()
for key in O:
    if key[0]!='song': continue
    a,b=C.states(O[key][0]),C.states(X[key][0]);K=collections.Counter()
    for f in range(len(a)):
        for c in range(4):
            p,q=a[f][c],b[f][c]
            if (p[0],p[2])!=(q[0],q[2]) or (p[0] and abs(p[1]-q[1])>1e-6):
                K[(('pulse1','pulse2','triangle','noise')[c],(nm(p[1]) if p[0] else 'silent'),(nm(q[1]) if q[0] else 'silent'))]+=1
    if K: print('song %2d:'%key[1],'; '.join('%s %s -> %s: %d frames'%(k+(v,)) for k,v in sorted(K.items())))
    for k,v in K.items(): tot['%s -> %s'%(k[1],k[2])]+=v
print('total frames by change:',dict(tot) if tot else 'no audible change')
