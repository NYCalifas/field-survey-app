#!/usr/bin/env python3
"""Convert a Revit sheet DXF + Starfish export into a floor plan file (fsplan/1).

Usage: python3 tools/dxf_to_plan.py SHEET.dxf STARFISH.xlsx OUT.json

Until the IFC export is available, rooms are placed at their room tags
(text on layer A-AREA-IDEN whose value matches a Starfish Room Number) and
have no outline. The IFC importer (planned) writes the same format with
outlines keyed on the Revit parameter sfs_room_id. See docs/floor-plan-format.md.
Requires: pip install ezdxf openpyxl
"""
import sys, json, math, collections
import ezdxf, openpyxl
from ezdxf.disassemble import recursive_decompose
dxf, xlsx, out = sys.argv[1:4]
doc = ezdxf.readfile(dxf); msp = doc.modelspace()
def cat(layer):
    l = layer.upper()
    if 'AREA-IDEN' in l: return None
    if l.endswith('-WALL') or 'COLS' in l: return 'wall'
    if 'DOOR' in l: return 'door'
    if 'GLAZ' in l: return 'glaz'
    if 'STRS' in l: return 'stair'
    if 'SANR' in l or 'CASE' in l: return 'fixt'
    if 'PATT' in l or 'ANNO' in l: return None
    return 'detl'
segs = collections.defaultdict(list)
def add(c, pts):
    if len(pts) >= 2: segs[c].append([(p[0],p[1]) for p in pts])
def emit(e,c,depth=0):
    t=e.dxftype()
    try:
        if t=='LINE': add(c,[e.dxf.start,e.dxf.end])
        elif t=='LWPOLYLINE':
            pts=list(e.vertices_in_wcs())
            if e.closed: pts.append(pts[0])
            add(c,pts)
        elif t in ('ARC','CIRCLE'):
            cx,cy=e.dxf.center[0],e.dxf.center[1]; r=e.dxf.radius
            a0=math.radians(e.dxf.start_angle) if t=='ARC' else 0; a1=math.radians(e.dxf.end_angle) if t=='ARC' else 2*math.pi
            while a1<=a0: a1+=2*math.pi
            n=max(2,min(48,int((a1-a0)/math.radians(7.5))+1))
            add(c,[(cx+r*math.cos(a0+(a1-a0)*k/n),cy+r*math.sin(a0+(a1-a0)*k/n)) for k in range(n+1)])
        elif t in ('ELLIPSE','SPLINE','POLYLINE'):
            pts=list(e.flattening(5.0)) if t!='POLYLINE' else list(e.points())
            if len(pts)<5000: add(c,pts)
        elif t=='INSERT' and depth<2:
            for e2 in e.virtual_entities():
                emit(e2, cat(e2.dxf.layer) if e2.dxf.layer not in ('0',) and cat(e2.dxf.layer) else c, depth+1)
    except Exception as ex:
        errs[t]+=1
errs=collections.Counter()
for e in msp:
    c=cat(e.dxf.layer)
    if c: emit(e,c)
xs=[p[0] for c in segs for s in segs[c] for p in s]; ys=[p[1] for c in segs for s in segs[c] for p in s]
x0,x1=min(xs),max(xs); y0,y1=min(ys),max(ys)
def P(x,y): return (round(x-x0), round(y1-y))
paths={}
for c,ss in segs.items():
    parts=[]; dedup=set()
    for s in ss:
        q=[P(*p) for p in s]
        k=tuple(q)
        if k in dedup: continue
        dedup.add(k)
        d='M'+' '.join(f'{a:g} {b:g}' for a,b in q[:1])+'L'+' '.join(f'{a:g} {b:g}' for a,b in q[1:])
        parts.append(d)
    paths[c]=''.join(parts)
# rooms
wb=openpyxl.load_workbook(xlsx,read_only=True); rows=list(wb.active.iter_rows(values_only=True))
H=rows[0]; recs=[dict(zip(H,r)) for r in rows[1:]]
bynum=collections.defaultdict(list)
for r in recs: bynum[str(r['Room Number']).strip()].append(r)
tags=[e for e in msp.query('TEXT MTEXT') if e.dxf.layer=='A-AREA-IDEN']
used=set(); rooms=[]
for t in tags:
    txt=(t.dxf.text if t.dxftype()=='TEXT' else t.plain_text()).strip()
    if txt in bynum:
        cand=[r for r in bynum[txt] if r['Room ID'] not in used]
        if not cand: continue
        r=cand[0]; used.add(r['Room ID'])
        x,y=t.dxf.insert[0],t.dxf.insert[1]
        h=t.dxf.get('height',7.5) if t.dxftype()=='TEXT' else 7.5
        cx=x+len(txt)*h*0.33
        px,py=P(cx,y+h*0.5)
        rooms.append((r,px,py))
placed={r['Room ID']:(x,y) for r,x,y in rooms}
out_rooms=[{'sourceRoomId':int(r['Room ID']),'number':str(r['Room Number']),'anchor':[x,y],'outline':None} for r,x,y in rooms]
unplaced=[{'sourceRoomId':int(r['Room ID']),'number':str(r['Room Number']),'name':r['Room Name']} for r in recs if r['Room ID'] not in placed]
json.dump({'format':'fsplan/1','source':'dxf-tags','units':'drawing','width':round(x1-x0,1),'height':round(y1-y0,1),
  'layers':paths,'rooms':out_rooms,'unplaced':unplaced},open(out,'w'),separators=(',',':'))
print(f'placed {len(placed)} of {len(recs)} Starfish rooms; {len(unplaced)} not found on the sheet')
for u in unplaced: print('  not on plan:', u['number'], u['name'], u['sourceRoomId'])
