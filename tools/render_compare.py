"""render_compare.py OUT.png IN...  contact sheet (needs PIL)"""
import sys
from PIL import Image
im=[Image.open(f) for f in sys.argv[2:]];W=3
o=Image.new('RGB',(W*260,(len(im)+W-1)//W*244))
for i,m in enumerate(im):o.paste(m,(i%W*260,i//W*244))
o.save(sys.argv[1])
