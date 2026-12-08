# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Keep counter units and per-dispatch ratios explicit; no summed-XCD GUI normalization."""
from pathlib import Path
import json,csv,statistics as st,re
w=Path(__file__).resolve().parents[1];groups=[]
for d in sorted((w/'results/profiles').glob('counters-g*-raw')):
 dispatch={}
 for p in d.glob('**/*counter_collection.csv'):
  for r in csv.DictReader(p.open()):dispatch.setdefault((r['Kernel_Name'],r['Dispatch_Id']),{})[r['Counter_Name']]=float(r['Counter_Value'])
 labels={}
 for (label,idx),cs in dispatch.items():labels.setdefault(label,[]).append(dict(dispatch_id=idx,counters=cs))
 rows={}
 for label,ds in labels.items():
  metrics={k:[d['counters'][k] for d in ds] for k in ds[0]['counters']}
  for k in ['SQ_WAIT_ANY','SQ_WAIT_INST_ANY','SQ_WAIT_INST_LDS']:
   if k in metrics:metrics[k+'_fraction_wave_cycles']=[d['counters'][k]/d['counters']['SQ_WAVE_CYCLES'] for d in ds]
  rows[label]={k:dict(median=st.median(v),min=min(v),max=max(v),samples=len(v)) for k,v in metrics.items()}
 groups.append(dict(source=str(d.relative_to(w)),labels=rows,dispatches=labels))
traces={}
for p in sorted((w/'results/trace-summaries').glob('*.txt')):
 rows=[]
 for l in p.read_text().splitlines():
  if l.startswith('|') and re.match(r'\| [a-z]',l):
   v=[x.strip() for x in l.strip('|').split('|')]
   if v[0]=='class':continue
   rows.append(dict(instruction_class=v[0],instructions_per_wave=float(v[1]),cycles_per_wave=float(v[2]),fraction_wave_time=float(v[3])/100,stall_cycles_per_wave=float(v[4])))
 traces[str(p.relative_to(w))]=rows
out=dict(counter_groups=groups,trace_class_attribution=traces,notes=['Raw GRBM_GUI_ACTIVE exports a sum over eight XCD instances; derived metrics use the SDK max reduction, not this raw sum.','SQ_WAIT_* are quadcycles and use per-dispatch SQ_WAVE_CYCLES ratios; they overlap and are not summed.','MeanOccupancyPerCU accumulation differs by factor four between counter groupings; use decoded trace-occupancy.json and HIP residency queries for waves/SIMD.','ATT issue-to-next-issue cycle attribution is per wave on shader engine 0, target CU1, all four SIMDs. It is not a global critical-path decomposition.'])
(w/'results/profile-summary.json').write_text(json.dumps(out,indent=2)+'\n')
