"""check_nestopia_smoke.py [ROM]   load the game in the Nestopia core (default path, see nestopia.py), run to the title
screen and press Start, and save out/nst_smoke_title.png and out/nst_smoke_start.png. Default ROM: FF7_ROM or rom/ff7_demake.nes."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from nestopia import Nestopia
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
rom=sys.argv[1] if len(sys.argv)>1 else os.environ.get('FF7_ROM',os.path.join(ROOT,'rom/ff7_demake.nes'))
n=Nestopia(rom);n.frame(240);os.makedirs(os.path.join(ROOT,'out'),exist_ok=True);n.shot(os.path.join(ROOT,'out/nst_smoke_title.png'))
n.frame(6,['start']);n.frame(120);n.shot(os.path.join(ROOT,'out/nst_smoke_start.png'));print('ok',rom)
