# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit complete current paired sets and render the revised built chain."""
from pathlib import Path
import json,sys,hashlib,statistics as st
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/specfirst/'
summary=[];tables=[];static={(q['shape'],q['label']):q for q in read(R/'static.json')}
for r in read(W/'specs/manifest.json')+read(W/'specs/small-manifest.json'):
 sh=r['shape'];tag=r['id'];files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{tag}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds)>=3,(sh,'incomplete paired orders')
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 variants={v['label']:v for v in r['variants']}
 for n,v in variants.items():
  if n=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256']
  a=static[(sh,n)];assert a['sha256']==v['sha256'];assert not a['sites'] or a['generated_shipped_pattern']
  assert all(d['variants'][n]['source_sha256']==v['sha256'] for d in ds)
 for p,d in zip(files,ds):
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  g=read(p.with_name(p.stem+'-gate.json'));assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1 and g.get('flydsl_drift',0)<=.02
  assert set(d['timing'])==set(variants)|{'flydsl','sacL','sacR'}
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass'];assert set(d['check'])==set(variants)|{'flydsl'}
  for v in variants.values():
   assert v['spec'] in d['argv']
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
   q=d['check'][v['label']];assert not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 paired=lambda a,b:st.median(vals(a,b));spread=lambda a,b:max(vals(a,b))-min(vals(a,b))
 recs=[];prev=None
 for q in r['path_rows']:
  n=q['label'];v=variants[n];p=W/q['kernel_path']
  if v.get('sha256'):assert sha(p)==v['sha256']
  recs.append(dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=paired(n,prev) if prev else None,paired_delta_spread_us=spread(n,prev) if prev else None,paired_delta_vs_flydsl_us=paired(n,'flydsl'),kernel_url=base+q['kernel_path'],source_sha256=sha(p)))
  prev=n
 final=r['final'];tuned=r['tuned_label'];noise=max([q['paired_delta_spread_us'] or 0 for q in recs]+[spread(q['label'],'flydsl') for q in recs]);power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 positives=[]
 for i,q in enumerate(recs):
  delta=q['paired_delta_vs_previous_us']
  if delta is None or delta<=noise:continue
  before=recs[i-1]['label'];recovery=next((x for x in recs[i+1:] if paired(x['label'],before)<=noise),None)
  positives.append(dict(label=q['label'],paired_delta_us=delta,recovered_by=recovery['label'] if recovery else None,paired_recovered_vs_before_us=paired(recovery['label'],before) if recovery else None))
 controls=[]
 for a,b,desc in [('generic_ring','fixed_rolled','Ring/unroll with generated dispatch'),('ring','generic_ring','Specialization on the identical ring body'),('ring_step','specialized_generated','Ring schedule after specialization with generated loop')]:
  v=variants[a];controls.append(dict(label=a,before=b,description=desc,median_us=med(a),paired_delta_us=paired(a,b),paired_delta_spread_us=spread(a,b),kernel_url=base+v['spec'].split(':')[1].removeprefix('/workspace/')))
 summary.append(dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],physical_gpu=r['physical_gpu'],rows=recs,default_us=med('prod'),tuned_us=med(tuned),final_us=med(final),flydsl_us=med('flydsl'),tuned_label=tuned,final=final,default_vs_flydsl_paired_delta_us=paired('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(final,'flydsl'),largest_paired_delta_spread_us=noise,window_method='standard' if phase=='std' else '3 s sustained, last 2 s',accepted_orders=len(ds),slots=r['slots'],power_max_w=power,run_files=[str(p.relative_to(W)) for p in files],positive_rows_beyond_noise=positives,dependency_checks=controls))
 tables += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]} (physical GPU {r["physical_gpu"]})','','| Kernel | Produced by | Median µs | Paired Δ vs previous µs | Paired Δ vs FlyDSL µs |','|---|---|---:|---:|---:|']
 for q in recs:tables.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | '+('—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f}')+f' | {q["paired_delta_vs_flydsl_us"]:+.3f} |')
 tables += [f'| FlyDSL (vLLM configuration) | AITER | {med("flydsl"):.3f} | — | — |','',f'Default/tuned/final paired Δ vs FlyDSL: {paired("prod","flydsl"):+.3f} / {paired(tuned,"flydsl"):+.3f} / {paired(final,"flydsl"):+.3f} µs. Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. {len(ds)} accepted orders; {summary[-1]["window_method"]} windows; maximum sampled power {power:.1f} W.','']
 for q in positives:tables += [f'Positive beyond noise: `{q["label"]}` {q["paired_delta_us"]:+.3f} µs; '+(f'recovered by `{q["recovered_by"]}` ({q["paired_recovered_vs_before_us"]:+.3f} µs versus the pre-regression row).' if q['recovered_by'] else 'no later row recovers it.'),'']
 tables += ['| Dispatch controls (same paired set) | Median µs | Paired Δ µs | Before |','|---|---:|---:|---|']
 for q in controls:tables.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["median_us"]:.3f} | {q["paired_delta_us"]:+.3f} | {q["before"]} |')
 tables.append('')
stop=read(R/'final-stop-audit.json');assert stop['container_stopped'] and len(stop['containers'])==4 and all(q['container_stopped'] for q in stop['containers'])
intro=['# Specialized prologue before LDS ring on MI355X','','Every shape now has a separate specialized-prologue row before lds-ring. The new row replaces generated dispatch, persistent tile decoding and scalar SRD setup with closed-form setup for the exact contiguous launch. It retains the generated PGR2 K loop, original LDS lane maps, original resource descriptor and generated epilogue. At M=8192, N=32, K=1280, the generated SK live-cache initialization and scalar SRD setup remain; dispatch and tile decoding use the closed-form path. Fully replacing that live-state setup stalled the generated partial-tile cleanup, so the working specialization preserves it. The ring schedule no longer needs this generated-loop initialization. The PRELOOP-through-epilogue source region is byte-identical to its generated parent; all four shapes support this order. The ring then adds whole-K schedule, unroll and distinct all-K stages for both operands/scales. All later chain kernels remain byte-identical to fixsched commit 5b198ac5d.','','Dimensions are hipBLASLt descriptors: M=weight rows, N=tokens, K=reduction; PyTorch X[N,K], W[M,K], Y[N,M]. All data below come from current complete paired sets, one per shape, run concurrently on four physical GPUs. No previous timing is reused.','','Every reported row was assembled, strictly checked against FP32 for every output slot, checked for 20 deterministic repetitions and 300 stress launches, tested with wrong-scale negatives and head/tail guards, and paired against FlyDSL with identical input/weight bytes. New rows pass hazard scan; generated baseline hazards are inherited unchanged. At least 400 MiB rotation, three rotated orders, sacrificial copies around production, idle/foreign-activity gates and the 1330 W sustained-window rule are enforced.','','Source basis: fixsched 5b198ac5d, generator 0dc576dd7fcbe34f99044e09748805557abd2e05. Environment: immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8, ROCm CI46930039836 (10.3.0.dev0), AITER78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL0.4.0. Consumer prefix /opt/rocm; forbidden override variables unset. All four own containers are stopped. Exact parent/output hashes and diffs accompany each new source.','']
(W/'RESULTS.md').write_text('\n'.join(intro+tables).rstrip()+'\n')
(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,source_basis_commit='5b198ac5d',generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',physical_gpus=[0,2,6,7],shapes=summary,container_stop_audit=stop),indent=2)+'\n')
print('SUMMARIZED',[(q['shape'],q['final_us']) for q in summary])
