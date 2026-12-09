# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Require complete current paired sets; render only built manifest rows."""
from pathlib import Path
import json,statistics as st,hashlib,sys
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/sepopt/'
statics={(a['shape'],a['label']):a for a in read(R/'static.json')};summary=[];tables=[]
from annotations import required as dependency
unchanged=read(W/"specs/unchanged-required-by.json")
new_rows={(q["shape"],q["label"]) for q in read(W/"specs/new-lineage.json")}
runtime_static=read(R/"gpu7/runtime-static.json");assert {(q["shape"],q["label"]) for q in runtime_static["rows"]}==new_rows;assert all(q["sites"]==0 and not q["pk_f32_invalid_opsel"] for q in runtime_static["rows"])
for r in read(W/'specs/manifest.json'):
 tag=r['id'];files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{tag}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds) in [3,6] and len(ds)>=r.get('orders',3),(r['shape'],'incomplete paired set')
 variants={v['label']:v for v in r['variants']};required=set(variants)|{'flydsl'}
 for n,v in variants.items():
  if n=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256'];a=statics[(r['shape'],n)];assert a['sha256']==v['sha256'];assert not a['sites'] or a['generated_shipped_pattern']
  assert all(d['variants'][n]['source_sha256']==v['sha256'] for d in ds)
 for p,d in zip(files,ds):
  assert set(d['timing'])==required|{'sacL','sacR'};assert set(d['check'])==required|{'sacL','sacR'}
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  g=read(p.with_name(p.stem+'-gate.json'));assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1 and g.get('flydsl_drift',0)<=.02
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass'];assert set(d['check'])==required
  for n,v in variants.items():
   assert v['spec'] in d['argv']
   if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
   q=d['check'][n];assert not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 delta=lambda a,b:st.median(vals(a,b));spread=lambda a,b:max(vals(a,b))-min(vals(a,b))
 percentage=lambda a,b:st.median(100*(d['timing'][a]['median_us']-d['timing'][b]['median_us'])/d['timing'][b]['median_us'] for d in ds)
 rows=[];prev=None
 for q in r['path_rows']:
  n=q['label'];p=W/q['kernel_path'];rows.append(dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=delta(n,prev) if prev else None,paired_percent_of_before=percentage(n,prev) if prev else None,paired_delta_spread_us=spread(n,prev) if prev else None,paired_delta_vs_flydsl_us=delta(n,'flydsl'),kernel_url=base+q['kernel_path'],source_sha256=sha(p)));prev=n
 noise=max([q['paired_delta_spread_us'] or 0 for q in rows]+[spread(n,'flydsl') for n in variants]);power=max(d['telemetry']['power_w']['max'] for d in ds)
 assert phase!='std' or power<1330
 assert not r['sustained_required'] or phase=='long'
 for q in rows:
  diff=q['paired_delta_vs_previous_us']
  if (r['shape'],q['label']) in new_rows or diff is not None and (diff>noise or diff>0 and q['description'].startswith('Chain base')):q['required_by']=dependency(r['shape'],q['label'])
 final=r['final'];tuned=r.get('tuned_label');assert rows[-1]['source_sha256']==r['final_source_sha256']
 gpu=5 if r['shape']=='8192_6144_25600' else 6 if r['shape'] in ['32_5120_1152','32_5120_1792'] else 7
 rec=dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu=gpu,rows=rows,default_us=med('prod'),tuned_us=med(tuned) if tuned else None,final_us=med(final),flydsl_us=med('flydsl'),flydsl_kernel_url='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/gemm_op_a8w8.py',tuned_label=tuned,final=final,default_vs_flydsl_paired_delta_us=delta('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=delta(tuned,'flydsl') if tuned else None,final_vs_flydsl_paired_delta_us=delta(final,'flydsl'),largest_paired_delta_spread_us=noise,window_method='standard' if phase=='std' else '3 s sustained, last 2 s',accepted_orders=len(ds),slots=r['slots'],power_max_w=power,run_files=[str(p.relative_to(W)) for p in files],final_source_hash_unchanged=True)
 summary.append(rec)
 tables += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Kernel | Produced by | Median µs | Paired Δ vs previous µs (% of Before) | Paired Δ vs FlyDSL µs | Required by |','|---|---|---:|---:|---:|---|']
 for q in rows:
  diff='—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%)'
  tables.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {diff} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {q.get("required_by","—")} |')
 tables += [f'| [FlyDSL (vLLM configuration)]({rec["flydsl_kernel_url"]}) | AITER | {med("flydsl"):.3f} | — | — | — |','',f'Physical GPU {gpu}. Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. {len(ds)} accepted orders; {rec["window_method"]} windows; maximum sampled power {power:.1f} W. Final source SHA256 `{rows[-1]["source_sha256"]}` is unchanged.','']
 if tuned is None:tables += ['No separate tuned row: this chain begins with the default, then the retained activation-free four-wave re-emission.','']
stops=[read(R/f'gpu{g}/final-stop-audit.json') for g in [5,6,7]];assert all(q['container_stopped'] for q in stops)
intro=['# sepopt: separate documented optimization steps','','Dimensions are hipBLASLt descriptors: M=weight rows, N=tokens, K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Six changed chains are reported from fresh complete paired sets. Earlier timings are excluded. Seven unchanged chains receive only dependency annotations below.','','The M={1152,1792}, N=32, K=5120 split-K chains now expose the full five-tile unroll before specialized-prologue. M={4096,8192}, N=32, K=1280 now expose the second specialized-prologue application at the hardware-preload entry before moving early weights ahead of the argument wait. M=4096 also exposes prefetch-lookahead and entry-fill as separate rows. M=1152, N=2048, K=5120 exposes lean conversion before wide-output-store. M=25600, N=8192, K=6144 exposes coalesced-lds-reuse before cross-tile-lds-prefetch. All six final sources are unchanged.','','Default replays the kernel selected by a fresh hipb_mm capture. Paired GPU graph timings exclude host API and heuristic overhead. Every row was assembled and checked against strict FP32 at every rotating slot, with 20 deterministic repetitions, 300 stress launches, wrong-scale negatives and head/tail guards. New kernels have zero hazard sites after explicit padding and independent scans with the runtime CI LLVM24; inherited generated hazards match the source study’s shipped signatures. Full rotation is at least 400 MiB. Each changed small shape uses three rotated orders with sacrificial copies around default. The large shape uses six 3 s sustained orders measuring the last 2 s. Samples at or above 1330 W require a complete sustained repeat for small shapes. Every accepted order passes the foreign VRAM/activity and FlyDSL drift gates.','','Source inputs, immediate-parent hashes and diffs are frozen in input-audit.json and specs/new-lineage.json. The independent regeneration rebuilds all 100 custom assembly sources byte-identically. Preparation uses local ROCm7.2.4 LLVM22; runtime compilation and a second six-row hazard scan use the pinned CI LLVM24 (d196b6e0be625ae654e4d7e06bbeba0e380b51f4). Required-by annotations describe the address, stage, launch or entry contract consumed by later kernels; a later speed recovery alone is not treated as proof.','','Generator basis 0dc576dd7fcbe34f99044e09748805557abd2e05. Image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8, ROCm CI46930039836 (10.3.0.dev0), AITER78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL0.4.0. Consumer prefix /opt/rocm; forbidden override variables unset. All three task containers are stopped.','','Every positive paired step beyond its study noise has a required_by entry. Bases slower than tuned are annotated even if within noise. Source dependencies are limited to the exact reported chain; these prototypes do not establish that a different implementation of a later optimization could never avoid the prerequisite.','']
tables+=['## Unchanged-chain dependency annotations','']
for key,qs in unchanged.items():
 N,K,M=key.split('@')[0].split('_');alt=' (MT16x16)' if '@mt16' in key else '';tables += [f'### M={M}, N={N}, K={K}{alt}','']
 if not qs:tables += ['No positive step beyond noise and no slower chain base.',''];continue
 for desc,q in qs.items():tables += [f'- {desc}: {q["required_by"]}']
 tables.append('')
(W/'RESULTS.md').write_text('\n'.join(intro+tables).rstrip()+'\n')
(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions',physical_gpus=[5,6,7],shapes=summary,unchanged_chain_required_by=unchanged,container_stop_audits=stops),indent=2)+'\n')
print('SUMMARIZED',[(q['shape'],q['final_us']) for q in summary])
