# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Validate complete paired sets and render continuous tables and attribution."""
from pathlib import Path
import json,statistics as st,sys,re,hashlib
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text());commit=sys.argv[1]
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/unbundle/'
rows=read(W/'drivers/all-manifest.json');sources={(r['shape'],r['label']):r for r in read(W/'evidence/timed-sources.json')};configs={r['shape']:r for r in read(W/'evidence/flydsl-config-rows.json')['shapes']}
fly='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
summary=[];tables=[];optimizations=[]
anchors={'128_1280_4096':'attribution-priority','32_2048_5120':'attribution-priority','32_5120_1152':'attribution-split-k','32_5120_1792':'attribution-split-k','32_1280_4096':'attribution-short-k','32_1280_8192':'attribution-short-k','32_6144_25600':'attribution-large-m'}
med=lambda ds,n:st.median(d['timing'][n]['median_us'] for d in ds)
values=lambda ds,a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
paired=lambda ds,a,b:st.median(values(ds,a,b))
spread=lambda ds,a,b:max(values(ds,a,b))-min(values(ds,a,b))
for r in rows:
 files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{r["id"]}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds)>=3,r['shape'];copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3),(r['shape'],copies)
 for p,d in zip(files,ds):
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  traces=list(R.glob(p.stem+'-gate-attempt*.jsonl'));assert traces
  # The final passing trace is retained at its attempt number.
  gate=read(p.with_name(p.stem+'-gate.json'));assert gate['returncode']==0 and gate['foreign_vram_max']==0 and gate['foreign_gfx_ns_growth']==0 and gate.get('flydsl_drift',0)<=.02 and gate.get('own_workload_pids_max',1)<=1
  accepted=traces[-1] if len(traces)==1 else max(traces,key=lambda p:int(re.search(r'attempt(\d+)',p.name)[1]))
  ss=[json.loads(l) for l in accepted.read_text().splitlines()];assert max(sum(q['ours'] and q['vram']>0 for q in s['procs']) for s in ss)<=1,(r['shape'],p.name)
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass'];assert all(v['spec'] in d['argv'] for v in r['variants'])
  for v in r['variants']:
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
 vm={v['label']:v for v in r['variants']};records=[];prev=None;noise=0;sd=0
 lines=[f'## M={r["M"]} N={r["N"]} K={r["K"]}','','| Kernel | Produced by | µs | Paired Δ vs previous µs (% of Before) |','|---|---|---:|---:|']
 for q in r['path_rows']:
  n=q['label'];v=vm[n];src=sources[(r['shape'],n)];link=base+src['path'];h=v.get('sha256')
  if h:
   assert hashlib.sha256((W/src['path']).read_bytes()).hexdigest()==h
   for d in ds:assert d['variants'][n]['source_sha256']==h
  desc=q['original_description'];desc=re.sub(r'\[([^]]+)\]\(#[^)]+\)',r'\1',desc);desc=re.sub(r'\s*\(separate runs:[^)]*\)','',desc);desc=desc.replace('timed alongside the rows below, not paired with the row above','re-timed in this complete paired set').replace('(reference, not in the chain A body)','')
  if n=='prod':
   mt=re.search(r'_MT(\d+x\d+x\d+)_',src['kernel_name'])[1];desc=f'hipBLASLt default (`hipb_mm`, MT{mt}, selected-kernel replay)'
  elif 'Chain base' in desc:desc=desc.replace('Chain base, replaces the tuned kernel','Chain base')
  kind=q.get('original_produced_by',v.get('kind','hand-patched assembly'));kind='generated (TensileLite)' if 'TensileLite' in kind else kind
  delta=paired(ds,n,prev) if prev else None;pct=100*delta/med(ds,prev) if prev else None
  ns=spread(ds,n,prev) if prev else None;std=st.pstdev(values(ds,n,prev)) if prev else None
  if prev:noise=max(noise,ns);sd=max(sd,std)
  display=f'[{desc}](#{anchors[r["shape"]]})' if kind=='hand-patched assembly' else desc
  lines.append(f'| {display} ([kernel]({link})) | {kind} | {med(ds,n):.3f} | '+(f'{delta:+.3f} ({pct:+.1f}%)' if prev else '—')+' |')
  rec=dict(label=n,description=desc,produced_by=kind,median_us=med(ds,n),paired_delta_vs_previous_us=delta,paired_percent_of_before=pct,paired_delta_spread_us=ns,paired_delta_sd_us=std,paired_delta_vs_flydsl_us=paired(ds,n,'flydsl'),source_sha256=h,kernel_path=src['path'],kernel_url=link,source_identity=src)
  records.append(rec)
  if prev and kind=='hand-patched assembly':optimizations.append(dict(M=r['M'],N=r['N'],K=r['K'],label=n,attribution_anchor=anchors[r['shape']],optimization=desc.removeprefix('+ '),before_label=prev,before_us=med(ds,prev),after_us=med(ds,n),paired_delta_us=delta,paired_percent_of_before=pct,paired_delta_spread_us=ns,kernel_url=link))
  prev=n
 final=r['final'];tuned=next(q['label'] for q in r['path_rows'] if 'tuned-kernels' in q['original_description']);noise=max(noise,*(spread(ds,n,'flydsl') for n in ['prod',tuned,final]));sd=max(sd,*(st.pstdev(values(ds,n,'flydsl')) for n in ['prod',tuned,final]));power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 lines+= [f'| FlyDSL (vLLM config), [kernel]({fly}) | AITER shipped configuration | {med(ds,"flydsl"):.3f} | — |','',f'hipBLASLt default vs FlyDSL paired Δ: {paired(ds,"prod","flydsl"):+.3f} µs; tuned vs FlyDSL: {paired(ds,tuned,"flydsl"):+.3f} µs; final vs FlyDSL: {paired(ds,final,"flydsl"):+.3f} µs.','',f'Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ across accepted orders is {noise:.3f} µs (largest population SD {sd:.3f} µs). Accepted orders: {len(ds)}; sacrificial-copy spread: {copies:.3f} µs.','',f'Maximum sampled power: {power:.1f} W. Window method: '+('3 s sustained, final 2 s measured' if phase=='long' else 'standard windows')+f'. Rotating slots: {r["slots"]}; minimum distinct operand rotation: {min(q["rotation_MiB"] for d in ds for q in d["slot_check"].values()):.3f} MiB.','',f'Exact FlyDSL vLLM configuration: `{configs[r["shape"]]["csv_row"]["kernelName"]}`.','']
 tables+=lines
 summary.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],rows=records,default_us=med(ds,'prod'),tuned_label=tuned,tuned_us=med(ds,tuned),final=final,final_us=med(ds,final),flydsl_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=paired(ds,'prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(ds,tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(ds,final,'flydsl'),largest_paired_delta_spread_us=noise,largest_paired_delta_sd_us=sd,sacrificial_copy_spread_us=copies,slots=r['slots'],accepted_orders=len(ds),run_files=[str(p.relative_to(W)) for p in files],power_max_w=power,window_method='3s sustained, last2s' if phase=='long' else 'standard',flydsl_config=configs[r['shape']],telemetry=[d['telemetry'] for d in ds]))
assert len(summary)==7,len(summary)
assert len(read(W/'evidence/frozen-final-equality.json'))==7 and all(q['same'] for q in read(W/'evidence/frozen-final-equality.json'))
assert len(read(W/'evidence/intended-path-checks.json'))==4 and all(q['intended_body_entered'] for q in read(W/'evidence/intended-path-checks.json'))
assert read(R/'final-stop-audit.json')['container_stopped']
for r in rows:
 for v in r['variants']:
  if v.get('sha256') and v.get('kind')=='hand-patched assembly':
   h=read(R/'hazards'/f'{v["label"]}-{r["shape"]}.json');assert h['sites']==0 and h['pk_f32_invalid_opsel']==0,(r['shape'],v['label'],h['sites'])
lines=['# Unbundled MI355X optimization chains','','All requested bundles, including the smaller shapes, are split and re-timed. Every chain retains its original final source bytes. The adjacent values measure the stated concrete edits and dependencies; source inspection corrected several historical bundle labels.','',W.joinpath('INTERPRETATION.md').read_text().split('\n',2)[2].strip(),'','## Paired endpoints','','| M | N | K | Default µs (Δ vs FlyDSL) | Tuned µs (Δ vs FlyDSL) | Final µs (Δ vs FlyDSL) | FlyDSL µs |','|---:|---:|---:|---:|---:|---:|---:|']
for r in summary:lines.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} ({r["default_vs_flydsl_paired_delta_us"]:+.3f}) | {r["tuned_us"]:.3f} ({r["tuned_vs_flydsl_paired_delta_us"]:+.3f}) | {r["final_us"]:.3f} ({r["final_vs_flydsl_paired_delta_us"]:+.3f}) | {r["flydsl_us"]:.3f} |')
lines+=['','## Measurement and validation','','Each shape uses one accepted complete paired run set on physical GPU 7, three rotated orders, at least 400 MiB of distinct X/SX/W/SW operands and sacrificial copies on both sides of production. All rows pass strict FP32 validation on every rotated slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives and input head/tail guards. Numeric-sentinel checks verify that the two generic-prologue and two parent-prologue prerequisites actually execute their intended bodies. Generated baselines retain the previously audited identical shipped hazard patterns; every new hand patch and every frozen hand-patched descendant scans clean.','', 'Standard windows are used first. A maximum sampled power of at least 1330 W, 95% of the 1400 W limit, triggers a complete repeat with 3 s sustained windows measuring the final 2 s. Every accepted order passes foreign VRAM/activity, a maximum-one-own-workload check and 2% FlyDSL drift gates. Initially overlapping sets for M=5120 N=32 K=2048 and M=4096 N=32 K=1280 were quarantined and completely repeated. Faulting adapter attempts and incorrect unpadded scope experiments contribute no timing value.','', 'The pinned environment is ROCm 10.3.0.dev0 full CI run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock torch 2.16.0a0+rocm10.3.0a20261127, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL 0.4.0. All consumers use /opt/rocm. Kernel source hashes, parent hashes, diffs, generated launch identities and exact selected-function disassemblies are in [the source ledger](evidence/timed-sources.json). These assembly results are hand-patched prototypes; the default row replays the exact kernel selected by a fresh hipb_mm capture. GPU graph timings exclude host-side API/heuristic overhead. The owned container was stopped after validation.','',*tables,'## Per-optimization values','','The percentage is the paired Δ divided by the median Before time. Positive values increase latency. The full path is retained, including slower prerequisites that later steps require.','','| M | N | K | Optimization | Before µs | After µs | Paired Δ µs (% of Before) |','|---:|---:|---:|---|---:|---:|---:|']
for q in optimizations:lines.append(f'| {q["M"]} | {q["N"]} | {q["K"]} | [{q["optimization"]}](#{q["attribution_anchor"]}) ([kernel]({q["kernel_url"]})) | {q["before_us"]:.3f} | {q["after_us"]:.3f} | {q["paired_delta_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%) |')
(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fc',default_measurement='fresh hipb_mm capture selected-kernel replay',frozen_final_equality=read(W/'evidence/frozen-final-equality.json'),shapes=summary,optimizations=optimizations,intended_path_checks=read(W/'evidence/intended-path-checks.json'),environment=read(R/'full-ci-install-audit.json'),aiter_source_audit=read(R/'aiter-source-check.json'),container_stop_audit=read(R/'final-stop-audit.json'),excluded_sets=['results/diagnostic-initial','results/diagnostic-overlap'],attribution_notes='INTERPRETATION.md'),indent=2)+'\n');print('SUMMARIZED',len(summary),'shapes',len(optimizations),'optimization rows')
