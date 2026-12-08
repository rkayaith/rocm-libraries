# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Integrate traced shader-engine occupancy; report measured waves/SIMD rather than SDK accumulate scaling."""
from pathlib import Path
import json,sys,statistics as st
w=Path(__file__).resolve().parents[1];rows=[]
for p in sorted((w/'results/profiles').glob('att-*-raw/ui_output*/occupancy.json')):
 x=json.loads(p.read_text());target={};other={}
 for se,v in x.items():
  if not se.isdecimal():continue
  for t,cu,simd,wid,start,k,*_ in v:
   d=target if int(cu)==1 else other;d.setdefault((int(se),int(cu),int(simd)),[]).append((t,1 if start else -1))
 vals=[]
 for key,events in target.items():
  events.sort();n=0;peak=0;area=0;last=events[0][0]
  for t,delta in events:area+=(t-last)*n;last=t;n+=delta;peak=max(peak,n)
  assert n==0
  vals.append(dict(se=key[0],cu=key[1],simd=key[2],max_waves=peak,mean_waves=area/(events[-1][0]-events[0][0])))
 rows.append(dict(source=str(p.relative_to(w)),simds=vals,mean_waves_per_simd=st.mean(v['mean_waves'] for v in vals),max_waves_per_simd=max(v['max_waves'] for v in vals),shader_engines=sorted({v['se'] for v in vals})))
(w/'results/trace-occupancy.json').write_text(json.dumps(rows,indent=2)+'\n');print([(r['source'],r['mean_waves_per_simd'],r['max_waves_per_simd']) for r in rows])
