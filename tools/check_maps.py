"""check_maps.py [maps hex,comma]  each map screen: place the player there in Nestopia, compare the screenshot with decode_maps. Writes out/check_maps.log"""
import sys,os,collections
sys.path.append('tools')
from multiprocessing import Pool
import decode_maps as D
def shot(n):
    import struct
    d,w,h,p=n.img;return [[struct.unpack_from('<I',d,y*p+x*4)[0]&0xFFFFFF for x in range(w)] if n.fmt==1 else [struct.unpack_from('<H',d,y*p+x*2)[0] for x in range(w)] for y in range(h)]
def job(a):
    m,k,save=a
    try:
        import late_game as L
        r=L.Run(L.make(m,0x80,0x80,k))
        if r.R[0x89]!=m: return m,k,'map %02X'%r.R[0x89]
        M=D.Map(m);im=M.draw(k).load();S=shot(r.n);H=len(S);W=len(S[0]);oy=(240-H)//2
        best=None;nt=M.tiles(k)[0]
        for dy in range(-1,2):
          pairs=collections.Counter()
          for y in range(4,H-4):
            if not 0<=y+oy+dy<240: continue
            for x in range(W):
              if not(M.anim and 0<=(y+oy+dy)<240 and nt[(y+oy+dy)//8*32+x//8]<4) : pairs[(S[y][x],im[x,y+oy+dy])]+=1
          to={}
          for (e,c),n in pairs.most_common(): to.setdefault(e,c)
          bad=sum(n for (e,c),n in pairs.items() if to[e]!=c);t=sum(pairs.values())
          if best is None or bad<best[0]: best=(bad,t,dy)
        if save: r.shot('chk_%02X_%02X'%(m,k))
        return m,k,'%.2f%% differ dy %d scr %02X size %dx%d colours %d'%(100*best[0]/best[1],best[2],r.R[0x17],W,H,len(to)),
    except Exception as e: return m,k,'ERR %r'%e
if __name__=='__main__':
    sel=[int(x,16) for x in sys.argv[1].split(',')] if len(sys.argv)>1 else range(D.NMAPS)
    J=[(m,k,len(sys.argv)>1) for m in sel for M in [D.Map(m)] for k in ([M.room] if M.count>=2 else range(0,256,5) if M.world else range(M.w*M.ht))]
    f=open('out/check_maps.log','w')
    with Pool(os.cpu_count(),maxtasksperchild=1) as p:
        for x in p.imap(job,J,1): print('%02X %02X'%x[:2],x[2],file=f,flush=True)
    print(len(J),'screens')
