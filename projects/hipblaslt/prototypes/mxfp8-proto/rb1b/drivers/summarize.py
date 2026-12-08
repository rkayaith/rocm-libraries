# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,statistics as st,sys,hashlib,re
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text());commit=sys.argv[1]
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/rb1b/'
manifest=read(W/'specs/manifest.json');sources={(r['shape'],r['label']):r for r in read(W/'evidence/timed-sources.json')};ports={(r['M'],r['label']):r for r in read(W/'evidence/ports.json') if 'source' in r};summary=[];tables=[];optimizations=[]
med=lambda ds,n:st.median(d['timing'][n]['median_us'] for d in ds)
values=lambda ds,a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
paired=lambda ds,a,b:st.median(values(ds,a,b))
spread=lambda ds,a,b:max(values(ds,a,b))-min(values(ds,a,b))
fly='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
for r in manifest:
 files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{r["id"]}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds)>=3
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 for p,d in zip(files,ds):
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1 and g['flydsl_drift']<=.02
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass'];assert all(v['spec'] in d['argv'] for v in r['variants'])
  for v in r['variants']:
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
 records=[];prev=None;noise=0;sd=0;lines=[f'## hipBLASLt M={r["M"]} N={r["N"]} K={r["K"]}','','| Kernel | Produced by | µs | Paired Δ vs previous µs (% of Before) |','|---|---|---:|---:|']
 for q,v in zip(r['path_rows'],r['variants']):
  n=v['label'];src=sources[(r['shape'],n)];link=base+src['path'];h=v.get('sha256');desc=q.get('original_description',v.get('description',n));desc=re.sub(r'\[([^]]+)\]\(#[^)]+\)',r'\1',desc)
  if r['M']==25600 and n=='n25600_tuned':desc='`tuned-kernels`: recovered MT128x32x256, PGR2 configuration regenerated with branch-default PostLoopStoreInNll=1'
  kind=q.get('original_produced_by',v.get('kind','hand-patched assembly'));kind='generated (TensileLite branch defaults, PostLoopStoreInNll=1)' if 'TensileLite' in kind else kind
  if n=='prod':desc=f'hipBLASLt default (`hipb_mm`, selected-kernel replay, MT{re.search(r"_MT(\d+x\d+x\d+)_",src["kernel_name"])[1]})'
  if h:
   assert hashlib.sha256((W/src['path']).read_bytes()).hexdigest()==h
   assert all(d['variants'][n]['source_sha256']==h for d in ds)
  delta=paired(ds,n,prev) if prev else None;pct=100*delta/med(ds,prev) if prev else None;ns=spread(ds,n,prev) if prev else None;std=st.pstdev(values(ds,n,prev)) if prev else None
  if prev:noise=max(noise,ns);sd=max(sd,std)
  lines.append(f'| {desc} ([kernel]({link})) | {kind} | {med(ds,n):.3f} | '+(f'{delta:+.3f} ({pct:+.1f}%)' if prev else '—')+' |')
  pr=dict(ports.get((r['M'],n),{}))
  for field in ['source','diff','config','state','generated_raw_source']:
   if pr.get(field):pr[field+'_url']=base+pr[field]
  if src.get('parent_path'):pr['timed_parent_url']=base+src['parent_path'];pr['timed_parent_sha256']=src['parent_sha256']
  if src.get('diff'):pr['timed_diff_url']=base+src['diff']
  pr['timed_source_sha256']=h
  records.append(dict(label=n,description=desc,produced_by=kind,median_us=med(ds,n),paired_delta_vs_previous_us=delta,paired_percent_of_before=pct,paired_delta_spread_us=ns,paired_delta_sd_us=std,paired_delta_vs_flydsl_us=paired(ds,n,'flydsl'),source_sha256=h,kernel_path=src['path'],kernel_url=link,provenance=pr,source_identity=src))
  if prev and 'hand' in kind:optimizations.append(dict(M=r['M'],N=r['N'],K=r['K'],label=n,optimization=desc,before_label=prev,before_us=med(ds,prev),after_us=med(ds,n),paired_delta_us=delta,paired_percent_of_before=pct,paired_delta_spread_us=ns,kernel_url=link))
  prev=n
 final=r['final'];tuned=next(v['label'] for v in r['variants'] if 'tuned' in v['label']);noise=max(noise,*(spread(ds,n,'flydsl') for n in ['prod',tuned,final]));sd=max(sd,*(st.pstdev(values(ds,n,'flydsl')) for n in ['prod',tuned,final]));power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 lines+= [f'| FlyDSL (vLLM config), [kernel]({fly}) | AITER shipped configuration | {med(ds,"flydsl"):.3f} | — |','',f'Default vs FlyDSL: {paired(ds,"prod","flydsl"):+.3f} µs; tuned vs FlyDSL: {paired(ds,tuned,"flydsl"):+.3f} µs; final vs FlyDSL: {paired(ds,final,"flydsl"):+.3f} µs.','',f'Run-to-run noise: largest adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ spread is {noise:.3f} µs; largest population SD {sd:.3f} µs. {len(ds)} orders, sacrificial-copy spread {copies:.3f} µs. Maximum sampled power {power:.1f} W; '+('3 s sustained, final 2 s measured.' if phase=='long' else 'standard windows.'),'']
 if r.get('port_stopped'):lines+=['Chain stopped before '+r['port_stopped']+': '+r['stop_reason'],'']
 tables+=lines
 summary.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],rows=records,default_us=med(ds,'prod'),tuned_label=tuned,tuned_us=med(ds,tuned),final=final,final_us=med(ds,final),flydsl_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=paired(ds,'prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(ds,tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(ds,final,'flydsl'),largest_paired_delta_spread_us=noise,largest_paired_delta_sd_us=sd,sacrificial_copy_spread_us=copies,slots=r['slots'],accepted_orders=len(ds),run_files=[str(p.relative_to(W)) for p in files],power_max_w=power,window_method='3s sustained, last2s' if phase=='long' else 'standard',port_stopped=r.get('port_stopped'),stop_reason=r.get('stop_reason')))
assert len(summary)==3
ex=read(W/'evidence/exceptions.json') if (W/'evidence/exceptions.json').exists() else []
lines=['# rb1b branch-generator main chains','','Every generated parent comes from users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fcbe34f99044e09748805557abd2e05 with recovered configuration and branch-default PostLoopStoreInNll=1. PostLoopStoreInNll=0 was used only for intermediate validation; every final row is ported onto PostLoopStoreInNll=1 parents. The shipped hipBLASLt default and FlyDSL vLLM comparator retain the pinned develop CI environment. Exact source hashes, immediate parents and diffs are recorded per row.','', 'Every unique kernel, generator-parent and evidence URL resolves; the [link audit](results/link-audit.json) records the checks.','', 'Dimensions are hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T.','', 'Generated safety padding is explicit in [the generated hazard audit]('+base+'results/generated-hazard-audit.json): only hazard patterns without an identical frozen shipped example receive s_nop padding; recovered configuration and generator settings are unchanged. All hand patches scan clean. Every final generated parent and its descendants record PostLoopStoreInNll=1. No algorithm/tuning search was used.','', 'The PLSIN1 ports explicitly preserve cached persistent state and physical address layouts when entering original hand-written loops. Early reduction state lives outside the generated bias SRD; early partial panels survive the generated lane preamble; optimized prologues reconstruct the branch PRELOOP cache/SRD/soffset contract. Every generated row retains branch-default PLSIN1 code. These are compatibility corrections to each original optimization, recorded per row.', '', 'Each shape has one accepted paired run set on physical GPU4 with at least 400 MiB of distinct operand rotation, three rotated orders (six if sacrificial spread exceeds 1 µs), strict FP32 on every slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives and head/tail guards. Foreign activity and a maximum of one owned GPU workload are gated. Power at or above 1330 W requires a complete sustained repeat with 3 s windows and the final 2 s measured. Timings replay the kernel selected by fresh hipb_mm captures and exclude host heuristic overhead.','', 'The owned container was stopped after source export; [the stop audit]('+base+'results/final-stop-audit.json) records GPU4 idle, no active GPU workloads and root free space above the 50 GiB floor.','', 'Environment: ROCm 10.3.0.dev0 CI run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, Torch 2.16.0a0+rocm10.3.0a20261127, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0. All consumers use /opt/rocm; the installed-file and clean AITER audits are preserved. No investigated variants were rebuilt or timed, following the scope change.','',*tables]
if ex:lines+=['## Exceptions','',*['- hipBLASLt M='+str(x['M'])+' N='+str(x['N'])+' K='+str(x['K'])+': stopped before '+x['stopped_before']+'; last validated row '+x['last_validated']+'. '+x['reason'] for x in ex],'']
(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',default_measurement='fresh hipb_mm capture selected-kernel replay',shapes=summary,optimizations=optimizations,exceptions=ex,investigated_variants='omitted by explicit user scope change',environment=read(R/'full-ci-install-audit.json'),aiter_source_audit=read(R/'aiter-source-check.json'),generated_hazard_audit='results/generated-hazard-audit.json',container_stop_audit=read(R/'final-stop-audit.json'),container_stop_audit_url=base+'results/final-stop-audit.json',link_audit='results/link-audit.json'),indent=2)+'\n');print('SUMMARIZED',len(summary),len(optimizations))
