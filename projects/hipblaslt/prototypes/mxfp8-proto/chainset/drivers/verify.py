# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify complete paired sets, rotation/validation gates and exact committed kernel blobs."""
from pathlib import Path
import json,hashlib,subprocess,sys,statistics as st
W=Path(__file__).resolve().parents[1];repo=Path(sys.argv[1]);read=lambda p:json.loads(p.read_text());manifest=read(W/'specs/merged-manifest.json');summary=read(W/'results.json')['shapes'];committed=read(W/'specs/committed-kernel-paths.json');audit=[]
assert len(summary)==len(manifest)==8
for r,s in zip(manifest,summary):
 assert r['shape']==s['shape'];ds=[read(W/p) for p in s['run_files']];labels={v['label'] for v in r['variants']}|{'flydsl','sacL','sacR'}
 copy=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copy>1 else 3)
 for p,d in zip(s['run_files'],ds):
  gate=read((W/p).with_name(Path(p).stem+'-gate.json'));assert gate['pass_'] and gate['returncode']==0 and gate['foreign_vram_max']==gate['foreign_gfx_ns_growth']==0 and gate['flydsl_drift']<=.02
  assert set(d['timing'])==labels;assert d['slots']==r['slots']
  for order in d['pass_orders']:
   i=order.index('prod');assert i==len(order)-1 or order[i+1].startswith('sac');assert i==0 or order[i-1].startswith('sac')
  for n,q in d['check'].items():assert q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0,(r['shape'],n,q)
  for n,q in d['slot_check'].items():
   assert q['rotation_MiB']>=400,(r['shape'],n,q)
   for operand in ['X','SX','W','SW']:assert q['distinct_'+operand+'_ptrs']==r['slots'],(r['shape'],n,operand,q)
  for v in r['variants']:
   assert v['spec'] in d['argv']
   if v.get('sha256') and ':prod:' not in v['spec']:assert d['variants'][v['label']]['source_sha256']==v['sha256']
  if s['window_method']=='sustained3s':assert d['window_requested_s']==3 and d['measurement_tail_s']==2 and len(d['pass_orders'])==2
 for mode in ['tail','head','negative']:
  d=read(W/f"results/validation/{r['id']}-{mode}.json");assert d['validation_pass'];assert set(d['check'])==labels-{'sacL','sacR'}
  if mode=='negative':assert all(not q['ok'] for q in d['check'].values())
  else:assert all(q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
 final=r['final'];assert s['final_us']==st.median(d['timing'][final]['median_us'] for d in ds);assert s['final_vs_flydsl_paired_delta_us']==st.median(d['timing'][final]['median_us']-d['timing']['flydsl']['median_us'] for d in ds)
 audit.append(dict(shape=r['shape'],orders=len(ds),variants=len(labels),slots=r['slots'],minimum_rotation_MiB=min(q['rotation_MiB'] for d in ds for q in d['slot_check'].values()),all_validation_and_gate_checks=True,status_sha_matches=r['status_sha_audit']['same']))
for h,path in committed.items():
 blob=subprocess.check_output(['git','-C',str(repo),'show',':'+path])
 assert hashlib.sha256(blob).hexdigest()==h,path
expected={v['sha256'] for r in manifest for v in r['variants'] if v.get('sha256') and not v.get('not_remeasured')};assert expected<=set(committed)
(W/'specs/verification.json').write_text(json.dumps(dict(shapes=audit,verified_committed_kernel_sha256s=len(committed),all_exact_kernels_linked=True),indent=2)+'\n');print('VERIFIED',len(audit),'shapes',len(committed),'exact source hashes')
