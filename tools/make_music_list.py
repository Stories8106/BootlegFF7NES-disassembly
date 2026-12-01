"""make_music_list.py [LOOPS.txt]   docs/MUSIC.txt: every song, how long one pass lasts, where it plays; every sound
effect, its length and what plays it (lengths from tools/sound.py run_fx).
LOOPS.txt is the output of `python3 tools/sound.py all --wav out/music > out/music/loops.txt` (default path)."""
import sys,os,re,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank
import decode_music as D
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
src=sys.argv[1] if len(sys.argv)>1 else os.path.join(ROOT,'out/music/loops.txt')
LEN={};NOTE={}
for l in open(src):
    m=re.match(r'song +(\d+): restarts every ([\d.]+) s',l)
    if m: LEN[int(m.group(1))]=float(m.group(2));continue
    m=re.match(r'song +(\d+): (.*)',l)
    if m: NOTE[int(m.group(1))]=m.group(2).strip()
b0=bank(0);MAPS=collections.defaultdict(list)
for m in range(166): MAPS[b0[0xE146-0x8000+m]].append(m)
USE={1:'title screen',3:'world map; again when you get off a chocobo',6:'random battles',7:'story battles',8:'battle won',
11:'riding a chocobo (likely)',20:'also started by a story trigger',
22:'also started by a story trigger',26:'also started by a story trigger',30:'also started by a story trigger'}
SAME={29:23,30:5}
def mapranges(L):
    out=[];i=0
    while i<len(L):
        j=i
        while j+1<len(L) and L[j+1]==L[j]+1: j+=1
        out.append('%02X'%L[i] if i==j else '%02X-%02X'%(L[i],L[j]));i=j+1
    return ', '.join(out)
L=['FF7 DEMAKE V1.40 (NES) - MUSIC AND SOUND EFFECTS','================================================','',
'The game has 31 song numbers and 45 sound effects. Songs 29 and 30 are the',
'same music as 23 and 5. Every song plays from the top again when its first',
'part ends. "Maps" are the game\'s map numbers (hex); the world map is 00.',
'Recordings, made by running the game\'s own sound code (checked against',
'the Nestopia emulator channel by channel: same notes, timing and volume):',
'  python3 tools/sound.py all --wav out/music     one pass of each song',
'  python3 tools/sound.py --sfx all --wav out/sfx  each effect, and all of',
'                                                  them in all_effects.wav','',
'SONGS','-----','',
'Song  Length  Plays in','----  ------  '+'-'*58]
import textwrap
for s in range(D.NSONG):
    t='%d:%02d'%divmod(round(LEN[s]),60) if s in LEN else '  -  '
    parts=[]
    if s in SAME: parts.append('same music as song %d'%SAME[s])
    if s in USE: parts.append(USE[s])
    if MAPS.get(s): parts.append(('map ' if len(MAPS[s])==1 else 'maps ')+mapranges(MAPS[s]))
    if s not in LEN and s in NOTE: parts.append('keeps looping inside the song; no full restart within 5 minutes')
    w=textwrap.wrap('; '.join(parts) or 'no caller found',58)
    L.append('%4d  %6s  %s'%(s,t,w[0]))
    for x in w[1:]: L.append(' '*14+x)
L+=['','Lengths are one pass at the game\'s speed (60 frames a second).','',
'SOUND EFFECTS','-------------','',
'An effect borrows one or more of the four sound channels from the music',
'for a moment, then hands them back.','',
'Effect  Length  Played by','------  ------  '+'-'*56]
import sound
FX={0:'battle: an attack hits',17:'battle: escaping, by Run or with a Smoke (read from the code)',24:'shop: buying or selling',
32:'level up, three times: after battle, on the weapon level-up screen, and one other menu screen (not identified)',29:'entering a map that shows a location message',
14:'Fire spells, yours and enemies\'',18:'Water spells, yours and enemies\'',16:'Bolt spells, yours and enemies\'',41:'Wind spells, yours and enemies\'',6:'Earth spells, yours and enemies\'',19:'Light spells, yours and enemies\'',7:'Ice spells, yours and enemies\''}
for e in range(45):
    fr=len(sound.run_fx(e))-11
    w=textwrap.wrap(FX.get(e,'-'),56)
    L.append('%6d  %5.2fs  %s'%(e,fr/60,w[0]))
    for x in w[1:]: L.append(' '*16+x)
L+=['','A dash: nothing in the game plays it (33 of the 45). Every spell uses the',
'same animation, which asks for its element\'s sound, so spells only use',
'the seven element effects. Using an item in battle makes no sound.']
bad=[l for l in L if len(l)>76]
assert not bad,bad
os.makedirs(os.path.join(ROOT,'docs'),exist_ok=True)
open(os.path.join(ROOT,'docs/MUSIC.txt'),'w').write('\n'.join(L)+'\n');print(len(L),'lines')
