# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Render measured diagnostic controls without promoting a rejected kernel."""
from pathlib import Path
import json,statistics as st,hashlib,sys,math
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
r=read(W/'specs/unaligned-chain.json')[0];fs=[R/f'{r["id"]}-long-r{i}.json' for i in [1,2,3]]
ds=[]
for p in fs:
 if p.exists() and p.with_name(p.stem+'-gate.json').exists() and read(p.with_name(p.stem+'-gate.json'))['pass_']:ds.append(read(p))
paired_complete=len(ds)==3
for d in ds:
 assert d['slots']==26 and all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
short={}
for mode in ['head','tail','negative']:
 p=R/'validation'/f'{r["id"]}-{mode}.json';short[mode]=p.exists() and read(p).get('validation_pass',False)
url=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/n2048chk/'
def pair(a,b):
 xs=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 return dict(paired_delta_us=st.median(xs),paired_spread_us=max(xs)-min(xs),order_deltas_us=xs) if xs else {}
med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds) if ds else None
extended=[];failures=[];strict=0;stress=0
for p in sorted(R.glob('extended-*.json')):
 if p.stem.endswith('-gate'):continue
 gp=p.with_name(p.stem+'-gate.json')
 if not gp.exists():continue
 g=read(gp);d=read(p);checks={}
 for n,q in d['check'].items():
  strict+=q.get('strict_slot_checks',0);stress+=q.get('stress_launches',0)
  checks[n]={k:q[k] for k in ['ok','deterministic','strict_slot_checks','all_slot_rounds','slot_order','stress_launches','stress_mismatches','failing_slot','failing_round','slot_result'] if k in q}
  if not q['ok'] or q.get('stress_mismatches'):failures.append(dict(run_file=str(p.relative_to(W)),label=n,check=checks[n],gate=g))
 extended.append(dict(run_file=str(p.relative_to(W)),gate=g,checks=checks))
assert failures
rejected={x['label'] for x in failures};rows=[];prev=None
for q in r['path_rows']:
 n=q['label'];p=W/q['kernel_path'];e=pair(n,prev) if prev else {};f=pair(n,'flydsl')
 z=dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=e.get('paired_delta_us'),paired_delta_spread_us=e.get('paired_spread_us'),paired_percent_of_before=st.median(100*(d['timing'][n]['median_us']-d['timing'][prev]['median_us'])/d['timing'][prev]['median_us'] for d in ds) if prev and ds else None,paired_delta_vs_flydsl_us=f.get('paired_delta_us'),kernel_url=url+q['kernel_path'],source_sha256=sha(p),extended_rejected=n in rejected,eligible_as_final=False)
 if prev and (z['paired_delta_vs_previous_us'] or 0)>0:
  deps={'preshuffle_lds':'preshuffle-to-registers requires this independently validated COL16_4R16 weight/scale layout.', 'decoupled_barriers':'prefetch-lookahead and scale-preload require this whole-K loop and publication/reuse frontier.', 'n2048b-original-chain_Px4':'whole-line-output-store retains this paired lane exchange.', 'n2048b-final1_e3ws':'lds-ring and wide-row-activation-copies retain this specialized entry.', 'widerow-JN-fwd_w1f':'compact-scales retains this weights-first copy order.', 'epilogue_overlap':'direct_terminal consumes this restored raw ABI state.'}
  z['required_by']=deps.get(n,'Retained diagnostic chain row; no final kernel is accepted while correctness is unresolved.')
 rows.append(z);prev=n
contrasts={k:pair(a,b) for k,a,b in [('terminal_store','direct_terminal','epilogue_overlap'),('byte_scale_reads','epilogue_overlap_unaligned','epilogue_overlap'),('byte_scale_reads_plus_direct_store','direct_terminal_unaligned','epilogue_overlap'),('terminal_store_with_byte_reads','direct_terminal_unaligned','epilogue_overlap_unaligned'),('previous_final_regression','epilogue_overlap','previous_final'),('compact_byte_reads','widerow-JN-fwd_w1fc_unaligned','widerow-JN-fwd_w1fc')]}
noise=max([pair(v['label'],'flydsl').get('paired_spread_us',0) for v in r['variants']]+[q['paired_delta_spread_us'] or 0 for q in rows])
control_measurements=[]
for tag in ['survivor-chain','lifetime-endpoints','acc-endpoints']:
 ps=[R/f'{tag}-long-r{i}.json' for i in [1,2,3]]
 if not all(p.exists() and p.with_name(p.stem+'-gate.json').exists() and read(p.with_name(p.stem+'-gate.json'))['pass_'] for p in ps):continue
 cd=[read(p) for p in ps]
 assert all(all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values()) for d in cd)
 for n in ['epilogue_overlap_both0','srd_lifetime_wait0','m0_lifetime_wait0','direct_terminal_acc64']:
  if n not in cd[0]['timing']:continue
  def cp(b):
   x=[d['timing'][n]['median_us']-d['timing'][b]['median_us'] for d in cd];return dict(paired_delta_us=st.median(x),paired_spread_us=max(x)-min(x),order_deltas_us=x)
  control_measurements.append(dict(label=n,median_us=st.median(d['timing'][n]['median_us'] for d in cd),vs_flydsl=cp('flydsl'),vs_original_fused=cp('epilogue_overlap'),accepted_orders=3,run_files=[str(p.relative_to(W)) for p in ps],eligible_as_final=False))
stop=read(R/'final-stop-audit.json');assert stop['container_stopped']
shape=dict(shape=r['shape'],M=1152,N=2048,K=5120,physical_gpu=7,rows=rows,removed_rows=[],default_us=med('prod'),tuned_us=med(r['tuned_label']),final_us=None,flydsl_us=med('flydsl'),tuned_label=r['tuned_label'],final=None,default_vs_flydsl_paired_delta_us=pair('prod','flydsl').get('paired_delta_us'),tuned_vs_flydsl_paired_delta_us=pair(r['tuned_label'],'flydsl').get('paired_delta_us'),final_vs_flydsl_paired_delta_us=None,largest_paired_delta_spread_us=noise,window_method='3 s sustained, last 2 s',accepted_orders=len(ds),slots=26,run_files=[str(p.relative_to(W)) for p in fs if p.exists()],previous_final_us=med('previous_final'),diagnostic_contrasts=contrasts,candidate_timings={v['label']:dict(median_us=med(v['label']),vs_flydsl=pair(v['label'],'flydsl'),extended_rejected=v['label'] in rejected) for v in r['variants']})
result=dict(status='BLOCKED',blocker='Intermittent wrong results reproduced; no final replacement with complete correctness, performance and chain attribution.',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions; PyTorch Y[N,M]=X[N,K]@W[M,K].T',physical_gpus=[7],shapes=[shape],short_validation=short,complete_paired_set=paired_complete,extended_validation=dict(attempts=extended,strict_slot_checks=strict,stress_launches=stress,failures=failures,cause_reproduced=False,failure_reproduced=True,repair=None),completion_and_lifetime_controls=control_measurements,container_stop_audit=stop)
def clean(x):
 if isinstance(x,float) and not math.isfinite(x):return None
 if isinstance(x,dict):return {k:clean(v) for k,v in x.items()}
 if isinstance(x,list):return [clean(v) for v in x]
 return x
(W/'results.json').write_text(json.dumps(clean(result),indent=2,allow_nan=False)+'\n')
lines=['# n2048chk: BLOCKED on intermittent correctness','','- hipBLASLt descriptor M=1152, N=2048, K=5120. PyTorch Y[N,M]=X[N,K]@W[M,K].T. Physical GPU7 only.','- Reproduced wrong results; no final replacement with complete correctness, performance and chain attribution. No candidate is promoted. Assembly graph replay excludes host API and heuristic overhead.',f'- Retained {strict:,} extended strict slot checks and {stress:,} stress launches across {len(extended)} attempts. Attempts include forward/reverse/random slot orders and independent-stream same-task compute load. Failed and aborted attempts remain explicit.','', 'The first retained fused rejection was reverse order, round4 slot3: 3043 bad elements in token864–959, feature960–991. This is one wave in an interior tile and excludes clipped partial-token handling for that rejection. The compact-scale chain row, both terminal-store choices, and SA byte-read replacements also failed. The earliest failing chain row is only established to the extent shown by the retained preceding-row tests.','', 'The following interventions did not establish a repair: complete global-load waits; immediate SA direct-to-LDS completion; ordinary SA register loads followed by explicitly waited LDS publication; their combination; three additional NOP wait states after SA direct-to-LDS; reverting aligned SA reads to the previous ds_read_u8 address/loads while preserving PLR; and ordinary SA/SB panel loads with explicitly completed LDS publication. Any delay controls that pass are diagnostic evidence, not a proven cause. FIFO accounting found no pending current-tile global operand at the existing frontier; this is not a hardware guarantee. ECC counters were zero.','', 'The terminal-store isolation changes only terminal dispatch. The direct candidate runs all 24 final-tile MFMAs and enters the existing direct BF16 whole-line store. It replaces the generated fused terminal MFMA/read/store interleave and is labelled lean-epilogue. The requested byte-read controls change only SA addressing, ds_read_b32 to ds_read_u8, and remove the aligned byte selectors. SB reads and native PLR are retained. Parent hashes and exact diffs are preserved.','']
totals={}
for attempt in extended:
 for n,q in attempt['checks'].items():
  t=totals.setdefault(n,dict(strict=0,stress=0,failures=0))
  t['strict']+=q.get('strict_slot_checks',0);t['stress']+=q.get('stress_launches',0);t['failures']+=int(not q['ok'] or bool(q.get('stress_mismatches')))
lines+=['| Candidate / control | Extended strict slot checks | Stress launches | Rejected attempts |','|---|---:|---:|---:|']
for n in ['widerow-JN-fwd_w1fc','epilogue_overlap','direct_terminal','previous_final','widerow-JN-fwd_w1fc_unaligned','epilogue_overlap_unaligned','direct_terminal_unaligned','epilogue_overlap_lgkm0','direct_terminal_lgkm0','epilogue_overlap_both0','direct_terminal_both0','epilogue_overlap_panel_regular','direct_terminal_panel_regular','srd_lifetime_wait0','m0_lifetime_wait0','direct_terminal_acc64','frontier_delay','mfma_delay15','mfma_delay31','lds_read_drain']:
 if n in totals:
  t=totals[n];lines.append(f'| {n} | {t["strict"]:,} | {t["stress"]:,} | {t["failures"]} |')
lines+=['']
pf=[x for x in failures if 'preceding-' in x['run_file']]
lines += ['Extended preceding-row tests rejected: '+(', '.join(sorted({x['label'] for x in pf})) if pf else 'none of the completed preceding-row checks')+'. See each attempt for completed check counts and gates.','']
first=next((q for q in rows if q['extended_rejected']),None)
if first:lines += [f'Earliest observed rejecting row: [{first["description"]}]({first["kernel_url"]}). The expanded preceding-row batch passed130k strict checks and50k stress launches for every preceding row; it rejected wide-row-activation-copies at random-load round435 slot1 with3015 bad elements. The following weights-first row and exact previous final also passed that batch. Passing later rows does not prove an intermittent cause is absent.','']
if ds:
 lines+=['| Paired diagnostic contrast (After − Before) | Δ µs | Spread µs |','|---|---:|---:|']
 for k,q in contrasts.items():lines.append(f'| {k} | {q["paired_delta_us"]:+.3f} | {q["paired_spread_us"]:.3f} |')
 lines+=['',f'Three requested orders: {len(ds)} accepted. Largest chain/endpoints paired spread {noise:.3f} µs. Every accepted timed kernel passed strict FP32 at all 26 slots, 20x determinism and 300-launch stress in that run. Short negative/head/tail validation: {short}. Current kernels have clean CI LLVM hazard scans; the exact previous source retains its shipped pattern. The extended failures make these performance results diagnostic.','', '| Kernel | Median µs | Paired Δ vs previous µs (% of Before) | Paired Δ vs FlyDSL µs | Required by / rejection |','|---|---:|---:|---:|---|']
 for q in rows:
  delta='—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%)'
  status=q.get('required_by','—')+('; extended rejection' if q['extended_rejected'] else '')
  lines.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {status} |')
 lines += [f'| FlyDSL (vLLM configuration) | {med("flydsl"):.3f} | — | — | — |','', '| Supplementary candidate | Median µs | Paired Δ vs FlyDSL µs |','|---|---:|---:|']
 for n in ['previous_final','widerow-JN-fwd_w1fc_unaligned','epilogue_overlap_unaligned','direct_terminal_unaligned']:
  v=next(v for v in r['variants'] if v['label']==n);p=v['spec'].split(':')[1].removeprefix('/workspace/');lines.append(f'| [{n}]({url+p}) | {med(n):.3f} | {pair(n,"flydsl")["paired_delta_us"]:+.3f} |')
 lines+=['', 'The complete paired set uses identical buffers for assembly and FlyDSL, 26-slot rotation above 400 MiB, sacrificial copies around prod, and 3-second sustained windows measured over the final 2 seconds. Absolute values are approximate; comparisons are paired within each order.']
else:lines+=['The paired timing set did not complete. No timing claims are made.']
if control_measurements:
 lines+=['', '| Conservative completion / lifetime control | Median µs | Paired Δ vs original fused µs | Paired Δ vs FlyDSL µs |','|---|---:|---:|---:|']
 for q in control_measurements:lines.append(f'| {q["label"]} | {q["median_us"]:.3f} | {q["vs_original_fused"]["paired_delta_us"]:+.3f} (spread {q["vs_original_fused"]["paired_spread_us"]:.3f}) | {q["vs_flydsl"]["paired_delta_us"]:+.3f} (spread {q["vs_flydsl"]["paired_spread_us"]:.3f}) |')
 lines+=['', 'These controls are measured in separate complete paired endpoint/chain sets. They are supplementary controls; the diagnostic chain above is unchanged. Complete global and LGKM waits preserved the fused candidate through234k strict checks and150k stress launches. The lifetime controls retain complete LGKM waits and drain global reads before changing SRDs or m0. The direct candidate with those same waits still failed. Extending its accumulator-readback padding from16 to64 wait states also failed in the random-load batch (round159,3059 bad elements). SRD/M0 lifetime controls on the complete-LGKM parent did not establish a replacement; the SRD variant failed its initial strict check, so it is an invalid control rather than evidence isolating the intermittent cause. A conservative passing control is insufficient to claim a practical repair when it costs the performance advantage. The exact microarchitectural cause remains unproven; further root-cause work is required before publishing a fast final.']
lines+=['',f'Raw attempts, gates, source scans and failure-localization evidence are linked from [results.json](results.json). Sources: finalchk2 parent4fe8e1d1; generator0dc576dd7fcbe34f99044e09748805557abd2e05; full CI46930039836 ROCm prefix; clean AITER78f416704fa989cc9db3765bcdccc10f89e8afb8; FlyDSL0.4.0. Default CI develop library and generated subtile sources differ as recorded in finalchk2. The owned container was stopped.','']
(W/'RESULTS.md').write_text('\n'.join(lines));print('RENDERED BLOCKED',len(ds),strict,stress,len(failures))
