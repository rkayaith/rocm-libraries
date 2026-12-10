# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Publish only a source-pinned, fully validated fused final and paired path."""
from pathlib import Path
import json,statistics as st,hashlib,sys,math
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();r=read(W/'specs/final-chain.json')[0];url=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/n2048chk/'
files=[R/f'final-chain-long-r{i}.json' for i in [1,2,3]];ds=[read(p) for p in files];variants={v['label']:v for v in r['variants']};labels=set(variants)|{'flydsl'}
def pair(data,a,b):
 xs=[q['timing'][a]['median_us']-q['timing'][b]['median_us'] for q in data];return dict(paired_delta_us=st.median(xs),paired_spread_us=max(xs)-min(xs),order_deltas_us=xs)
med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
static={q['label']:q for q in read(R/'final-chain-static.json')}
for n,v in variants.items():
 if n=='prod':continue
 assert sha(W/path(v))==v['sha256']==static[n]['sha256'] and static[n]['sites']==0,n
for p,d in zip(files,ds):
 assert d['slots']==26 and set(d['timing'])==labels|{'sacL','sacR'} and set(d['check'])==labels|{'sacL','sacR'}
 assert all(q['ok'] and q['deterministic'] and (n=='flydsl' or q['repeat']==20) and q['stress_launches']==300 and q['stress_mismatches']==0 for n,q in d['check'].items())
 assert all(q['rotation_MiB']>=400 and all(q[k]==26 for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
 assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
 for n,v in variants.items():
  assert v['spec'] in d['argv']
  if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256'],n
 g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
for mode in ['head','tail','negative']:
 d=read(R/'validation'/f'final-chain-{mode}.json');assert d['validation_pass'] and set(d['check'])==labels
 assert all(not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
 for n,v in variants.items():
  assert v['spec'] in d['argv']
  if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
# Strong checks identify exact source bytes, not labels alone.
strong=[];final_counts=dict(strict=0,stress=0)
for order in ['forward','reverse','random-load']:
 p=R/f'extended-repair-{order}.json';d=read(p);g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 for n,q in d['check'].items():
  assert q['ok'] and q['deterministic'] and q['stress_mismatches']==0
  if n!='flydsl':assert q['strict_slot_checks']==78000 and q['stress_launches']==50000 and d['variants'][n]['source_sha256']==variants[n]['sha256']
 q=d['check'][r['final']];final_counts['strict']+=q['strict_slot_checks'];final_counts['stress']+=q['stress_launches'];strong.append(str(p.relative_to(W)))
seeds=[]
for seed in [1,7,31,123,2048]:
 p=R/f'extended-final-seed{seed}.json';d=read(p);g=read(p.with_name(p.stem+'-gate.json'));q=d['check'][r['final']];assert g['pass_'] and g['seed']==seed and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 assert q['ok'] and q['deterministic'] and q['strict_slot_checks']==78000 and q['stress_launches']==30000 and q['stress_mismatches']==0 and d['variants'][r['final']]['source_sha256']==variants[r['final']]['sha256'];final_counts['strict']+=q['strict_slot_checks'];final_counts['stress']+=q['stress_launches'];seeds.append(str(p.relative_to(W)))
route=read(R/'extended-final-route.json');rg=read(R/'extended-final-route-gate.json');assert rg['pass_'] and all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in route['check'].values());assert route['check']['guarded_fused_route']['bitwise_equal_frozen'];assert route['variants'][r['final']]['source_sha256']==variants[r['final']]['sha256']
neg=read(R/'extended-final-route-negative.json');ng=read(R/'extended-final-route-negative-gate.json');assert ng['returncode']==0 and ng['foreign_vram_max']==0 and ng['foreign_gfx_ns_growth']==0 and not neg['check']['negative_route_guard']['ok']
root=read(R/'root-cause-proof.json');assert root['cause_reproduced'] and root['passing_orders']==3
stop=read(R/'final-stop-audit.json');release=read(R/'final-gpu-release.json');assert stop['container_stopped'] and release['busy']==0 and release['vram_bytes']<400000000
# Keep original isolation as diagnostic measurements; no unsafe kernel is promoted.
a=read(W/'specs/unaligned-chain.json')[0];ads=[]
for i in [1,2,3]:
 p=R/f'unaligned-chain-long-r{i}.json';d=read(p);assert read(p.with_name(p.stem+'-gate.json'))['pass_'];assert all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values());ads.append(d)
original_variants={v['label']:v for v in a['variants']}
for d in ads:
 for n,v in original_variants.items():
  if n!='prod':assert sha(W/path(v))==v['sha256']==d['variants'][n]['source_sha256']
contrasts={k:dict(**pair(ads,x,y),after_label=x,before_label=y,after_kernel_url=url+path(original_variants[x]),before_kernel_url=url+path(original_variants[y])) for k,x,y in [('terminal_store','direct_terminal','epilogue_overlap'),('byte_scale_reads','epilogue_overlap_unaligned','epilogue_overlap'),('byte_reads_plus_direct_store','direct_terminal_unaligned','epilogue_overlap'),('previous_final_regression','epilogue_overlap','previous_final')]}
deps={'preshuffle_lds':'preshuffle-to-registers requires the separately validated COL16_4R16 layout.','n2048b-original-chain_Px4':'whole-line-output-store consumes this paired-store scalar address and lane map.','decoupled_barriers':'prefetch-lookahead and later scale/ring scheduling use this whole-K loop and publication/reuse frontier.','n2048b-final1_e3ws':'lds-ring and wide copies retain the specialized entry and private weight SRDs.','widerow-JN-fwd_w1f_fixed':'compact-scales retains this weights-first global-request order.'}
rows=[];prev=None
for q in r['path_rows']:
 n=q['label'];e=pair(ds,n,prev) if prev else {};z=dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=e.get('paired_delta_us'),paired_delta_spread_us=e.get('paired_spread_us'),paired_percent_of_before=st.median(100*(d['timing'][n]['median_us']-d['timing'][prev]['median_us'])/d['timing'][prev]['median_us'] for d in ds) if prev else None,paired_delta_vs_flydsl_us=pair(ds,n,'flydsl')['paired_delta_us'],kernel_url=url+q['kernel_path'],source_sha256=sha(W/q['kernel_path']))
 if q.get('correctness_fix'):z['correctness_fix']=q['correctness_fix']
 if prev and z['paired_delta_vs_previous_us']>0:
  assert n in deps or z['paired_delta_vs_previous_us']<=z['paired_delta_spread_us'],('unexplained loss',n,z)
  z['required_by']=deps.get(n,'The measured cost is within paired noise; the step is retained.')
 rows.append(z);prev=n
assert rows[-1]['label']==r['final']
noise=max([pair(ds,n,'flydsl')['paired_spread_us'] for n in variants]+[q['paired_delta_spread_us'] or 0 for q in rows]);removals={k:pair(ds,r['final'],n) for k,n in r.get('final_removal_controls',{}).items()}
shape=dict(shape='2048_5120_1152',M=1152,N=2048,K=5120,physical_gpu=7,rows=rows,removed_rows=[],default_us=med('prod'),tuned_us=med(r['tuned_label']),final_us=med(r['final']),flydsl_us=med('flydsl'),tuned_label=r['tuned_label'],final=r['final'],default_vs_flydsl_paired_delta_us=pair(ds,'prod','flydsl')['paired_delta_us'],tuned_vs_flydsl_paired_delta_us=pair(ds,r['tuned_label'],'flydsl')['paired_delta_us'],final_vs_flydsl_paired_delta_us=pair(ds,r['final'],'flydsl')['paired_delta_us'],previous_final_us=med('previous_final_fixed'),final_vs_previous_final=pair(ds,r['final'],'previous_final_fixed'),historical_previous_final_us=18.767,largest_paired_delta_spread_us=noise,window_method='3 s sustained, last 2 s',accepted_orders=3,slots=26,power_max_w=max(d['telemetry']['power_w']['max'] for d in ds),run_files=[str(p.relative_to(W)) for p in files],final_removal_controls=removals,fused_store_eligibility=('All 198 tiles, including nine 32-token tail tiles, use the generated fused arm; D SRD num_records clips stores to valid rows.' if r.get('fused_tail') else '189 full tiles use the generated fused arm; nine tail tiles use the clipped generic arm.'),runtime_fused_evidence='results/extended-final-route.json')
assert shape['final_vs_flydsl_paired_delta_us'] < 0, 'A final slower than FlyDSL is ineligible'
investigations={}
for tag,base in [('fused-tuning','epilogue_overlap_fixed'),('operand-priority','epilogue_overlap_fixed'),('memory-tuning','fused_overlap_pack'),('fused-tail','fused_overlap_pack'),('vgpr-handoff','fused_tail')]:
 ir=read(W/f'specs/{tag}.json')[0];ids=[];runs=[]
 for i in [1,2,3]:
  p=R/f'{tag}-long-r{i}.json';d=read(p);g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0;ids.append(d);runs.append(str(p.relative_to(W)))
  assert all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
  for v in ir['variants']:
   if v['label']!='prod':assert sha(W/path(v))==v['sha256']==d['variants'][v['label']]['source_sha256']
 investigations[tag]=dict(base_label=base,run_files=runs,comparisons={v['label']:dict(**pair(ids,v['label'],base),median_us=st.median(d['timing'][v['label']]['median_us'] for d in ids),kernel_url=url+path(v)) for v in ir['variants'] if v['label']!='prod'})
vgpr=investigations['vgpr-handoff']['comparisons']
assert all(vgpr[n]['paired_delta_us']>=-vgpr[n]['paired_spread_us'] for n in ['fused_tail_vgpr_postcopy','fused_tail_vgpr_overlap']), 'A terminal handoff improvement remains unresolved'
# Historical rejects remain separate from accepted final validation.
extended=[];failures=[];strict=stress=0
for p in sorted(R.glob('extended-*.json')):
 if p.stem.endswith('-gate'):continue
 gp=p.with_name(p.stem+'-gate.json')
 if not gp.exists():continue
 d=read(p);g=read(gp)
 if not isinstance(d.get('check'),dict):continue
 checks={}
 for n,q in d['check'].items():
  if not isinstance(q,dict):continue
  strict+=q.get('strict_slot_checks',0);stress+=q.get('stress_launches',0);checks[n]={k:q[k] for k in ['ok','deterministic','strict_slot_checks','stress_launches','stress_mismatches','failing_slot','failing_round','slot_result'] if k in q}
  if not q.get('ok') or q.get('stress_mismatches'):failures.append(dict(run_file=str(p.relative_to(W)),label=n,check=checks[n],gate=g))
 extended.append(dict(run_file=str(p.relative_to(W)),gate=g,checks=checks))
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions; PyTorch Y[N,M]=X[N,K]@W[M,K].T',physical_gpus=[7],shapes=[shape],complete_paired_set=True,short_validation=dict(head=True,tail=True,negative=True),root_cause=root,original_diagnostic_contrasts=contrasts,tuning_investigations=investigations,final_validation=dict(strong_run_files=strong,seed_run_files=seeds,strict_slot_checks=final_counts['strict'],stress_launches=final_counts['stress'],route_positive='results/extended-final-route.json',route_negative='results/extended-final-route-negative.json'),extended_validation=dict(attempts=extended,retained_strict_slot_checks=strict,retained_stress_launches=stress,failures=failures),container_stop_audit=stop,gpu_release_audit=release)
def clean(x):
 if isinstance(x,float) and not math.isfinite(x):return None
 if isinstance(x,dict):return {k:clean(v) for k,v in x.items()}
 if isinstance(x,list):return [clean(v) for v in x]
 return x
(W/'results.json').write_text(json.dumps(clean(result),indent=2,allow_nan=False)+'\n')
lines=['# n2048chk: DONE','',f'- Correct fused final: **{shape["final_us"]:.3f} µs**, paired **{shape["final_vs_flydsl_paired_delta_us"]:+.3f} µs** versus FlyDSL ({shape["flydsl_us"]:.3f} µs).',f'- Corrected previous direct-store control: {shape["previous_final_us"]:.3f} µs; final − control = {shape["final_vs_previous_final"]["paired_delta_us"]:+.3f} µs (spread {shape["final_vs_previous_final"]["paired_spread_us"]:.3f}). The prior 18.767 µs value is historical; the current comparison is paired.','- hipBLASLt descriptor M=1152, N=2048, K=5120. PyTorch Y[N,M]=X[N,K]@W[M,K].T. Physical GPU 7 only.','', 'The root cause is a preloop register-lifetime overlap. Wide-row activation setup uses v191 after issuing W(1) into v160:191. Early completion can corrupt address scratch; subsequent scratch writes can corrupt the weight word. The preceding ring row computes that scratch before W(1). This matches the earliest observed failure at wide-row-activation-copies. The repair uses the free v194 scratch; waits, PLR and the fused store remain unchanged.','', 'Forcing W(1) completion before old scratch produces 450482 wrong elements at round 0 in every tested order. The identical forced completion with disjoint scratch passes 234k strict checks and 150k stress launches; the ordinary fused repair passes the same totals. Independently, deferring only the W(1) tail load until scratch finishes also passes all three orders. Targeted arrival replays reproduce pointer/weight corruption; they do not match the exact first saved bit pattern. The first retained intermittent failure affects one interior wave (tokens 864–959, features 960–991), so clipped tail stores do not explain it.','', '| Kernel | Median µs | Paired Δ vs previous µs (% of Before) | Paired Δ vs FlyDSL µs | Required by |','|---|---:|---:|---:|---|']
for q in rows:
 delta='—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';lines.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {q.get("required_by","—")} |')
lines += [f'| FlyDSL (vLLM configuration) | {shape["flydsl_us"]:.3f} | — | — | — |','',f'Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. Three accepted orders; 3-second sustained windows measured over the last 2 seconds; 26 distinct X/SX/W/SW slots above 400 MiB. Maximum sampled power {shape["power_max_w"]:.0f} W. Assembly graph replay excludes host API and heuristic overhead.','',shape['fused_store_eligibility'],'', '| Original diagnostic isolation (After − Before) | Paired Δ µs | Spread µs |','|---|---:|---:|']
for n,q in contrasts.items():lines.append(f'| {n}: [{q["after_label"]}]({q["after_kernel_url"]}) − [{q["before_label"]}]({q["before_kernel_url"]}) | {q["paired_delta_us"]:+.3f} | {q["paired_spread_us"]:.3f} |')
lines += ['', f'Terminal VGPR accumulator handoff was validated and paired against this fused final. Postcopy changes latency by {vgpr["fused_tail_vgpr_postcopy"]["paired_delta_us"]:+.3f} µs (spread {vgpr["fused_tail_vgpr_postcopy"]["paired_spread_us"]:.3f}); overlapped copies give {vgpr["fused_tail_vgpr_overlap"]["paired_delta_us"]:+.3f} µs (spread {vgpr["fused_tail_vgpr_overlap"]["paired_spread_us"]:.3f}). Neither improves the final. Other endpoint checks of input cache bypass, terminal setup specialization and operand-read priority gave no meaningful gain; raw paired results are indexed in results.json.']
lines += ['', 'The original source set reproduces the +0.306 µs regression. The direct swap recovers about half; SA byte reads alone give a small gain. These are diagnostic results because the sources retain the scratch defect. SB alignment and PLR are unchanged in the byte-read controls. The final keeps the generated fused store. Direct BF16 packing and output-address overlap reduce its cost; masked tail eligibility reuses the existing clipped D SRD.','',f'- Every final-path kernel passes strict FP32 at all 26 slots, 20x determinism, 300 stress launches, wrong-scale negative probes, input head/tail guards and a clean CI LLVM hazard scan. The selected final additionally passes {final_counts["strict"]:,} strict checks and {final_counts["stress"]:,} stress launches across three extended orders and five independent seeds; seeds 7 and 123 include same-task concurrent compute.','- Active route guards pass bitwise against the final; forcing generic stores also passes. The forced generic plus NaN-sentinel guard rejects, proving that an unwritten recycled output cannot hide a route error.','- Conservative waits, panel publication and MFMA padding are diagnostic controls. They retain the known scratch overlap and are not repairs. Complete waits cost 25.828 µs, slower than FlyDSL. The early direct-only scan/synchronization race is recorded and excluded from the causal proof; both exact source epochs are preserved.','', 'Sources and all raw attempts, gates, rejected controls, parent hashes and diffs are indexed by [results.json](results.json). Generator 0dc576dd7fc; finalchk2 parent 4fe8e1d1; full CI 46930039836 prefix; clean AITER 78f416704fa9; FlyDSL 0.4.0. The default row uses the develop CI library, while generated sources use the subtile branch; this inherited distinction is recorded in the environment audit. The owned container is stopped and GPU 7 is released.','']
(W/'RESULTS.md').write_text('\n'.join(lines));print('RENDERED_DONE',r['final'],shape['final_us'],shape['final_vs_previous_final'])
