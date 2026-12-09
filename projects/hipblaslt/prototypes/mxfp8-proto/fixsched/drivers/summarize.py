# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Validate complete paired sets; render the case-study row schema."""
from pathlib import Path
import json,sys,hashlib,statistics as st,re
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/fixsched/'
fly='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
rows=read(W/'specs/manifest.json')+read(W/'specs/small-manifest.json');summary=[];tables=[]
static={(r['shape'],r['label']):r for r in read(R/'static.json')}
for r in rows:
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
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass']
  assert set(d['check'])==set(variants)|{'flydsl'}
  for v in variants.values():
   assert v['spec'] in d['argv']
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
   q=d['check'][v['label']];assert not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 paired=lambda a,b:st.median(vals(a,b))
 spread=lambda a,b:max(vals(a,b))-min(vals(a,b))
 records=[];prev=None;noise=0
 lines=[f'## M={r["M"]} N={r["N"]} K={r["K"]}','','| Kernel | Produced by | Median µs | Paired Δ vs previous µs | Requires register weights? |','|---|---|---:|---:|---|']
 for q in r['path_rows']:
  n=q['label'];v=variants[n];p=W/q['kernel_path'];h=sha(p)
  if v.get('sha256'):
   assert h==v['sha256'];assert all(d['variants'][n]['source_sha256']==h for d in ds)
   a=static[(sh,n)];assert a['sha256']==h;assert not a['sites'] or a['generated_shipped_pattern']
  desc=q['description'];kind=q['produced_by'];delta=paired(n,prev) if prev else None;sp=spread(n,prev) if prev else None
  noise=max(noise,sp or 0);link=base+q['kernel_path'];req=q.get('requires_register_weights',False);why=q.get('reason','Generated library path uses LDS weights.')
  rec=dict(label=n,description=desc,produced_by=kind,median_us=med(n),paired_delta_vs_previous_us=delta,paired_delta_spread_us=sp,paired_delta_vs_flydsl_us=paired(n,'flydsl'),kernel_path=q['kernel_path'],kernel_url=link,source_sha256=v.get('sha256'),requires_register_weights=req,reason=why)
  records.append(rec);lines.append(f'| {desc} ([kernel]({link})) | {kind} | {med(n):.3f} | '+(f'{delta:+.3f}' if prev else '—')+f' | {"Yes" if req else "No"}: {why} |');prev=n
 final=r['final']; tuned=r['tuned_label']; current=r['current_final']
 controls=[]
 def control(a,b,description):
  v=variants[a]
  path=v['spec'].split(':')[1].removeprefix('/workspace/')
  controls.append(dict(label=a,before=b,description=description,median_us=med(a),paired_delta_us=paired(a,b),paired_delta_spread_us=spread(a,b),kernel_url=base+path,source_sha256=v['sha256']))
 schedule_parent=records[next(i for i,q in enumerate(records) if q['label']=='ring_step')-1]['label']
 control('fixed_rolled',schedule_parent,'Serial rolled whole-K schedule versus generated parent')
 control('specialized','fixed_rolled','Specialization with identical serial rolled K body')
 control('unroll','specialized','Unroll with no operand prefetch')
 control('ring','unroll','All-K operand issue versus serial unrolled issue')
 control('generic_ring','fixed_rolled','All-K ring/unroll while preserving generated dispatch')
 control('ring','generic_ring','Specialization with the identical all-K ring body')
 control('ring_step',schedule_parent,'Direct built ring step versus generated parent')
 entry=[]
 if r.get('entry_controls'):
  for a,b,description in [('register_weights','no_entry_register_weights','Opposite order: entry-fill before register lookahead'),('weight_lookahead','register_weights','Opposite order: register lookahead after entry-fill'),('no_entry_final','no_entry_register_weights','Register lookahead without entry-fill'),('weight_lookahead','no_entry_final','Entry-fill after register lookahead'),('entry_window','no_entry_register_weights','Selected combined entry-fill/window step'),('entry','epilogue','Early entry-fill with LDS weights'),('prefetch','entry','Cross-tile LDS prefetch with early entry-fill'),('no_entry_prefetch','epilogue','Cross-tile LDS prefetch without entry-fill')]:
   control(a,b,description);entry.append(controls[-1])
 for n in ['prod',tuned,final]:noise=max(noise,spread(n,'flydsl'))
 noise=max(noise,spread(final,current))
 power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 chain_noise=noise
 noise=max(noise,*(q['paired_delta_spread_us'] for q in controls))
 positive=[dict(label=q['label'],description=q['description'],paired_delta_us=q['paired_delta_vs_previous_us']) for q in records if q['paired_delta_vs_previous_us'] is not None and q['paired_delta_vs_previous_us']>chain_noise]
 lines += [f'| FlyDSL (vLLM config), [kernel]({fly}) | AITER shipped configuration | {med("flydsl"):.3f} | — | — |','',f'Default/tuned/final paired Δ vs FlyDSL: {paired("prod","flydsl"):+.3f} / {paired(tuned,"flydsl"):+.3f} / {paired(final,"flydsl"):+.3f} µs.','',f'Run-to-run noise: largest spread of chain/endpoints/current-final paired Δ is {chain_noise:.3f} µs; including dependency checks, {noise:.3f} µs. Three accepted orders; standard windows.' if phase=='std' else f'Run-to-run noise: {noise:.3f} µs; three accepted orders; 3 s sustained, last 2 s.','',f'Final − exact regw/current final: {paired(final,current):+.3f} µs. Maximum sampled power {power:.1f} W.','', '| Dependency / placement check | Median µs | Paired Δ vs named before µs | Spread µs | Before |','|---|---:|---:|---:|---|']
 for q in controls:lines.append(f'| {q["description"]} ([kernel]({q["kernel_url"]})) | {q["median_us"]:.3f} | {q["paired_delta_us"]:+.3f} | {q["paired_delta_spread_us"]:.3f} | `{q["before"]}` |')
 lines += ['', 'Decision for finding 1: the directly built `ring_step` replaces the serial-schedule/specialization/unroll/ring sequence. The serial body is a diagnostic control; its cost is included in the first step that recovers it. Generic-ring and serial-specialization controls distinguish the all-K scheduling dependency from independent dispatch specialization.','']
 if entry:
  q=next(q for q in entry if q['label']=='entry_window')
  assert q['paired_delta_us']<=noise, ('combined step loses beyond noise',sh,q)
  lines += [f'Decision for findings 2 and 3: apply the same combined weight-prefetch-lookahead + entry-fill step after the no-entry register-weight row at M={{4096,8192}}, N=32, K=1280. The selected step is {q["paired_delta_us"]:+.3f} µs here. Both opposite-order kernels and the no-entry prefetch path are fully validated in this paired set; no early entry-fill row remains. The combination captures the interaction without charging a window cost that is recovered only by entry-fill.','']
 lines += ['Other positive chain rows beyond this shape’s chain/endpoints noise: '+('; '.join(f'`{q["label"]}` {q["paired_delta_us"]:+.3f} µs' for q in positive) if positive else 'none')+'. These are flagged without further changes.','']
 tables += lines
 summary.append(dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],physical_gpu=7 if r['N']==32 and r['K']==1280 else 2,rows=records,dependency_checks=controls,default_us=med('prod'),tuned_label=tuned,tuned_us=med(tuned),final=final,final_us=med(final),flydsl_us=med('flydsl'),default_vs_flydsl_paired_delta_us=paired('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(final,'flydsl'),current_final_us=med(current),final_minus_current_paired_delta_us=paired(final,current),largest_paired_delta_spread_us=noise,chain_largest_paired_delta_spread_us=chain_noise,window_method='standard' if phase=='std' else '3 s sustained, last 2 s',power_max_w=power,accepted_orders=len(ds),slots=r['slots'],run_files=[str(p.relative_to(W)) for p in files],other_positive_rows_beyond_noise=positive,entry_fill_placement='combined with weight window after register weights' if entry else None))

assert len(summary)==4
stop=read(R/'final-stop-audit.json');assert stop['container_stopped'] and all(x['container_stopped'] for x in stop['containers'])
intro=['# Whole-K scheduling and entry-fill placement on MI355X','','All dimensions are hipBLASLt descriptors: M=weight rows, N=tokens, K=reduction. PyTorch Y[N,M] = X[N,K] @ W[M,K].T. All timing values below are from new complete paired sets, one per shape; no earlier timing is reused. Every chain row is a built kernel.','', 'The serial rolled control removes the generated PGR2 operand pipeline: each tile issues only its own global operands, fully waits for them with `vmcnt(0)`, synchronizes before LDS reads, and adds another barrier before reusing the stage. For K=1280/2048 this means 5/8 full global waits and 10/16 operand barriers. Unrolling removes the reuse barriers but still serializes each tile. The ring issues all K tiles of both operands/scales into distinct LDS stages before MFMAs, then uses partial global waits and retains only the last full global wait. It uses 5/8 operand barriers. See the schedule audit for exact source hashes and instruction counts.','', 'The serial control also inherits the all-K resource allocation (139264/163840/102400 LDS bytes and 272/264 VGPRs depending on shape), unlike the generated parent. The dispatch and unroll controls use those same descriptors, so their paired differences isolate their instruction changes. The schedule audit establishes serialization and resource differences; it does not apportion the initial regression between latency and occupancy.','', 'Finding 1: fold the fixed schedule, specialization and unroll into the directly emitted all-K ring step, the first step that recovers their cost. Ring storage requires distinct all-K stages and the corresponding whole-K issue/read body. A serial rolled body is not a prerequisite for specialization; it is a deliberately serialized diagnostic. Generic-ring versus fixed_rolled measures ring/unroll with generated dispatch retained, while ring versus generic-ring measures dispatch specialization with the same ring body. The emitted `ring_step` includes those dependencies and retains generated LDS weights and the stock epilogue.','', 'Findings 2 and 3: build both opposite-order candidates and select a single combined entry-fill/window step after register weights for M={4096,8192}, N=32, K=1280. This uses the exact final two-tile early fill and final operand issue order. Independently emitted no-entry cross-tile prefetch and activation-lookahead kernels precede it. The earlier inconsistent entry placement is eliminated in code; the timing tables come directly from the revised manifests.','', 'Full validation for every variant: strict FP32 at every distinct slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives, unmapped input head/tail guards, and hazard scan. Every new row is clean; generated parents retain their audited shipped patterns. Three rotated paired orders share X/SX/W/SW bytes with the FlyDSL vLLM comparator, rotate at least 400 MiB, and put sacrificial copies on both sides of the default. The foreign-VRAM/activity gate is checked before/after and sampled during runs. Standard windows are accepted only below 1330 W; otherwise the complete shape set switches to 3 s sustained windows, measuring the last 2 s.','', 'Environment: immutable ROCm full CI run 46930039836, ROCm 10.3.0.dev0, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock 38faae63e02b7050279a6897528409631a50b700, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0. Generated parent revision 0dc576dd7fcbe34f99044e09748805557abd2e05. Exact regw source basis 564c51014e0106f30022913a415c9f0e4d4c07fb; complete input source trees/hashes, parent/output diffs and original configurations accompany these results. Consumers use /opt/rocm. Physical GPUs 2 and 7 ran independently, one shape per GPU at a time. Both task containers are stopped.','', '| M | N | K | Default µs | Tuned µs | Final µs | FlyDSL µs | Final paired Δ µs | Chain noise µs |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|']
intro.insert(6, f'[Schedule audit]({base}specs/schedule-audit.json), [source parity]({base}specs/regw-source-parity.json), and [source lineage]({base}specs/lineage.json) record exact hashes and differences.')
for r in summary:intro.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} | {r["tuned_us"]:.3f} | {r["final_us"]:.3f} | {r["flydsl_us"]:.3f} | {r["final_vs_flydsl_paired_delta_us"]:+.3f} | {r["chain_largest_paired_delta_spread_us"]:.3f} |')
(W/'RESULTS.md').write_text('\n'.join([*intro,'',*tables]).rstrip()+'\n')
(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,source_basis_commit='564c51014e0106f30022913a415c9f0e4d4c07fb',generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',physical_gpus=[2,7],shapes=summary,static_audit='results/static.json',schedule_audit='specs/schedule-audit.json',lineage=['specs/lineage.json','specs/small-lineage.json'],container_stop_audit=stop),indent=2)+'\n')
print('SUMMARIZED',[(r['shape'],r['final_us']) for r in summary])
