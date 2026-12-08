# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,statistics as st,sys,hashlib
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text());commit=sys.argv[1];base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/plsin2/'
rs=read(W/'specs/manifest.json');lineage=[r for r in read(W/'specs/lineage.json') if r['shape'] in {s['shape'] for s in rs}];out=[];tables=[]
for r in rs:
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{r["id"]}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds)>=3,r['shape'];copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3),(r['shape'],copies)
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 pair=lambda a,b:st.median(vals(a,b));spread=lambda a,b:max(vals(a,b))-min(vals(a,b));sd=lambda a,b:st.pstdev(vals(a,b))
 for p,d in zip(files,ds):
  g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values());assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
 for mode in ['head','tail','negative']:
  vd=read(R/'validation'/f'{r["id"]}-{mode}.json');assert vd['validation_pass'];assert all(v['spec'] in vd['argv'] for v in r['variants'])
  for v in r['variants']:
   if v.get('sha256'):assert vd['variants'][v['label']]['source_sha256']==v['sha256']
 default=next(q for q in read(W/'specs/default-kernel-identity.json') if q['shape']==r['shape']);records=[];prev=None;noise=0
 tables += [f'## M={r["M"]} N={r["N"]} K={r["K"]}','','| Kernel | Produced by | µs | Paired Δ vs previous µs |','|---|---|---:|---:|']
 for ix,(q,v) in enumerate(zip(r['path_rows'],r['variants'])):
  if ix==r['primary_rows']:
   tables += ['', 'PLSIN0 reference rows from rb4, measured in this same paired run set.', '', '| Kernel | Produced by | µs | Paired Δ vs previous reference row µs |', '|---|---|---:|---:|'];prev=None
  n=v['label'];path=default['path'] if n=='prod' else q['kernel_path'];h=v.get('sha256');lr=next((x for x in lineage if x['shape']==r['shape'] and x['label']==n),None)
  if h:
   assert hashlib.sha256((W/path).read_bytes()).hexdigest()==h
   assert all(d['variants'][n]['source_sha256']==h for d in ds)
  delta=pair(n,prev) if prev else None;ns=spread(n,prev) if prev else None
  if prev:noise=max(noise,ns)
  rec=dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=delta,paired_percent_of_before=100*delta/med(prev) if prev else None,paired_delta_spread_us=ns,paired_delta_sd_us=sd(n,prev) if prev else None,paired_delta_vs_flydsl_us=pair(n,'flydsl'),kernel_path=path,kernel_url=base+path,source_sha256=h if h else default['disassembly_sha256'],source_identity=lr if lr else default,launch_spec=v['spec'],provenance=lr)
  records.append(rec);tables.append(f'| {q["description"]} ([kernel]({base+path})) | {q["produced_by"]} | {med(n):.3f} | '+(f'{delta:+.3f} ({100*delta/med(prev):+.1f}%)' if prev else '—')+' |');prev=n
 final=r['final'];tuned=r.get('tuned_label');endpoints=['prod',final]+([tuned] if tuned else []);noise=max(noise,*(spread(n,'flydsl') for n in endpoints));power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 flyurl='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
 tables += [f'| FlyDSL (vLLM config), [kernel]({flyurl}) | AITER shipped config | {med("flydsl"):.3f} | — |','',f'Paired Δ vs FlyDSL: default {pair("prod","flydsl"):+.3f} µs; tuned '+(f'{pair(tuned,"flydsl"):+.3f} µs' if tuned else '—')+f'; final {pair(final,"flydsl"):+.3f} µs.','',f'Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ is {noise:.3f} µs; accepted orders {len(ds)}; sacrificial-copy spread {copies:.3f} µs. Maximum sampled power {power:.1f} W. Window method: '+('3 s sustained, last 2 s measured' if phase=='long' else 'standard windows')+'.','']
 s=dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],rows=records[:r['primary_rows']],reference_rows=records[r['primary_rows']:],reference_paired_vs_plsin1=[dict(label=x['label'],paired_delta_plsin1_minus_plsin0_us=pair(x['label'].removeprefix('rb4_ref_'),x['label']),paired_delta_spread_us=spread(x['label'].removeprefix('rb4_ref_'),x['label'])) for x in records[r['primary_rows']:]],default_us=med('prod'),tuned_label=tuned,tuned_us=med(tuned) if tuned else None,final=final,final_us=med(final),flydsl_us=med('flydsl'),default_vs_flydsl_paired_delta_us=pair('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=pair(tuned,'flydsl') if tuned else None,final_vs_flydsl_paired_delta_us=pair(final,'flydsl'),largest_paired_delta_spread_us=noise,sacrificial_copy_spread_us=copies,slots=r['slots'],accepted_orders=len(ds),run_files=[str(p.relative_to(W)) for p in files],power_max_w=power,window_method='3s sustained, last2s' if phase=='long' else 'standard',default_kernel=default,flydsl_config=next(x for x in read(W/'specs/flydsl-config.json') if x['shape']==r['shape']),telemetry=[d['telemetry'] for d in ds],largest_paired_delta_sd_us=max(sd(a,b) for a,b in [(v['label'],r['variants'][i-1]['label']) for i,v in enumerate(r['variants']) if i]+[(n,'flydsl') for n in endpoints]))
 out.append(s)
assert read(R/'final-stop-audit.json')['container_stopped'];assert len(out)==2
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',generator_branch='users/liu-yiqian/subtile-lsu-odd-wavetile',dimensions='hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T',physical_gpu=3,shapes=out,provenance=lineage,static_audit=read(R/'static.json'),source_preflight=read(R/'source-preflight.json'),environment=read(R/'full-ci-install-audit.json'),aiter_source_audit=read(R/'aiter-source-check.json'),container_stop_audit=read(R/'final-stop-audit.json'),scope='Two complete PLSIN1 chains with all rb4 PLSIN0 hand rows timed in the same per-shape paired run sets; no investigated variants',root_cause='Our hand port restored scalar StreamK state but left cached VGPR state stale; the PLSIN1 shared epilogue reads cached v1/v6 and entered partial/deferred reduction paths. Restoring cached v1-v6 makes both guarded hand ports pass. Unmodified generated parents pass independently.',debug_registers=read(R/'debug-registers.json'))
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lead=['# PLSIN1 chains on MI355X','','Both complete chains now use the branch-default PostLoopStoreInNll=1 generated parents. The original parent kernels validate; the faults came from our hand-port epilogue state. Each rebuilt chain and every rb4 PLSIN0 hand-row reference were validated and measured together in one paired run set per shape. No generator defect was found.','',result['dimensions']+'.','','| M | N | K | Default µs | Tuned µs | Final PLSIN1 µs | Final PLSIN0 reference µs | FlyDSL µs | Paired final PLSIN1 − PLSIN0 µs |','|---:|---:|---:|---:|---:|---:|---:|---:|']
for s in out:
 ref=next(x for x in s['reference_rows'] if x['label']=='rb4_ref_'+s['final']);delta=next(x for x in s['reference_paired_vs_plsin1'] if x['label']==ref['label'])
 lead.append(f"| {s['M']} | {s['N']} | {s['K']} | {s['default_us']:.3f} | {s['tuned_us']:.3f} | {s['final_us']:.3f} | {ref['median_us']:.3f} | {s['flydsl_us']:.3f} | {delta['paired_delta_plsin1_minus_plsin0_us']:+.3f} |")
lead += ['', 'The old port restored SGPR ItersPerTile and the single-contribution state but omitted the cached VGPRs used by the branch epilogue. The M4096 N128 register dump found v1=1552 (expected 5), v5=0 (expected 256), v6=256 (expected one complete contribution). The shared epilogue treated these as an unfinished tile and split reduction, then wrote through invalid workspace state. The corrected port restores v1-v6 before entering the unchanged branch shared epilogue, including v6=1. Lean-epilogue children keep their existing direct-store optimization and inherit the PLSIN1 generated ancestor.', '', 'Both unmodified generated parents pass independent strict unmapped-tail, determinism and stress checks. Both original guarded hand ports fail with return code 134; their exact sources, initial fault logs and register debug are retained. Both corrected guarded hand ports pass the same checks. This is a hand-port state defect, so there is no failing generator configuration to report.', '', 'Every timed source passed full strict FP32 validation, 20 bitwise repeats, 300 stress launches, wrong-scale negative checks and unmapped head/tail input guards. Each timing set rotates at least 400 MiB of distinct X/SX/W/SW slots. Paired orders, sacrificial copies, activity checks and power-window selection follow the assigned chainset method. Source hashes, raw generated ancestors, configurations, exact adjacent diffs and padding audits are in specs/lineage.json and results/. All generator files match the pinned revision without working-tree edits. Shipped hipBLASLt default and FlyDSL vLLM configuration are retained.', '', 'Raw local resource records and SSH setup remain in the task workspace; public artifacts omit lab host identifiers. The task-owned container is stopped.', '']
(W/'RESULTS.md').write_text('\n'.join(lead+tables))
print('SUMMARIZED',len(out))
