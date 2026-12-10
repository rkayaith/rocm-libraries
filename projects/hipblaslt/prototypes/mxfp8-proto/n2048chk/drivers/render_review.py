# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Render the reviewed, source-pinned final and one actually measured path."""
from pathlib import Path
import json,hashlib,statistics as st,sys,math
w=Path(__file__).resolve().parents[1];R=w/'results';commit=sys.argv[1];preflight='--preflight' in sys.argv
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
r=read(w/'specs/review-final-chain.json')[0];selection=read(R/'review-selection.json');assert selection['final']==r['final']
url=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/n2048chk/'
variants={v['label']:v for v in r['variants']};labels=set(variants)|{'flydsl'}
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def pair(ds,a,b):
 xs=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 return dict(paired_delta_us=st.median(xs),paired_spread_us=max(xs)-min(xs),order_deltas_us=xs)
files=[R/f'review-final-chain-long-r{i}.json' for i in [1,2,3]];ds=[read(p) for p in files]
median=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
assert r['final']==min(r['final_candidates'],key=median)
assert selection['direct_candidate']==min([n for n in r['final_candidates'] if n.startswith('direct_entry')],key=median)
static={q['label']:q for q in read(R/'review-final-chain-static.json')}
for n,v in variants.items():
 if n!='prod':assert sha(w/path(v))==v['sha256']==static[n]['sha256'] and static[n]['sites']==0,n
 if n!='prod' and v.get('audit_parent'):assert sha(w/v['audit_parent'])==v['parent_sha256'],n
provenance=read(R/'review-provenance-audit.json');assert provenance['pass_'] and not provenance['timed_sources_changed']
for p,d in zip(files,ds):
 g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
 assert d['slots']==26 and set(d['timing'])==set(d['check'])==labels|{'sacL','sacR'}
 for n,q in d['check'].items():
  assert q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0
  if n!='flydsl':assert q['repeat']==20 and q['strict_slot_checks']==26
 assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
 assert all(q['rotation_MiB']>=400 and all(q[k]==26 for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
 for n,v in variants.items():
  assert v['spec'] in d['argv']
  if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
for mode in ['head','tail','negative']:
 d=read(R/'validation'/f'review-final-chain-{mode}.json');assert d['validation_pass'] and set(d['check'])==labels
 assert all(not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
 for n,v in variants.items():
  assert v['spec'] in d['argv']
  if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
strong=[];counts=dict(strict_slot_checks=0,stress_launches=0)
for order in ['forward','reverse','random-load']:
 p=R/f'extended-review-final-{order}.json';d=read(p);g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 assert set(d['check'])==set(selection['core_candidates'])|{'flydsl'}
 for n,q in d['check'].items():
  assert q['ok'] and q['deterministic'] and q['stress_mismatches']==0
  if n!='flydsl':assert q['strict_slot_checks']==78000 and q['stress_launches']==50000 and d['variants'][n]['source_sha256']==variants[n]['sha256']
 for k in counts:counts[k]+=d['check'][r['final']][k]
 strong.append(str(p.relative_to(w)))
seeds=[]
for seed in [1,7,31,123,2048]:
 p=R/f'extended-review-final-seed{seed}.json';d=read(p);g=read(p.with_name(p.stem+'-gate.json'));q=d['check'][r['final']]
 assert g['seed']==seed and g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 assert q['ok'] and q['deterministic'] and q['strict_slot_checks']==78000 and q['stress_launches']==30000 and q['stress_mismatches']==0 and d['variants'][r['final']]['source_sha256']==variants[r['final']]['sha256']
 for k in counts:counts[k]+=q[k]
 seeds.append(str(p.relative_to(w)))
assert counts==dict(strict_slot_checks=624000,stress_launches=300000)
route=read(R/'extended-review-route-v2.json');rg=read(R/'extended-review-route-v2-gate.json');guard='guarded_direct_route' if r['final'].startswith('direct_entry') else 'guarded_fused_route'
assert rg['pass_'] and rg['foreign_vram_max']==0 and rg['foreign_gfx_ns_growth']==0 and all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in route['check'].values())
assert route['check'][guard]['bitwise_equal_frozen'] and route['variants'][r['final']]['source_sha256']==variants[r['final']]['sha256']
neg=read(R/'extended-review-route-negative-v2.json');ng=read(R/'extended-review-route-negative-v2-gate.json');assert ng['returncode']==0 and ng['foreign_vram_max']==0 and ng['foreign_gfx_ns_growth']==0 and not neg['check']['negative_route_guard']['ok']
for name,d in [('review-route-v2',route),('review-route-negative-v2',neg)]:
 manifest=read(w/f'specs/{name}.json')[0];scans={q['label']:q for q in read(R/f'{name}-static.json')}
 assert set(d['check'])=={v['label'] for v in manifest['variants']}|{'flydsl'}
 for v in manifest['variants']:
  n=v['label'];assert sha(w/path(v))==v['sha256']==scans[n]['sha256']==d['variants'][n]['source_sha256'] and scans[n]['sites']==0
live=read(R/'review-live-state-audit.json');assert live['pass_']
for q in live['variants']:assert q['source_sha256']==variants[q['label']]['sha256'] and not q['loop_writes']
root=read(R/'root-cause-proof.json');assert root['cause_reproduced'] and root['passing_orders']==3
stop=read(R/'final-stop-audit.json');release=read(R/'final-gpu-release.json')
if not preflight:
 assert stop['container_stopped'] and release['busy']==0 and release['vram_bytes']<400000000
 assert stop['completed_review_final']==r['final'] and stop['completed_review_source_sha256']==variants[r['final']]['sha256']
assert 'REVIEW_VALIDATION_DONE' in (R/'finish-review.log').read_text()
assert 'REVIEW_ROUTE_V2_VALIDATION_DONE' in (R/'review-route-v2-batch.log').read_text()
dep={'preshuffle_lds':'preshuffle-to-registers requires the separately validated COL16_4R16 layout.','decoupled_barriers':'prefetch-lookahead requires this whole-K publication/reuse loop.','compact_byte':'The selected final retains byte reads; its matched aligned-read control establishes the endpoint benefit.','lean_reload_byte':'direct-epilogue-entry and epilogue-trim require this hand-store path.','lean_reload_aligned':'direct-epilogue-entry and epilogue-trim require this hand-store path.'}
rows=[];prev=None
for q in r['path_rows']:
 n=q['label'];v=variants[n];p=q['kernel_path'];e=pair(ds,n,prev) if prev else None
 z=dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=median(n),paired_delta_vs_previous_us=e['paired_delta_us'] if e else None,paired_delta_spread_us=e['paired_spread_us'] if e else None,paired_percent_of_before=st.median(100*(d['timing'][n]['median_us']-d['timing'][prev]['median_us'])/d['timing'][prev]['median_us'] for d in ds) if prev else None,paired_delta_vs_flydsl_us=pair(ds,n,'flydsl')['paired_delta_us'],kernel_url=url+p,source_sha256=sha(w/p),required_by=None)
 if e and e['paired_delta_us']>0:
  assert n in dep or e['paired_delta_us']<=e['paired_spread_us'],('unexplained positive step',n,e)
  z['required_by']=dep.get(n,'Within paired noise; retained as an implemented optimization.')
 if q.get('correctness_fix'):z['correctness_fix']=q['correctness_fix']
 rows.append(z);prev=n
assert rows[-1]['label']==r['final']
final=r['final'];direct=selection['direct_candidate'];by=final.endswith('_byte');aligned=final[:-5]+'_aligned' if by and final.startswith('direct_entry') else 'fused_tail' if by else final
comparisons={key:dict(**pair(ds,a,b),after_label=a,before_label=b,after_kernel_url=url+path(variants[a]),before_kernel_url=url+path(variants[b])) for key,a,b in [('fused_byte_vs_current','fused_tail_byte','fused_tail'),('direct_vs_fused_byte',direct,'fused_tail_byte'),('final_vs_current',final,'fused_tail'),('final_vs_previous_direct',final,'previous_final_fixed'),('final_byte_vs_aligned',final,aligned)]}
if final.startswith('direct_entry_trim') and 'priority' not in final:
 a=final.replace('direct_entry_trim','direct_entry_trim_priority');comparisons['local_priority_vs_final']=dict(**pair(ds,a,final),after_label=a,before_label=final,after_kernel_url=url+path(variants[a]),before_kernel_url=url+path(variants[final]))
noise=max([pair(ds,n,'flydsl')['paired_spread_us'] for n in variants]+[z['paired_delta_spread_us'] or 0 for z in rows])
confirmed={n:median(n) for n in r['final_candidates']};selection=dict(selection,confirmed_endpoint_medians_us=confirmed,confirmation_run_files=[str(p.relative_to(w)) for p in files],confirmation='The reordered chain independently confirms the selected source against aligned direct, fused hand-byte and current fused endpoints.')
shape=dict(shape=r['shape'],M=1152,N=2048,K=5120,physical_gpu=7,rows=rows,removed_rows=[],default_us=median('prod'),tuned_us=median(r['tuned_label']),final_us=median(final),flydsl_us=median('flydsl'),final=final,tuned_label=r['tuned_label'],default_vs_flydsl_paired_delta_us=pair(ds,'prod','flydsl')['paired_delta_us'],tuned_vs_flydsl_paired_delta_us=pair(ds,r['tuned_label'],'flydsl')['paired_delta_us'],final_vs_flydsl_paired_delta_us=pair(ds,final,'flydsl')['paired_delta_us'],largest_paired_delta_spread_us=noise,window_method='3 s sustained, last 2 s',accepted_orders=3,slots=26,power_max_w=max(d['telemetry']['power_w']['max'] for d in ds),run_files=[str(p.relative_to(w)) for p in files],review_comparisons=comparisons,historical_current_fused_us=18.867,historical_previous_direct_us=18.767)
assert shape['final_vs_flydsl_paired_delta_us']<0
new={}
if by:new['byte-scale-reads']='Read each lane’s selected SA byte directly with ds_read_u8 from the existing compact panel. This replaces an aligned dword read and its lane-byte shift. SB aligned group reads, panel layout, MFMA scale semantics and PLR remain unchanged. It implements FlyDSL’s byte-scale approach; this is a new report section name.'
if 'priority' in final:new['local-read-priority']='Issue already scheduled LDS scale and operand reads before future-tile global weight/activation refills within each existing MFMA cohort. No request moves across a cohort or publication/reuse frontier. The goal is to ready the next math operands earlier while preserving the original pipeline.'
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions; PyTorch Y[N,M]=X[N,K]@W[M,K].T',physical_gpus=[7],chain_reorder_reason=r['chain_reorder_reason'],shapes=[shape],complete_paired_set=True,short_validation=dict(head=True,tail=True,negative=True),root_cause=root,new_report_optimizations=new,review_selection=selection,provenance_audit=provenance,final_validation=dict(**counts,strong_run_files=strong,seed_run_files=seeds,route_positive='results/extended-review-route-v2.json',route_negative='results/extended-review-route-negative-v2.json',live_prologue_state='results/review-live-state-audit.json'),excluded_preparation_epoch=read(R/'review-entry-preparation-interrupt.json'),container_stop_audit=stop,gpu_release_audit=release)
def clean(x):
 if isinstance(x,float) and not math.isfinite(x):return None
 if isinstance(x,dict):return {k:clean(v) for k,v in x.items()}
 if isinstance(x,list):return [clean(v) for v in x]
 return x
if preflight:
 print('REVIEW_PREFLIGHT_PASS',final,shape['final_us'],shape['final_vs_flydsl_paired_delta_us'],comparisons);sys.exit(0)
(w/'results.json').write_text(json.dumps(clean(result),indent=2,allow_nan=False)+'\n')
lines=['# n2048chk: DONE','',f'- Final: **{shape["final_us"]:.3f} µs**, paired **{shape["final_vs_flydsl_paired_delta_us"]:+.3f} µs** versus FlyDSL ({shape["flydsl_us"]:.3f} µs).',f'- Final − the current fused control: {comparisons["final_vs_current"]["paired_delta_us"]:+.3f} µs (spread {comparisons["final_vs_current"]["paired_spread_us"]:.3f}). Final − corrected previous direct control: {comparisons["final_vs_previous_direct"]["paired_delta_us"]:+.3f} µs (spread {comparisons["final_vs_previous_direct"]["paired_spread_us"]:.3f}). Historical 18.867/18.767 µs values are context; these differences come from the new paired set.','- hipBLASLt descriptor M=1152, N=2048, K=5120. PyTorch Y[N,M]=X[N,K]@W[M,K].T. Physical GPU 7 only.','', '| Optimization | Produced by | Median µs | Paired Δ vs previous µs (%) | Required by |','|---|---|---:|---:|---|']
for z in rows:
 d='—' if z['paired_delta_vs_previous_us'] is None else f'{z["paired_delta_vs_previous_us"]:+.3f} ({z["paired_percent_of_before"]:+.1f}%)'
 lines.append(f'| [{z["description"]}]({z["kernel_url"]}) | {z["produced_by"]} | {z["median_us"]:.3f} | {d} | {z["required_by"] or "—"} |')
lines += [f'| FlyDSL (vLLM configuration) | FlyDSL | {shape["flydsl_us"]:.3f} | — | — |','',f'Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. Three accepted orders; 3-second sustained windows measured over the last 2 seconds; 26 distinct X/SX/W/SW slots above 400 MiB. Maximum sampled power {shape["power_max_w"]:.0f} W. Assembly graph replay excludes host API and heuristic overhead.','']
a=comparisons['fused_byte_vs_current'];b=comparisons['direct_vs_fused_byte'];c=comparisons['final_byte_vs_aligned']
lines += [f'Same paired set: current fused {median("fused_tail"):.3f} µs; fused with hand SA byte reads {median("fused_tail_byte"):.3f} µs; fully tuned direct {median(direct):.3f} µs; FlyDSL {median("flydsl"):.3f} µs.','',f'- Rejected generator aligned SA reads: hand byte reads are faster in the fused candidate by {a["paired_delta_us"]:+.3f} µs (spread {a["paired_spread_us"]:.3f}) and in the selected endpoint by {c["paired_delta_us"]:+.3f} µs (spread {c["paired_spread_us"]:.3f}); the final keeps the faster hand SA reads and preserves SB alignment.',f'- Rejected generator fused store: the fully tuned direct store is faster than the fused byte-read candidate by {b["paired_delta_us"]:+.3f} µs (spread {b["paired_spread_us"]:.3f}); the final keeps the faster hand store.',''] if final.startswith('direct_entry') and by else [f'Same paired set: current fused {median("fused_tail"):.3f} µs; fused with hand SA byte reads {median("fused_tail_byte"):.3f} µs; fully tuned direct {median(direct):.3f} µs; FlyDSL {median("flydsl"):.3f} µs.','',f'- Fused hand-byte minus aligned reads: {a["paired_delta_us"]:+.3f} µs (spread {a["paired_spread_us"]:.3f}). Selected endpoint minus its matched aligned variant: {c["paired_delta_us"]:+.3f} µs (spread {c["paired_spread_us"]:.3f}).',f'- Fully tuned direct minus fused hand-byte: {b["paired_delta_us"]:+.3f} µs (spread {b["paired_spread_us"]:.3f}). The fastest source is selected from this paired set.','']
if 'local_priority_vs_final' in comparisons:
 p=comparisons['local_priority_vs_final'];lines += [f'Issuing operand LDS reads ahead of future refills within the existing MFMA cohort changes the selected direct endpoint by {p["paired_delta_us"]:+.3f} µs (spread {p["paired_spread_us"]:.3f}); it is off the final path.','']
lines += ['The hand-byte choice enters after epilogue tuning because its benefit materializes there. At compact scales it measured -0.0025 µs (spread 0.037) in the initial paired set; its tuned endpoint gain exceeded that noise. The reordered path is built in code and re-measured in a fresh complete three-order set.','']
for n,definition in new.items():lines += [f'New report optimization **{n}**: {definition}','']
if final.startswith('direct_entry'):
 lines += ['The final replaces the generator’s terminal MFMA/read/store interleave with the faster hand store. The lean store already converts finite accumulators directly to BF16 and clips every one of the 198 tiles with its D SRD, including the nine 32-token tail tiles. `direct-epilogue-entry` removes argument restoration because the specialized prologue’s s17, s48:49 and s52 remain live throughout the K loop. `epilogue-trim` moves output addresses into the MFMA dependency interval and removes the covered padding.','', 'Row mapping: epilogue-argument-overlap is superseded by direct-epilogue-entry; the late argument loads are unnecessary for this direct path. Terminal-address-overlap maps to epilogue-trim. Terminal-pack-direct is intrinsic to lean-epilogue’s finite BF16 store, so it gets no second credit. Fused-tail-store is specialized-epilogue in the fused alternative; the hand store already handles the clipped tail.','']
else:lines += ['The final keeps the faster byte-read fused alternative. Its epilogue-trim row covers argument/address overlap and redundant add-zero removal. Its specialized-epilogue row expands the validated launch’s fused eligibility to masked tail tiles while keeping the generated D SRD and stores.','']
lines += ['The accepted root cause remains the preloop W(1)/v191 scratch overlap introduced by wide-row activation copies. The disjoint v194 repair is carried into every rewritten descendant. Forced completion of the old overlap fails deterministically; the disjoint repair and an independent schedule-only repair pass all three orders. The original saved intermittent bit pattern was not replayed exactly.','',f'- Every reported path kernel passes strict FP32 at every slot, 20x determinism, 300 stress launches, wrong-scale negative probes, input head/tail guards and a clean CI LLVM hazard scan. The selected final additionally passes {counts["strict_slot_checks"]:,} strict checks and {counts["stress_launches"]:,} stress launches across three extended orders and five independent seeds; seeds 7 and 123 include concurrent same-task compute.','- The active route guard is bitwise equal to the final. The forced generic route passes, while forcing the generic route through the NaN sentinel rejects. Recycled unwritten output cannot hide a route error.','- The first forced-generic probe incorrectly left the fused-owner flag set, skipping generic writes. The corrected probe clears that flag and uses fresh v2 tags; the failed diagnostic sources/results remain preserved. Interrupted entry preparation is archived and excluded. All final checks use exact source hashes.','', 'Sources, parent diffs, selection controls and raw gates are indexed by [results.json](results.json). Generator 0dc576dd7fc; full CI 46930039836 at /opt/rocm; clean AITER 78f416704fa9; FlyDSL 0.4.0. The default still uses the develop CI library while generated sources use the subtile branch, as recorded in the inherited environment audit. The owned container is stopped and GPU 7 is released.','']
(w/'RESULTS.md').write_text('\n'.join(lines));print('REVIEW_RENDERED',final,shape['final_us'],shape['final_vs_flydsl_paired_delta_us'])
