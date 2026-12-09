# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Render current measured chains and FINAL-level additive evidence."""
from pathlib import Path
import json,statistics as st,hashlib,sys
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1];read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();url=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/finalchk2/'

def pair(ds,a,b):
 v=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 return dict(paired_delta_us=st.median(v),paired_spread_us=max(v)-min(v),order_deltas_us=v)
def deps(n,N):
 if N==2048 and n=='decoupled_barriers':return 'prefetch-lookahead, scale-preload and wide-row-activation-copies use this emitted whole-K loop, private weight SRDs and publication/reuse frontier; the one-tile version pays exposed weight-refill waits.'
 d={'b512_c00':'AIHPBLAS-5998-preshuffle and subsequent rows require this four-wave MT64x48 lane map.', 'preshuffle_lds':'preshuffle-to-registers requires the independently validated COL16_4R16 weight and scale layout.', 'decoupled_barriers':'prefetch-lookahead requires this whole-K emitted loop, private weight SRDs and publication/reuse frontier.', 'b512_c10':'scale-preload and subsequent emitted loops require this direct lean-store terminal entry.', 'b512_c17':'grouped activation prefetch and subsequent rows use these non-temporal store packets.', 'n2048b-original-chain_Px4':'whole-line-output-store replaces the paired lane exchange and preserves its terminal conversion and scalar addressing.', 'n2048b-final1_e3ws':'the four-stage LDS ring and subsequent wide copies use this specialized entry and private weight SRDs.', 'widerow-JN-fwd_w1f':'compact-scales and output-store-hint preserve this weight-before-activation cohort ordering.', 'final_old_schedule':'the final compact scale kernel uses this selected weight/copy placement.', 'pipeline_final_compact':'the subsequent copy-issue-order row consumes this compact scale layout and its aligned byte selection.'}
 assert n in d,('Unexpected loss: rebuild or supply concrete required_by',n,N)
 return d[n]

extended=read(R/'extended2048-proof.json');assert read(R/'extended2048-proof-gate.json')['pass_']
assert all(q['ok'] and q['deterministic'] and q['stress_launches']==10000 and q['stress_mismatches']==0 for q in extended['check'].values())
rejection=read(R/'validation-rejection.json');assert not rejection['accepted']
proof_records={}
for N in [512,2048]:
 p=R/f'diagnostic{N}-proof.json';d=read(p);assert read(p.with_name(p.stem+'-gate.json'))['pass_']
 manifest=read(W/f'specs/diagnostic{N}.json')[0]
 for v in manifest['variants']:
  n=v['label'];assert d['variants'][n]['source_sha256']==v['sha256']
  assert d['check'][n]['ok'] and d['check'][n]['deterministic'] and d['check'][n]['stress_mismatches']==0
  if n.startswith('diag_'):assert d['check'][n]['bitwise_equal_frozen']
 proof_records[N]=dict(run_file=str(p.relative_to(W)),all_full_tile_fused_route_diagnostics_bitwise=True,checked_diagnostic_rows=len(manifest['variants'])//2)
rs=read(W/'specs/complete-manifest.json');stat={(q['shape'],q['label']):q for q in read(R/'complete-manifest-static.json')};summary=[];lines=['# finalchk2: FINAL-level checks','','Dimensions are hipBLASLt descriptors: M=output-feature rows, N=tokens, K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Scope: M=1152, N={512,2048}, K=5120; physical GPU7 on smci355-ccs-aus-n15-17. Timings are graph replay timings of hand-patched assembly; default rows replay the selected shipped kernel. Host API and heuristic overhead are excluded.','','Every chain uses one complete current paired set with three rotated orders and FlyDSL’s vLLM configuration against identical logical input/weight buffers. Every row passes strict FP32 at every rotating slot, 20 determinism repetitions, 300 stress launches, wrong-scale negatives and head/tail guards. Rotation exceeds 400 MiB. Accepted runs pass the idle/foreign VRAM/activity and FlyDSL drift gates. N2048 uses 3-second sustained windows measured over the last 2 seconds.','','Sources derive from generator 0dc576dd7fcbe34f99044e09748805557abd2e05. Exact current source bytes, parent hashes and differences are recorded in input-audit.json and specs/. The pinned image is sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; ROCm CI46930039836, AITER78f416704fa989cc9db3765bcdccc10f89e8afb8 with no source changes, FlyDSL0.4.0. Consumers use /opt/rocm. The develop CI default library and subtile-branch custom generator differ, as in the preceding studies. The owned container is stopped.','']
for r in rs:
 N=r['N'];tag=r['id'];phase='long' if (R/f'{tag}-long-r3.json').exists() else 'std';fs=[R/f'{tag}-{phase}-r{i}.json' for i in [1,2,3]];ds=[read(p) for p in fs];vs={v['label']:v for v in r['variants']};labels=set(vs)|{'flydsl'}
 for f,d in zip(fs,ds):
  assert d['slots']==r['slots'] and set(d['timing'])==labels|{'sacL','sacR'}
  assert all(q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  assert read(f.with_name(f.stem+'-gate.json'))['pass_']
  for n,v in vs.items():
   assert v['spec'] in d['argv']
   if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass'] and set(d['check'])==labels
  assert all(not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
  for n,v in vs.items():
   if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
 for n,v in vs.items():
  if n=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256'];assert stat[r['shape'],n]['sha256']==v['sha256'];assert stat[r['shape'],n]['sites']==0 or n=='previous_final'
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 rows=[];prev=None
 for q in r['path_rows']:
  n=q['label'];e=pair(ds,n,prev) if prev else {};f=pair(ds,n,'flydsl');z=dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=e.get('paired_delta_us'),paired_delta_spread_us=e.get('paired_spread_us'),paired_percent_of_before=st.median(100*(d['timing'][n]['median_us']-d['timing'][prev]['median_us'])/d['timing'][prev]['median_us'] for d in ds) if prev else None,paired_delta_vs_flydsl_us=f['paired_delta_us'],kernel_url=url+q['kernel_path'],source_sha256=sha(W/q['kernel_path']))
  if prev and z['paired_delta_vs_previous_us']>0:z['required_by']=deps(n,N)
  rows.append(z);prev=n
 removed=[]
 descriptions={'removed_plr':('lds-read-prefetch','Double-buffered operand reads are already preserved. Reapplying the old restoration is instruction-identical to the FINAL kernel.'),'removed_aligned':('aligned-scale-reads','Aligned scale-group addresses and the lane-byte selector are already preserved. Reapplication is instruction-identical to the FINAL kernel.'),'removed_direct':('direct-epilogue-entry','Eligible tiles already enter the generated fused terminal store; partial tiles retain the clipped generic fallback. Reapplication is instruction-identical to the FINAL kernel.'),'removed_compact':('AIHPBLAS-5999-compact-scales','The aligned compact layout has no FINAL-level gain beyond paired noise.'),'removed_lean':('store-width control for removed lean-epilogue','Two 8-byte output packets replace each 16-byte packet. This tests the surviving store-width change; generated fused MFMA/read/store behavior stays active. The control has no FINAL-level gain.'),'removed_load_spread':('load-spread','The one-MFMA delayed request placement has no FINAL-level gain over the selected schedule.'),'removed_copy_order':('copy-issue-order','Native cohort spreading erased the earlier row completely. The old preserved chain sources are byte-identical; no independent behavior remains.')}
 for n,(desc,why) in descriptions.items():
  if n not in vs:continue
  v=vs[n];e=pair(ds,n,r['final']);path=v['spec'].split(':')[1].removeprefix('/workspace/');final=vs[r['final']];fp=final['spec'].split(':')[1].removeprefix('/workspace/')
  assert e['paired_delta_us']>=-e['paired_spread_us'] or v['sha256']==final['sha256'],('Removed a significant FINAL gain',N,n,e)
  original_label={'removed_plr':'b512_c13' if N==512 else 'lds_read_prefetch_only','removed_aligned':'b512_c18','removed_direct':'n2048b-final1_d','removed_compact':'cont512_w5c','removed_lean':'lean_epilogue','removed_load_spread':'load_spread_even2','removed_copy_order':'cont512_a3'}[n]
  removed.append(dict(label=original_label,description=desc,reason=why,evidence=dict(with_row_label=n,without_row_label=r['final'],with_row_kernel_url=url+path,without_row_kernel_url=url+fp,with_row_source_sha256=v['sha256'],without_row_source_sha256=final['sha256'],built_without_row=True,fully_validated=True,final_level=True,run_files=[str(p.relative_to(W)) for p in fs],**e)))
 tuned=r['tuned_label'];final=r['final'];power=max(d['telemetry']['power_w']['max'] for d in ds);assert phase=='long' or power<1330;noise=max([q['paired_delta_spread_us'] or 0 for q in rows]+[pair(ds,n,'flydsl')['paired_spread_us'] for n in vs]);endpoint=pair(ds,final,'previous_final')
 initial_fs=[R/f'finalchk2-audit{N}-{"long" if N==2048 else "std"}-r{i}.json' for i in [1,2,3]]
 initial_ds=[read(p) for p in initial_fs]
 initial_ref='cont512_w5' if N==512 else 'nt2048-r1-2048_5120_1152_nt'
 rec=dict(fused_route_proof=proof_records[N],shape=r['shape'],M=1152,N=N,K=5120,physical_gpu=7,rows=rows,removed_rows=removed,default_us=med('prod'),tuned_us=med(tuned),final_us=med(final),flydsl_us=med('flydsl'),tuned_label=tuned,final=final,default_vs_flydsl_paired_delta_us=pair(ds,'prod','flydsl')['paired_delta_us'],tuned_vs_flydsl_paired_delta_us=pair(ds,tuned,'flydsl')['paired_delta_us'],final_vs_flydsl_paired_delta_us=pair(ds,final,'flydsl')['paired_delta_us'],largest_paired_delta_spread_us=noise,window_method='3 s sustained, last 2 s' if phase=='long' else 'standard',accepted_orders=3,slots=r['slots'],power_max_w=power,run_files=[str(p.relative_to(W)) for p in fs],previous_final_us=med('previous_final'),final_vs_previous_final=endpoint,previous_source=read(W/f'specs/previous{N}.json'),additive_initial_audit_manifest='specs/additive-manifest.json', initial_final_vs_exact_previous=pair(initial_ds,initial_ref,'previous_final'), initial_final_level_additions={n:pair(initial_ds,n,initial_ref) for n in initial_ds[0]['timing'] if n.startswith('final_')}, retained_row_final_level_checks={'compact':pair(ds,final,'final_old_schedule'),'copy_issue_order':pair(ds,final,'pipeline_final_compact')} if N==512 else {n.removeprefix('without_'):pair(ds,final,n) for n in vs if n.startswith('without_')})
 if 'investigated_specialized' in vs:
  e=pair(ds,'investigated_specialized',final);assert e['paired_delta_us']>=-e['paired_spread_us'],('Specialization gains at FINAL',e)
  rec['investigated_specialized_epilogue']=dict(description='specialized-epilogue: guarded launch specialization of the generated terminal setup; its stores retained',reason='No final-level gain with the selected generated terminal-store route.',**pair(ds,'investigated_specialized',final))
 if 'alternate_prefetch' in vs:rec['selected_overlap_vs_argument_prefetch']=pair(ds,final,'alternate_prefetch')
 if 'alternate_old_schedule' in vs:
  e=pair(ds,final,'alternate_old_schedule');assert e['paired_delta_us']<=e['paired_spread_us'],('Alternate schedule is faster beyond noise',e)
  rec['selected_vs_alternate_schedule']=e
 if 'removed_lean_load_spread' in vs:rec['removed_combination_evidence']=dict(lean_and_load_spread=pair(ds,'removed_lean_load_spread',final))
 summary.append(rec);lines += [f'## M=1152, N={N}, K=5120','','| Kernel | Median µs | Paired Δ vs previous µs (% of Before) | Paired Δ vs FlyDSL µs | Required by |','|---|---:|---:|---:|---|']
 for q in rows:
  delta='—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';lines.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {q.get("required_by","—")} |')
 lines += [f'| FlyDSL (vLLM configuration) | {med("flydsl"):.3f} | — | — | — |','',f'Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. Three accepted orders; {rec["window_method"]}; {r["slots"]} rotating slots; maximum sampled power {power:.1f} W.','',f'Exact previous final: {med("previous_final"):.3f} µs. Rebuilt final vs exact previous final: {endpoint["paired_delta_us"]:+.3f} µs, paired spread {endpoint["paired_spread_us"]:.3f} µs.','']
 for name,e in rec['retained_row_final_level_checks'].items():
  lines.append(f'- FINAL removal check for { {"compact":"compact-scales","copy_issue_order":"copy-issue-order","epilogue_overlap":"epilogue-argument-overlap","load_spread":"load-spread"}.get(name,name)}: retained FINAL minus FINAL without this step {e["paired_delta_us"]:+.3f} µs; paired spread {e["paired_spread_us"]:.3f} µs.')
 lines.append('')
 for q in removed:
  e=q['evidence'];lines.append(f'- Removed {q["description"]}: {q["reason"]} FINAL-level addition: {e["paired_delta_us"]:+.3f} µs; paired spread {e["paired_spread_us"]:.3f} µs.')
 if 'investigated_specialized_epilogue' in rec:
  e=rec['investigated_specialized_epilogue'];lines += ['',f'Investigated specialized-epilogue: guarded generated-store setup, with its stores retained. FINAL-level addition {e["paired_delta_us"]:+.3f} µs; paired spread {e["paired_spread_us"]:.3f} µs. No gain over the selected setup-overlap route.']
 lines.append('')
lines += ['The earlier N512 copy-issue-order source became byte-identical to grouped-activation-prefetch after native spreading. That erased row is removed in the rebuild. The effective replacement is built and measured once at the final position.','', 'The exact previous N2048 final uses its old direct store after all final-tile MFMAs. The rebuilt final retains generated terminal MFMA/read/store interleave and the guarded clipped fallback. Their paired endpoint difference includes both source changes and does not isolate a fusion cost.','', 'One initial N2048 all-slot check failed at slot13 before timing, and that set was rejected. The unchanged source subsequently passed the complete three-order validation and a separate 10,000-launch rotation stress check with zero mismatches. The cause was not reproduced; validation-rejection.json preserves the observed failure.','', 'Native operand PrefetchLocalRead and aligned scale reads remain active. N512 replaces the generator’s broad global-read placement with the measured ordered weight/copy schedule. N2048 retains native PLR while measuring a delayed global-read cohort placement. PLSIN eligibility and exact source differences are recorded per kernel. The old exact finals are retained as explicit controls; their earlier timings are not used as chain steps.', '']
stop=read(R/'final-stop-audit.json');assert stop['container_stopped'];(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions',physical_gpus=[7],shapes=summary,container_stop_audit=stop,initial_validation_rejection=rejection,extended_validation=dict(run_file='results/extended2048-proof.json',stress_launches_per_variant=10000,all_pass=True)),indent=2)+'\n');print('RENDERED',[(r['N'],r['final_us'],r['final_vs_previous_final']) for r in summary])
