# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Align every target-CU wave by its 32 useful MFMAs per DU128 K tile.

Issue-to-next-issue durations and decoder stall fields are per wave, not additive GPU gap estimates. Tile IDs denote the tile being computed; asynchronous loads and next-tile LDS reads may refer to later tiles.
"""
from pathlib import Path
from collections import defaultdict
import json,sys,statistics as st
sys.path.insert(0,str(Path(__file__).parent));from att_summary import klass
root=Path(sys.argv[1]);out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True);summary=[]
for target in (sys.argv[3:] or ['k_loop_unroll4','flydsl']):
 for d in sorted((root/f'att-{target}-raw').glob('ui_output*')):
  code=json.loads((d/'code.json').read_text());by={r[2]:r[0] for r in code['code']};waves=[]
  (out/(target+'-'+d.name+'-ISA.txt')).write_text('\n'.join(by.values())+'\n')
  for f in sorted(d.glob('se*_sm*_sl*_wv*.json')):
   w=json.loads(f.read_text())['wave'];ins=w['instructions'];mf=[i for i,r in enumerate(ins) if by.get(r[4],'').startswith('v_mfma_scale')]
   if not mf:continue
   assert len(mf)==48*32,(target,f,len(mf))
   tiles=[]
   for tile in range(48):
    lo=mf[tile*32];hi=mf[(tile+1)*32] if tile<47 else mf[-1]+1;t0=ins[lo][0];acc=defaultdict(lambda:dict(hits=0,issue_gap_cycles=0,stall_cycles=0));events=[]
    for i in range(lo,hi):
     t,typ,stall,dur,idx=ins[i];a=by.get(idx,'?');k=klass(a);gap=(ins[i+1][0] if i+1<len(ins) else w['end'])-t;acc[k]['hits']+=1;acc[k]['issue_gap_cycles']+=gap;acc[k]['stall_cycles']+=stall
     events.append(dict(cycle=t-t0,code_index=idx,decoder_type=typ,instruction=a,issue_gap_cycles=gap,decoder_stall_cycles=stall))
    tiles.append(dict(tile=tile,K_start=tile*128,cycles=(ins[hi][0] if hi<len(ins) else w['end'])-t0,classes=dict(acc),events=events))
   waves.append(dict(file=f.name,simd=w['simd'],cu=w['cu'],begin=w['begin'],end=w['end'],tiles=tiles))
  payload=dict(target=target,dispatch=d.name,waves=waves,scope='SE0 CU1 all four SIMDs; 48 DU128 tiles; times are shader cycles; loads overlap later tiles; issue gaps and decoder stalls are overlapping per-wave attribution.')
  (out/(target+'-'+d.name+'-tiles.json')).write_text(json.dumps(payload,separators=(',',':'))+'\n')
  acc=defaultdict(list);dur=[];stalls=defaultdict(list);keys=set().union(*(tile['classes'] for w in waves for tile in w['tiles'][4:44]))
  for w in waves:
   for tile in w['tiles'][4:44]:
    dur.append(tile['cycles'])
    for k in keys:
     r=tile['classes'].get(k,dict(issue_gap_cycles=0,stall_cycles=0));acc[k].append(r['issue_gap_cycles']);stalls[k].append(r['stall_cycles'])
  summary.append(dict(target=target,dispatch=d.name,waves=len(waves),steady_tile_cycles_median=st.median(dur),classes={k:dict(issue_gap_cycles_mean=st.mean(v),decoder_stall_cycles_mean=st.mean(stalls[k])) for k,v in acc.items()}))
(out/'tile-summary.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps(summary,indent=2))
