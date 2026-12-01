"""map_sheet.py FIRST LAST [scale] -> out/maps_FIRST.png  contact sheet of gfx/maps"""
import sys
from PIL import Image,ImageDraw
a,b=int(sys.argv[1],16),int(sys.argv[2],16);S=(int(sys.argv[3]) if len(sys.argv)>3 else 128)
ims=[]
for m in range(a,b+1):
    im=Image.open('gfx/maps/map_%02X.png'%m);im.thumbnail((S,S*2),Image.LANCZOS);ims.append((m,im))
W=10;rows=[];
for i in range(0,len(ims),W): rows.append(ims[i:i+W])
H=sum(max(i.height for _,i in r)+14 for r in rows);out=Image.new('RGB',(W*(S+4),H),(40,40,40));d=ImageDraw.Draw(out);y=0
for r in rows:
    for j,(m,i) in enumerate(r): d.text((j*(S+4),y),'%02X'%m,fill='white');out.paste(i,(j*(S+4),y+12))
    y+=max(i.height for _,i in r)+14
out.save('out/maps_%02X.png'%a)
