"""Exhaustive global address bounds for the emitted M=4096 N=32 K=1280 one-wave path before guard runs."""
import json
from pathlib import Path
W=Path('/workspace');rows=[]
for label in ('f1p3csP','s_nop0','u_base','u_lds','u_a1','u_vacc','u_wnt','x0','x1','x2','x3','x5','x6','y0','y2','y3','y4','y5','y6'):
 text=(W/'fixed'/f'{label}.s').read_text();options=text.split('/* ===== s4096b fast path: ',1)[1].split(' ===== */',1)[0]
 assert 'waves=1' in options and 'cs=1' in options and 'sp=1' in options
 # All five K tiles, all lanes, both activation roles and both 16-token halves.
 x=[];w=[];sw=[];y=[]
 for wg in range(256):
  for lane in range(64):
   for t in range(5):
    for q in range(4):w.append((wg*16*1280+t*4096+256*(lane//16)+16*(lane%16)+1024*q,16))
    for role in range(2):
     col=(lane%8)^(((lane//8>>1)&1)<<2);cb=((col&3)+2*role)%4+(col&4)
     off=16*cb+(8*role+lane//8)*1280
     for half in range(2):
      for kh in range(2):x.append((t*256+off+half*16*1280+kh*128,16))
   if lane<10:sw.append(((wg//2)*40+4*lane,4))
   if 'st=lds' in options:y.append((2*((lane//2)*4096+wg*16+8*(lane%2)),16))
   else:
    for half in range(2):y.append((2*((lane%16+half*16)*4096+wg*16+4*(lane//16)),8))
 def bounds(xs,limit):
  lo=min(a for a,b in xs);end=max(a+b for a,b in xs);assert lo>=0 and end<=limit;(lo,end)
  return dict(min=lo,end_exclusive=end,allocation_bytes=limit,transactions=len(xs))
 row=dict(label=label,X=bounds(x,32*1280),W=bounds(w,4096*1280),SW=bounds(sw,128*40),Y=bounds(y,32*4096*2),SX=dict(min=0,end_exclusive=1280,srd_bytes=1280,clipped_lanes=True),pass_=True)
 rows.append(row)
(W/'results/address-bounds.json').write_text(json.dumps(rows,indent=2)+'\n');print('ADDRESS_BOUNDS_PASS',len(rows))
