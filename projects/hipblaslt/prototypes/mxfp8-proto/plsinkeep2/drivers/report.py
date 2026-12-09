# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify and report the final complete paired chain sets, including removal probes."""
from pathlib import Path
import json,sys,hashlib,statistics as st
W=Path(__file__).resolve().parents[1];commit=sys.argv[1]
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep2/'
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=st.median
assert not read(W/'specs/generator-working-tree-differences.json')['differences']
manifest=read(W/'specs/manifest.json');static={(x['shape'],x['label']):x for x in read(W/'results/static.json')}
lineage={(x['shape'],x['label']):x for x in read(W/'specs/lineage.json')}
defaults={x['shape']:x for x in read(W/'results/default-identity.json')}
assert read(W/'results/stop-audit.json')['all_stopped']
shapes=[]
for r in manifest:
 files=sorted((W/'results').glob(r['id']+'-long-r[1-6].json')) or sorted((W/'results').glob(r['id']+'-std-r[1-6].json'))
 assert len(files) in [3,6],files
 ds=[read(p) for p in files];specs={v['label']:v for v in r['variants']};labels=set(specs)|{'flydsl','sacL','sacR'}
 paths={q['label']:q['kernel_path'] for q in r['path_rows']}
 paths.update({v['label']:v['kernel_path'] for v in r['variants'] if v.get('diagnostic_only')})
 for p,d in zip(files,ds):
  g=read(p.with_name(p.stem+'-gate.json'))
  assert g['pass_'] and g['foreign_vram_max']==g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
  assert set(d['timing'])==labels and d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  assert not d.get('quick_screen_slot0_only') and d['slots']==r['slots']
  for label,c in d['check'].items():assert c['ok'] and c['deterministic'] and c.get('repeat',20)==20 and c['stress_launches']==300 and c['stress_mismatches']==0,(r['shape'],label,c)
  for c in d['slot_check'].values():assert c['rotation_MiB']>=400 and c['slots']==r['slots'] and all(c['distinct_'+x+'_ptrs']==r['slots'] for x in ['W','SW','X','SX'])
  for v in r['variants']:
   assert v['spec'] in d['argv']
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==sha(W/paths[v['label']])==v['sha256']
 for mode in ['tail','head','negative']:
  d=read(W/'results/validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass'] and set(d['check'])==set(specs)|{'flydsl'}
  for label,c in d['check'].items():
   if mode=='negative':assert not c['ok']
   else:assert c['ok'] and c['deterministic'] and c['stress_mismatches']==0
   if label not in ['prod','flydsl']:assert d['variants'][label]['source_sha256']==specs[label]['sha256']
 def values(label):return [d['timing'][label]['median_us'] for d in ds]
 def paired(a,b):return [x-y for x,y in zip(values(a),values(b))]
 def spread(xs):return max(xs)-min(xs)
 rows=[];prev=None
 for q in r['path_rows']:
  label=q['label'];p=W/q['kernel_path'];h=sha(p);v=specs[label]
  assert len({d['variants'][label]['hsaco_sha256'] for d in ds})==1
  if label!='prod':assert static[r['shape'],label]['remaining_unmatched']==0 and static[r['shape'],label]['source_sha256']==h
  else:assert defaults[r['shape']]['source_sha256']==h and defaults[r['shape']]['hsaco_sha256']==ds[0]['variants'][label]['hsaco_sha256'] and defaults[r['shape']]['kernel']==ds[0]['variants'][label]['kernel']
  delta=paired(label,prev) if prev else None;fly=paired(label,'flydsl')
  rows.append(dict(**q,median_us=median(values(label)),paired_delta_vs_previous_us=median(delta) if delta else None,paired_percent_of_before=median(100*x/y for x,y in zip(delta,values(prev))) if delta else None,paired_delta_spread_us=spread(delta) if delta else None,paired_delta_vs_flydsl_us=median(fly),paired_delta_vs_flydsl_spread_us=spread(fly),kernel_url=base+q['kernel_path'],source_sha256=h,launch_spec=v['spec'],hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],per_order_us=values(label),provenance=lineage[r['shape'],label]))
  prev=label
 by={q['label']:q for q in rows};final=by[r['final']]
 power=max(d['telemetry']['power_w']['max'] for d in ds);long='-long-' in files[0].name;assert long or power<1330
 removed=[];native_parameters=[];activation_parameters=[];retained_removals=[]
 reasons={'probe_scalar_global_store':('direct-global-output-store','Scalar-base global stores preserve the 16-byte BF16 layout and selected cache policy but add no independent gain beyond paired noise. No later step requires the addressing change.'),'probe_cross_tile_lr':('cross-tile-lds-prefetch','Next-tile K0 LDS reads overlap current K1 compute beyond native K-half PLR, but the paired increment has no gain beyond noise; no later step needs it. Native PLR, global-read SPREAD, aligned scales and fused store are preserved in the parent.'),'probe_plain_output_store':('output-store-hint','Ordinary cache policy is slower than the preserved existing BF16 stores on the same whole-line parent. Nothing later requires it; retain the selected parent store policy.'),'probe_terminal_wait_trim':('epilogue-trim','Removing already-retired final operand waits and three input barriers adds no gain beyond paired noise on the preserved specialized parent. No later row needs it; the specialized parent retains its original input synchronization.'),'probe_direct_entry':('direct-epilogue-entry','After exact specialized-entry eligibility is preserved, removing three SGPR initializations and two scalar loads has no gain beyond paired noise. Nothing later requires it; the specialized parent retains its original input synchronization.'),'probe_lean':('lean-epilogue','Generated fused NLL already converts and stores directly. The hand store adds no required capability and is slower on the preserved parent; compact-scale and all later rows were rebuilt on the generated fused store.'),'probe_copy_order':('copy-issue-order','Preserving native W/B global-read SPREAD canonicalizes this placement in the preceding activation-lookahead row. The removed row has identical executable instructions and no independent work.'),'probe_load_spread':('load-spread','Native SPREAD is preserved in every replacement emitter. The old final spread transformation is an identity on the fixed final kernel and adds no placement beyond that feature.')}
 for v in r['variants']:
  if not v.get('diagnostic_only'):continue
  pa=next(x for x in read(W/'results/probe-static.json') if x['label']==v['label']);assert pa['remaining_unmatched']==0 and pa['sha256']==v['sha256']
  label=v['label'];parent=v['compared_to'];delta=paired(label,parent)
  assert len({d['variants'][label]['hsaco_sha256'] for d in ds})==1
  evidence=dict(built_with_row_kernel_url=base+paths[label],built_without_row_kernel_url=by[parent]['kernel_url'],with_row_source_sha256=sha(W/paths[label]),without_row_source_sha256=by[parent]['source_sha256'],with_row_hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],without_row_hsaco_sha256=by[parent]['hsaco_sha256'],paired_delta_with_minus_without_us=median(delta),paired_delta_spread_us=spread(delta),paired_per_order_us=delta,run_urls=[base+str(p.relative_to(W)) for p in files])
  if label.startswith('probe_remove_'):
   retained_removals.append(dict(optimization={'storehint':'output-store-hint','xcc':'XCD-grouping'}[label.removeprefix('probe_remove_')],evidence=dict(without_optimization_kernel_url=evidence['built_with_row_kernel_url'],with_optimization_kernel_url=evidence['built_without_row_kernel_url'],without_optimization_source_sha256=evidence['with_row_source_sha256'],with_optimization_source_sha256=evidence['without_row_source_sha256'],without_optimization_hsaco_sha256=evidence['with_row_hsaco_sha256'],with_optimization_hsaco_sha256=evidence['without_row_hsaco_sha256'],paired_delta_without_minus_with_us=median(delta),paired_delta_spread_us=spread(delta),paired_per_order_us=delta,run_urls=evidence['run_urls'],validation='Both built final kernels pass strict FP32 on every rotating slot,20 determinism,300 stress,wrong-scale negative and unmapped input head/tail guards.')));continue
  if label.startswith('probe_activation_a'):
   activation_parameters.append(dict(parameter='activation lookahead tiles',value=int(label.rsplit('_a',1)[1]),evidence=evidence));continue
  if label.startswith('probe_native_xcc'):
   native_parameters.append(dict(parameter='WorkGroupMappingXCC',value=int(label.rsplit('xcc',1)[1]),evidence=evidence));continue
  name,reason=reasons[label]
  removed.append(dict(label=name,reason=reason,required_by=[],evidence=dict(built_with_row_kernel_url=base+paths[label],built_without_row_kernel_url=by[parent]['kernel_url'],with_row_source_sha256=sha(W/paths[label]),without_row_source_sha256=by[parent]['source_sha256'],with_row_hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],without_row_hsaco_sha256=by[parent]['hsaco_sha256'],paired_delta_with_minus_without_us=median(delta),paired_delta_spread_us=spread(delta),paired_per_order_us=delta,run_urls=[base+str(p.relative_to(W)) for p in files],validation='Both built kernels pass full rotation, strict FP32, 20 determinism, 300 stress, head/tail guards and wrong-scale negative in the same complete paired set.',same_executable_instructions=label in ['probe_copy_order','probe_load_spread'])))
 identity_delta=paired('probe_load_spread',r['final']) if 'probe_load_spread' in specs else []
 noise=max(q['paired_delta_spread_us'] or 0 for q in rows[3:])
 features=read(W/'specs/preservation.json')[r['shape']]
 # Verify trap and bitwise evidence against exactly the final source hashes.
 ep=W/'results'/('evidence.json' if r['M']==25600 else 'extra-mt-parity-'+r['shape']+'.json')
 ed=read(ep);eg=read(ep.with_name(ep.stem+'-gate.json'));assert eg['pass_']
 for q in rows:
  label=q['label']
  if label=='prod':continue
  assert ed['check'][label]['ok'] and ed['check'][label]['deterministic'] and ed['check'][label]['stress_mismatches']==0 and ed['check'][label]['bitwise_equal_frozen']
  assert ed['variants'][label]['source_sha256']==q['source_sha256']
  if r['M']==25600:assert ed['check']['diag_'+label]['ok'] and ed['check']['diag_'+label]['stress_mismatches']==0
 if r['M']!=25600:
  te=read(W/'results'/('mt-tuned-fused-'+r['shape']+'.json'));assert read(W/'results'/('mt-tuned-fused-'+r['shape']+'-gate.json'))['pass_'];assert te['variants']['tuned']['source_sha256']==by['tuned']['source_sha256'];assert te['check']['tuned']['bitwise_equal_frozen'] and te['check']['diag_tuned']['ok'] and te['check']['diag_tuned']['stress_mismatches']==0
 if r['M']==25600:
  for mode in ['alpha2','relu']:
   d=read(W/'results'/f'extra-{mode}-{r["shape"]}.json');assert read(W/'results'/f'extra-{mode}-{r["shape"]}-gate.json')['pass_']
   for q in rows:
    if q['label']=='prod':continue
    assert d['check'][q['label']]['ok'] and d['check'][q['label']]['deterministic'] and d['check'][q['label']]['stress_mismatches']==0
    assert d['variants'][q['label']]['source_sha256']==q['source_sha256']
 shapes.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu=6,bdf='0000:e5:00.0',rows=rows,removed_rows=removed,tested_native_parameters=native_parameters,tested_activation_parameters=activation_parameters,retained_row_removal_evidence=retained_removals,default_us=by['prod']['median_us'],tuned_label=r['tuned_label'],tuned_us=by[r['tuned_label']]['median_us'],final=r['final'],final_us=final['median_us'],flydsl_us=median(values('flydsl')),default_vs_flydsl_paired_delta_us=by['prod']['paired_delta_vs_flydsl_us'],tuned_vs_flydsl_paired_delta_us=by[r['tuned_label']]['paired_delta_vs_flydsl_us'],final_vs_flydsl_paired_delta_us=final['paired_delta_vs_flydsl_us'],largest_paired_delta_spread_us=max(q['paired_delta_spread_us'] or 0 for q in rows),largest_optimization_paired_delta_spread_us=noise,identical_binary_paired_delta_us=median(identity_delta) if identity_delta else None,identical_binary_paired_delta_spread_us=spread(identity_delta) if identity_delta else None,identical_binary_paired_per_order_us=identity_delta,sacrificial_copy_spread_us=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds),slots=r['slots'],accepted_orders=len(ds),orders=[d['order'] for d in ds],run_files=[str(p.relative_to(W)) for p in files],run_urls=[base+str(p.relative_to(W)) for p in files],power_max_w=power,window_method=('3 s sustained, final 2 s' if long else 'standard paired graph windows')+f'; {len(ds)} orders; >=400 MiB rotation; sacrificial copies around default',preservation=features,runtime_evidence_url=base+str(ep.relative_to(W)),validation=dict(strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,static='All nondefault path kernels have zero unmatched hazards.',bitwise_equal_frozen=True)))
shapes.sort(key=lambda r:r['M'])
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt M=output features, N=tokens, K=reduction; PyTorch Y[N,M]=X[N,K]@W[M,K].T',shapes=shapes,exceptions=['MT16x16 branch parents resolve PostLoopStoreInNll=false because _GlobalAccumulation=MultipleBuffer fails pairedStoreAvailable. There is no generated fused NLL to bypass in those two chains.','The shipped default uses the separately pinned develop CI library; generated path kernels use the subtile branch. Exact code-object identities are recorded; unifying builds remains the standing coordinator TODO.'])
if sys.argv[2:]==['--verify-only']:
 print('VERIFIED',[(r['shape'],r['final_us'],r['final_vs_flydsl_paired_delta_us'],len(r['removed_rows'])) for r in shapes]);sys.exit(0)
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lines=['# Preserved generator features: plsinkeep2','','Dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=reduction. PyTorch Y[N,M] = X[N,K] @ W[M,K].T. Every table uses one complete current paired set against FlyDSL’s vLLM configuration.','','| M | N | K | Default µs (paired Δ FlyDSL) | Tuned µs (paired Δ FlyDSL) | Final µs (paired Δ FlyDSL) | FlyDSL µs |','|---:|---:|---:|---:|---:|---:|---:|']
for r in shapes:lines.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} ({r["default_vs_flydsl_paired_delta_us"]:+.3f}) | {r["tuned_us"]:.3f} ({r["tuned_vs_flydsl_paired_delta_us"]:+.3f}) | {r["final_us"]:.3f} ({r["final_vs_flydsl_paired_delta_us"]:+.3f}) | {r["flydsl_us"]:.3f} |')
for r in shapes:
 lines+=['',f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Built kernel / step | Produced by | µs | Paired Δ previous µs (% of before) | Paired Δ FlyDSL µs | Required by |','|---|---|---:|---:|---:|---|']
 for q in r['rows']:
  d=q['paired_delta_vs_previous_us'];delta='—' if d is None else f'{d:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';lines.append(f'| [{q["description"].replace("|","/")}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {", ".join(q.get("required_by",[])) or "—"} |')
 lines+=['']+[f'- {x}' for x in r['preservation']['notes']]
 for t in r['tested_native_parameters']+r['tested_activation_parameters']:
  e=t['evidence'];lines+=['',f'Tested {t["parameter"]}={t["value"]}: paired candidate-minus-preserved-parent {e["paired_delta_with_minus_without_us"]:+.3f} µs, spread {e["paired_delta_spread_us"]:.3f} µs; [built candidate]({e["built_with_row_kernel_url"]}). This is a parameter alternative for the same existing optimization goal.']
 for q in r['removed_rows']:
  e=q['evidence'];lines+=['',f'Removed **{q["label"]}**: {q["reason"]} Built [without the row]({e["built_without_row_kernel_url"]}) and [with the row]({e["built_with_row_kernel_url"]}); paired with-minus-without {e["paired_delta_with_minus_without_us"]:+.3f} µs, spread {e["paired_delta_spread_us"]:.3f} µs. Both pass the complete validation set.']
 if not r['removed_rows']:lines+=['','No recovery-only optimization rows existed in this MT16 chain. The lean epilogue remains an independent simplification of the generic store.']
 lines+=['',f'Run-to-run noise: largest paired adjacent-step spread {r["largest_paired_delta_spread_us"]:.3f} µs; optimization-only spread {r["largest_optimization_paired_delta_spread_us"]:.3f} µs; final-vs-FlyDSL spread {r["rows"][-1]["paired_delta_vs_flydsl_spread_us"]:.3f} µs. Physical GPU6; {r["window_method"]}; sampled maximum {r["power_max_w"]:.0f} W. All {r["slots"]} rotating slots pass strict FP32, 20 determinism repeats, 300 stress launches, wrong-scale negative and unmapped head/tail guards. [Runtime preservation and bitwise evidence]({r["runtime_evidence_url"]}). Paired runs: '+', '.join(f'[order {i+1}]({u})' for i,u in enumerate(r['run_urls']))+'.']
lines+=['','## Reproduction and provenance','','[METHOD.md](METHOD.md) describes the guards, scheduling and native SRVW test. [manifest.json](specs/manifest.json) is the exact built path plus removal probes. [lineage.json](specs/lineage.json) records parent hashes and adjacent source diffs. [Generator state and source hashes](specs/generator-source-hashes.json) identify the pinned generator; [default identities](results/default-identity.json) identify the captured shipped code objects. See [REPRODUCE.md](REPRODUCE.md) for commands. Both task containers are stopped; [stop audit](results/stop-audit.json).','','Environment: immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; full ROCm CI run 46930039836; AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 with recorded source hashes; FlyDSL 0.4.0; /opt/rocm consumer prefix. The shipped default and generated branch use different pinned source revisions, as already recorded in the coordinator build-consistency TODO.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');print('REPORT_DONE',[(r['shape'],r['final_us'],r['final_vs_flydsl_paired_delta_us']) for r in shapes])
