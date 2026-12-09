# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Revise the built manifest before collecting the final complete paired sets."""
from pathlib import Path
import json,copy
W=Path(__file__).resolve().parents[1];read=lambda p:json.loads(p.read_text())
old=W/'specs/screening-manifest.json'
if not old.exists():old.write_bytes((W/'specs/manifest.json').read_bytes())
rows=read(old);new=read(W/'specs/new-lineage.json');candidates=read(W/'specs/unroll-generated-candidates.json')
for r in rows:
 r['id']='split5998final-'+r['shape']
 r['path_rows'][0]['description']='hipBLASLt default (`hipb_mm`, fresh selected-kernel replay)'
 if r['M']!=1152:
  q=next(q for q in r['path_rows'] if q['label']=='unroll_full');v=next(v for v in r['variants'] if v['label']=='unroll_full');c=next(c for c in candidates if c['shape']==r['shape']);name='unroll_generated'
  q.update(label=name,kernel_path=c['path'],description='k-loop-unroll4 (full form): all fixed-K generated PGR2 loop bodies emitted straight-line; original two LDS stages, lane maps and epilogue retained')
  parts=v['spec'].split(':');parts[0]=name+'='+parts[0].split('=')[1];parts[1]='/workspace/'+c['path'];v.update(label=name,spec=':'.join(parts),sha256=c['output_sha256'])
  q=next(q for q in r['path_rows'] if q['label']=='ring_step');q['description']='lds-ring: fixed whole-K issue/read schedule and all-K operand/scale-stage prefill; full K-loop unroll already present'
  new=[x for x in new if not(x['shape']==r['shape'] and x['label']=='unroll_full')];new.append(c)
 if r['M']==4096 and r['N']==32:
  # The independent lookahead single is +0.108 us; entry alone is within
  # noise, while the combination is -0.049 us in screening. The user
  # explicitly allows a combined step when a single loses and the pair gains.
  r['path_rows']=[q for q in r['path_rows'] if q['label']!='lookahead_only']
  q=r['path_rows'][-1];assert q['label']=='entry_window';q['description']='weight-prefetch-lookahead + entry-fill: final three-tile register window with two early tiles and final activation/weight entry order; independent singles measured separately'
  r['entry_split_decision']['reason']='Lookahead alone loses beyond noise while the pair gains; keep the explicitly permitted combination and report both singles.'
 else:
  if 'entry_split_decision' in r:r['entry_split_decision']['reason']='Keep the separately built lookahead then entry-fill path; both singles are measured and reported.'
for p,d in [(W/'specs/manifest.json',rows),(W/'specs/new-lineage.json',new)]:p.write_text(json.dumps(d,indent=2)+'\n')
print('FINAL_MANIFEST',[(r['shape'],[q['label'] for q in r['path_rows']]) for r in rows])
