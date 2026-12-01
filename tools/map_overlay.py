"""map_overlay.py [--map HEX] [--out DIR]   draw collision (red blocked, blue water/boat 4-5, yellow 2/3/6, purple 7+), doors D->map, shops S, inn I, talk/pickup actors T/P on the map"""
import sys,argparse,os
from PIL import Image,ImageDraw
import decode_maps as M,decode_objects as O
P=O.maps()
def label(t): return {1:'S',2:'I'}.get(t)
def things(m,mp):
    """-> list of (kind, text, x, y): pixel positions in whole-map coordinates; doors outside the map are script-only (op 05 uses their index)"""
    out=[];acts=mp.npcs()
    for i,r in enumerate(O.recs(P[m])):
        t=r[0]&15;x,y=r[6]|r[7]<<8,r[8]|r[9]<<8
        if not any(r): continue
        if t==0: out.append(('D','%02X'%r[1],x,y,i,r))
        elif t in(1,2): out.append(('SI'[t-1],'',x,y,i,r))
        elif t in(3,15):
            k=r[6]
            a=acts[k] if k<len(acts) else None          # 00:EF24: actor index = r[6]
            if a: out.append(('T' if t==3 else 'P','',a[4]|a[5]<<8,a[6]|a[7]<<8,i,r))
            else: out.append(('T?' if t==3 else 'P?','',0xFFFF,0xFFFF,i,r))
    return out
COL={0:(255,0,0),4:(0,80,255),5:(0,160,255),2:(255,255,0),3:(255,160,0),6:(255,255,128)}
def draw(m):
    mp=M.Map(m);im=mp.image().convert('RGB');ov=Image.new('RGBA',im.size,(0,0,0,0));d=ImageDraw.Draw(ov);oy=240*mp.room if mp.count>=2 else 0
    for ty in range(im.height//16):
        for tx in range(im.width//16):
            v=mp.kind(tx,ty+oy//16)
            if v!=1: d.rectangle((tx*16,ty*16,tx*16+15,ty*16+15),fill=COL.get(v,(255,0,255))+(90,))
    for k,s,x,y,i,r in things(m,mp):
        y-=oy
        if not(0<=x<im.width and 0<=y<im.height): continue
        d.rectangle((x,y,x+15,y+15),outline=(255,255,255,255),fill={'D':(0,160,0,255),'S':(160,0,160,255),'I':(0,0,160,255)}.get(k,(90,90,90,255)));d.text((x+1,y+2),s or k,fill=(255,255,255,255))
    return Image.alpha_composite(im.convert('RGBA'),ov).convert('RGB')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--map');p.add_argument('--out',default='out/overlay');o=p.parse_args();os.makedirs(o.out,exist_ok=True)
    for m in ([int(x,16) for x in o.map.split(',')] if o.map else range(M.NMAPS)): draw(m).save('%s/map_%02X.png'%(o.out,m))
