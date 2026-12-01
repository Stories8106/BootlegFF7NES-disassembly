"""make_catalog.py   -> web/catalog.html: one page to browse what has been decoded (local use only: it shows game assets).
Data comes from the decoders (maps, objects, encounters, enemies, dialogue, menu text) and docs/ (items, music); images
are the PNGs in gfx/ (decode_maps.py, extract_sprites.py, extract_portraits.py, render_glyphs.py); audio is
out/music and out/sfx (git-ignored: python3 tools/sound.py all --wav out/music; python3 tools/sound.py --sfx all --wav out/sfx).
Not a game: nothing on the page runs or plays the game."""
import sys,os,re,json,html
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);ROOT=os.path.dirname(T_);os.chdir(ROOT)
import decode_maps as M, decode_objects as O, decode_battle as B, decode_dialogue as D, decode_menu_text as MT
from rom import bank
b0=bank(0)
def names(g):
    try: return B.names(g)
    except Exception: return []
EN=names(10);SP=names(7)
clean=lambda t:re.sub(r'\{[0-9A-F]+\}','',t).strip()                  # two-byte icon glyphs
nm=lambda L,i:clean(L[i]) if 0<=i<len(L) and L[i] else '#%d'%i

# ---- maps
songs_of=[b0[0xE146-0x8000+m] for m in range(M.NMAPS)]
objs=O.maps()
def has_battles(m):
    """00:E200 -> D0AC: maps 22-25, 29, 2F and 53+ never; otherwise 00:E20F[map] != 0"""
    if 0x22<=m<0x26 or m in (0x29,0x2F) or m>=0x53: return False
    return b0[0xE20F-0x8000+m]!=0
enc={}
for m in [m for m in range(1,0x56) if has_battles(m)]:
    lo,hi=B.level_range(m);st,n=B.group_range(m)
    enc[m]=dict(levels=[lo,hi],groups=[[nm(EN,e) for e in B.triplet(g)] for g in range(st,st+n)])
maps=[]
for m in range(M.NMAPS):
    q=M.Map(m);ob=[]
    if m<len(objs) and objs[m]:
        ob=[s for s in (O.describe(r) for r in O.recs(objs[m])) if s]
    maps.append(dict(id=m,w=q.w,h=q.ht,song=songs_of[m],objects=ob,enc=enc.get(m)))
# ---- enemies (ids 8-99) and where random battles use them
where={}
for m,e in enc.items():
    for g in e['groups']:
        for n in g: where.setdefault(n,set()).add(m)
enemies=[]
for i in range(8,100):
    s=B.stats(i)
    enemies.append(dict(id=i,name=nm(EN,i),hp=s['hp'],atk=s['atk'],dfn=s['dfn'],mat=s['mat'],mdf=s['mdf'],spd=s['spd'],
        moves=[nm(SP,x) for x in B.moves(i)[1:] if x],maps=sorted(where.get(nm(EN,i),())),img=os.path.exists('gfx/enemies/%02d.png'%i)))
# ---- dialogue
dia=[]
for s in range(16):
    b,t,ps=D.table(s)
    for i,p in enumerate(ps):
        if p is None: continue
        r=D.layout(b,p);dia.append(dict(set=s,id=i,por=r['portrait'],text=' / '.join(' '.join(l for l in pg if l) for pg in r['pages'])))
# ---- menu text
menu=[]
for g in range(len(MT.groups())):
    for i,p in enumerate(MT.table(g)): menu.append(dict(group=g,id=i,text=MT.text(p)[0]))
# ---- music
mus=open('docs/MUSIC.txt').read();songs=[];sfx=[];sec=None
for l in mus.splitlines():
    if l.startswith('SONGS'): sec='s'
    elif l.startswith('SOUND EFFECTS'): sec='e'
    m1=re.match(r'\s{0,6}(\d+)\s+(\d+:\d\d)\s+(.*)',l);m2=re.match(r'\s{0,6}(\d+)\s+([\d.]+s)\s+(.*)',l)
    if sec=='s' and m1: songs.append(dict(n=int(m1[1]),len=m1[2],where=m1[3].strip()))
    elif sec=='e' and m2: sfx.append(dict(n=int(m2[1]),len=m2[2],where=m2[3].strip()))
    elif sec and l.startswith(' '*14) and l.strip() and (songs or sfx):
        (sfx if sec=='e' and sfx else songs)[-1]['where']+=' '+l.strip()
items=open('docs/ITEM_REFERENCE.txt').read()
DATA=dict(maps=maps,enemies=enemies,dialogue=dia,menu=menu,songs=songs,sfx=sfx)

PAGE=r'''<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>FF7 Demake Catalog</title>
<style>
:root{--bg:#f6f6f3;--panel:#fff;--ink:#1d1d1b;--mute:#6b6b66;--line:#deddd6;--accent:#2f5d9e;--chip:#eceae3}
@media (prefers-color-scheme:dark){:root:not([data-theme=light]){--bg:#151614;--panel:#1e1f1d;--ink:#e9e8e3;--mute:#9a9992;--line:#34352f;--accent:#8fb3e8;--chip:#2a2b27}}
:root[data-theme=dark]{--bg:#151614;--panel:#1e1f1d;--ink:#e9e8e3;--mute:#9a9992;--line:#34352f;--accent:#8fb3e8;--chip:#2a2b27}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--ink);font:14px/1.45 system-ui,-apple-system,Segoe UI,sans-serif}
header{position:sticky;top:0;z-index:5;background:var(--bg);border-bottom:1px solid var(--line);padding:12px 16px 0}
h1{font-size:17px;margin:0 0 2px}.sub{color:var(--mute);font-size:12.5px;margin-bottom:10px}
nav{display:flex;gap:2px;flex-wrap:wrap}nav button{border:0;background:none;color:var(--mute);padding:8px 11px;font:inherit;cursor:pointer;border-bottom:2px solid transparent}
nav button.on{color:var(--ink);border-color:var(--accent)}
.bar{display:flex;gap:10px;align-items:center;padding:10px 16px}.bar input{flex:1;max-width:420px;padding:7px 10px;border:1px solid var(--line);border-radius:6px;background:var(--panel);color:var(--ink);font:inherit}
.count{color:var(--mute);font-size:12.5px}main{padding:0 16px 40px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(170px,1fr));gap:10px}
.card{background:var(--panel);border:1px solid var(--line);border-radius:8px;padding:8px;cursor:pointer;min-width:0}
.card:hover{border-color:var(--accent)}.card .im{height:130px;display:flex;align-items:center;justify-content:center;background:#000;border-radius:4px;overflow:hidden}
.card img{max-width:100%;max-height:100%;image-rendering:pixelated}.card .t{font-weight:600;margin-top:6px}.card .m{color:var(--mute);font-size:12px}
img.px{image-rendering:pixelated}table{border-collapse:collapse;width:100%;background:var(--panel)}
td,th{border-bottom:1px solid var(--line);padding:5px 8px;text-align:left;vertical-align:top}th{font-weight:600;color:var(--mute);font-size:12px;position:sticky;top:0;background:var(--panel)}
td.n{font-variant-numeric:tabular-nums;text-align:right;white-space:nowrap}.mono{font-family:ui-monospace,Menlo,Consolas,monospace;font-size:12.5px}
pre{background:var(--panel);border:1px solid var(--line);border-radius:8px;padding:14px;overflow:auto;font-size:12.5px}
.chip{display:inline-block;background:var(--chip);border-radius:4px;padding:0 6px;margin:1px 2px;font-size:12px}
dialog{border:1px solid var(--line);border-radius:10px;background:var(--panel);color:var(--ink);max-width:min(1100px,96vw);width:96vw;padding:0}
dialog::backdrop{background:rgba(0,0,0,.55)}.dh{display:flex;justify-content:space-between;align-items:center;padding:10px 14px;border-bottom:1px solid var(--line)}
.db{padding:14px;max-height:80vh;overflow:auto}.big{background:#000;overflow:auto;max-height:60vh;border-radius:6px;margin-bottom:12px}
.big img{display:block;image-rendering:pixelated}.x{border:0;background:var(--chip);color:var(--ink);border-radius:6px;padding:4px 10px;cursor:pointer}
.sheet{margin-bottom:22px}.sheet h3{font-size:14px;margin:0 0 6px}.sheet .big{max-height:none}
audio{height:30px;width:260px;max-width:100%}.miss{color:var(--mute);font-size:12px}
@media (max-width:600px){.grid{grid-template-columns:repeat(auto-fill,minmax(140px,1fr))}audio{width:180px}}
</style></head><body>
<header><h1>FF7 Demake V1.40 (NES): decoded assets</h1>
<div class="sub">Generated by tools/make_catalog.py from the ROM decoders. Local reference only.</div>
<nav id="tabs"></nav></header>
<div class="bar"><input id="q" type="search" placeholder="Filter this tab"><span class="count" id="count"></span></div>
<main id="view"></main>
<dialog id="dlg"><div class="dh"><b id="dt"></b><button class="x" onclick="dlg.close()">Close</button></div><div class="db" id="dbody"></div></dialog>
<script>
const D=__DATA__, ITEMS=__ITEMS__;
const hx=n=>n.toString(16).toUpperCase().padStart(2,'0');
const esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const TABS={
 maps:{name:'Maps',items:()=>D.maps,key:m=>'map '+hx(m.id)+' song '+m.song+' '+m.objects.join(' ')+' '+(m.enc?m.enc.groups.flat().join(' '):''),
  render:L=>`<div class="grid">${L.map(m=>`<div class="card" onclick="showMap(${m.id})"><div class="im"><img loading="lazy" src="../gfx/maps/map_${hx(m.id)}.png" alt=""></div>
   <div class="t">Map ${hx(m.id)}</div><div class="m">${m.w}x${m.h} screens · song ${m.song}${m.objects.length?' · '+m.objects.length+' objects':''}</div></div>`).join('')}</div>`},
 enemies:{name:'Enemies',items:()=>D.enemies,key:e=>e.name+' '+e.moves.join(' ')+' '+e.id,
  render:L=>`<div class="grid">${L.map(e=>`<div class="card" onclick="showEnemy(${e.id})"><div class="im">${e.img?`<img loading="lazy" src="../gfx/enemies/${String(e.id).padStart(2,'0')}.png" onload="this.style.width=Math.min(2*this.naturalWidth,150)+'px'" alt="">`:''}</div>
   <div class="t">${esc(e.name)}</div><div class="m">id ${e.id} · HP ${e.hp}${e.maps.length?' · '+e.maps.length+' maps':''}</div></div>`).join('')}</div>`},
 sprites:{name:'Sprites & screens',items:()=>SHEETS,key:s=>s.t+' '+s.d,
  render:L=>L.map(s=>`<div class="sheet"><h3>${s.t}</h3><div class="m">${s.d}</div><div class="big"><img class="px" src="../gfx/${s.f}" style="width:${s.z}" alt="${esc(s.t)}"></div></div>`).join('')},
 dialogue:{name:'Dialogue',items:()=>D.dialogue,key:d=>d.text+' set '+d.set,
  render:L=>table(['Set','Id','Portrait','Text'],L.map(d=>[d.set,d.id,d.por??'',esc(d.text)]),[1,1,1,0])},
 menu:{name:'Menu text',items:()=>D.menu,key:d=>d.text+' group '+d.group,
  render:L=>table(['Group','Id','Text'],L.map(d=>[d.group,d.id,`<span class="mono">${esc(d.text)}</span>`]),[1,1,0])},
 items:{name:'Items & equipment',items:()=>[ITEMS],key:t=>t,render:()=>`<pre>${esc(ITEMS)}</pre>`},
 sound:{name:'Music & effects',items:()=>[...D.songs.map(s=>({...s,k:'song'})),...D.sfx.map(s=>({...s,k:'sfx'}))],key:s=>s.k+' '+s.n+' '+s.where,
  render:L=>table(['','#','Length','Where it plays','Recording'],L.map(s=>[s.k=='song'?'Song':'Effect',s.n,s.len,esc(s.where),
   `<audio controls preload="none" src="../out/${s.k=='song'?'music/song_':'sfx/sfx_'}${String(s.n).padStart(2,'0')}.wav" onerror="this.outerHTML='<span class=miss>not rendered: see header</span>'"></audio>`]),[0,1,1,0,0])+
   `<p class="miss">Recordings are generated, not stored: <span class="mono">python3 tools/sound.py all --wav out/music</span> and <span class="mono">python3 tools/sound.py --sfx all --wav out/sfx</span>.</p>`}};
const SHEETS=[
 {t:'Field sprites',f:'field_sprites.png',z:'min(100%,1040px)',d:'Every map actor\'s frames, drawn with its map\'s object palette (extract_sprites.py).'},
 {t:'Battle party',f:'battle_party.png',z:'min(100%,648px)',d:'Party battle sprites.'},
 {t:'Enemies',f:'enemies_sheet.png',z:'min(100%,1200px)',d:'Enemy ids 8-99 (banks 33/34).'},
 {t:'Portraits',f:'portraits.png',z:'min(100%,1020px)',d:'Dialogue portraits, bank 35.'},
 {t:'Menu glyphs',f:'menu_glyphs.png',z:'min(100%,760px)',d:'Two-byte menu glyphs and icons (banks 08-09, render_glyphs.py).'},
 {t:'Battle screen',f:'battle_screen.png',z:'min(100%,512px)',d:'Full-screen battle background from bank 05.'},
 {t:'Emulator frames',f:'sheet.png',z:'min(100%,780px)',d:'Title, field, dialogue and battle from the scriptable emulator.'}];
function table(h,rows,num){return `<table><thead><tr>${h.map((x,i)=>`<th style="text-align:${num[i]?'right':'left'}">${x}</th>`).join('')}</tr></thead><tbody>${rows.map(r=>`<tr>${r.map((c,i)=>`<td class="${num[i]?'n':''}">${c}</td>`).join('')}</tr>`).join('')}</tbody></table>`}
let cur='maps';const tabs=document.getElementById('tabs'),q=document.getElementById('q'),view=document.getElementById('view'),cnt=document.getElementById('count'),dlg=document.getElementById('dlg');
function draw(){const T=TABS[cur],s=q.value.trim().toLowerCase(),all=T.items(),L=s?all.filter(x=>T.key(x).toLowerCase().includes(s)):all;
 cnt.textContent=cur=='items'?'':`${L.length} of ${all.length}`;view.innerHTML=T.render(L);
 tabs.querySelectorAll('button').forEach(b=>b.classList.toggle('on',b.dataset.t==cur));try{localStorage.setItem('ff7cat',cur)}catch(e){}}
for(const k in TABS){const b=document.createElement('button');b.textContent=TABS[k].name;b.dataset.t=k;b.onclick=()=>{cur=k;q.value='';draw()};tabs.appendChild(b)}
function open(t,h){document.getElementById('dt').textContent=t;document.getElementById('dbody').innerHTML=h;dlg.showModal()}
function showMap(id){const m=D.maps[id];
 open(`Map ${hx(id)} · ${m.w}x${m.h} screens · song ${m.song}`,`<div class="big"><img src="../gfx/maps/map_${hx(id)}.png" alt=""></div>`+
 (m.enc?`<p><b>Random battles</b>: enemy levels ${m.enc.levels[0]}-${m.enc.levels[1]}; groups ${m.enc.groups.map(g=>`<span class="chip">${g.map(esc).join(', ')}</span>`).join(' ')}</p>`:'')+
 (m.objects.length?`<p><b>Objects</b></p><ul>${m.objects.map(o=>`<li class="mono">${esc(o)}</li>`).join('')}</ul>`:'<p class="miss">No object records.</p>'))}
function showEnemy(id){const e=D.enemies.find(x=>x.id==id);
 open(`${e.name} (id ${id})`,`${e.img?`<img class="px" src="../gfx/enemies/${String(id).padStart(2,'0')}.png" onload="this.style.width=3*this.naturalWidth+'px'" style="max-width:100%;background:#000;border-radius:6px">`:''}`+
 table(['HP','Atk','Def','M.Atk','M.Def','Spd'],[[e.hp,e.atk,e.dfn,e.mat,e.mdf,e.spd]],[1,1,1,1,1,1])+
 `<p><b>Moves</b>: ${e.moves.length?e.moves.map(x=>`<span class="chip">${esc(x)}</span>`).join(''):'attack only'}</p>`+
 `<p><b>Random battles on maps</b>: ${e.maps.length?e.maps.map(m=>`<span class="chip">${hx(m)}</span>`).join(''):'none (story battles or the world map)'}</p>`)}
q.oninput=draw;try{const s=localStorage.getItem('ff7cat');if(s&&TABS[s])cur=s}catch(e){}draw();
</script></body></html>'''
os.makedirs('web',exist_ok=True)
out=PAGE.replace('__DATA__',json.dumps(DATA,separators=(',',':'))).replace('__ITEMS__',json.dumps(items))
open('web/catalog.html','w').write(out)
print('web/catalog.html %d KB: %d maps, %d enemies, %d dialogue strings, %d menu strings, %d songs, %d effects'%(len(out)//1024,len(maps),len(enemies),len(dia),len(menu),len(songs),len(sfx)))
