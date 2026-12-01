"""Real save + Continue on an animated map (17, sewer): warp in by door, menu Save, power-cycle, Continue, compare the tile buffer 0500 and the screen.
   argument 'fix' uses 00:F574 = 01 (the door path, 02:A4CA, always reads bank 1)"""
import sys,os,tempfile
sys.path.append('tools')
import rom
fix=len(sys.argv)>1 and sys.argv[1]=='fix'
d=bytearray(rom.DATA)
if fix: assert d[16+0x7573:16+0x7575]==b'\xa9\x0f';d[16+0x7574]=1
t=tempfile.NamedTemporaryFile(suffix='.nes',delete=False);t.write(d);t.close();rom.DATA=bytes(d)
sys.argv=['x','90 17 10 26 00 00 60 00 20 00','','','out/sv_']
exec(open('tools/check_event17_map.py').read())
def tap(k,w=40): n.frame(5,[k]);n.frame(w)
good=bytes(R[0x500:0x600]);tap('start',90)
for _ in range(5): tap('down',15)
n.shot('out/sv_menu.png');tap('A',400);n.shot('out/sv_saved.png')
sav=bytes(W[:8192])
import late_game as L
L.ROM=t.name;pid=os.fork()
if pid==0:
    r=L.Run(sav);r.go(120);print(r.st(),flush=True);b=bytes(r.R[0x500:0x600]);print('buffer equal to door entry:',b==good,flush=True);r.shot('sv_continue'+('_fix' if fix else ''));os._exit(0)
os.waitpid(pid,0);os.unlink(t.name)
