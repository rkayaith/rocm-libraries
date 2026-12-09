# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Only accepted full run sets contribute to this report; no preliminary timings."""
from pathlib import Path
import json,sys,statistics as st,hashlib
W=Path(__file__).resolve().parents[1];commit=sys.argv[1];root=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/mt16trim/'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=st.median
stop=json.loads((W/'results/stop-audit.json').read_text());assert stop['all_stopped'] and stop['physical_gpus']==[5,6] and stop['root_free_GiB']>=50
rebuild=json.loads((W/'results/rebuild.json').read_text());assert len(rebuild)==sum(len(r['variants'])-1 for r in json.loads((W/'specs/manifest.json').read_text())) and all(q['exact_match'] for q in rebuild)
manifest=json.loads((W/'specs/manifest.json').read_text());static=json.loads((W/'results/static.json').read_text());lineage=json.loads((W/'specs/lineage.json').read_text());shapes=[];decisions={d['shape']:d for d in json.loads((W/'results/decisions.json').read_text())}
for r in manifest:
 files=sorted((W/'results').glob(r['id']+'-std-r[123].json'));assert len(files)==3,files
 data=[json.loads(p.read_text()) for p in files]
 labels=[v['label'] for v in r['variants']]+['flydsl','sacL','sacR'];specs={v['label']:v for v in r['variants']}
 for p,d in zip(files,data):
  gate=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert gate['pass_'],p
  assert not d.get('quick_screen_slot0_only') and d['slots']==r['slots'] and set(d['timing'])==set(labels),p
  assert all(x['ok'] and x['deterministic'] and (label=='flydsl' or x['repeat']==20) and x['stress_launches']==300 and x['stress_mismatches']==0 for label,x in d['check'].items()),p
  assert d['telemetry']['power_w']['max']<1330,'sustained windows required'
  for v in r['variants']:
   assert v['spec'] in d['argv']
   if v['label']!='prod':assert next(x for x in static if x['shape']==r['shape'] and x['label']==v['label'])['remaining_unmatched']==0
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==sha(W/v['spec'].split(':')[1].removeprefix('/workspace/'))==v['sha256']
  assert len(set(tuple(d['order']) for d in data))==3
  assert all(d['slot_check'][label]['slots']==r['slots'] and d['slot_check'][label]['rotation_MiB']>=400 for label in labels if label not in ['sacL','sacR'])
 for mode in ['head','tail','negative']:
  d=json.loads((W/'results/validation'/f"{r['id']}-{mode}.json").read_text());assert d['validation_pass']
  assert set(d['check'])==set(specs)|{'flydsl'}
  for v in r['variants']:
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256']
  assert all(not x['ok'] for x in d['check'].values()) if mode=='negative' else all(x['ok'] and x['deterministic'] and x['stress_mismatches']==0 for x in d['check'].values())
 def values(k):return [d['timing'][k]['median_us'] for d in data]
 def paired(a,b):return [x-y for x,y in zip(values(a),values(b))]
 def spread(v):return max(v)-min(v)
 path=[dict(label='prod',description='hipBLASLt default (`hipb_mm`, fresh selected-kernel replay)',produced_by='shipped library',kernel_path=f"kernels/{r['shape']}-prod.disasm"),dict(label='tuned',description='`tuned-kernels`: current generated comparator from smalltile',produced_by='generated (TensileLite)',kernel_path=f"kernels/{r['shape']}-tuned.s")]+r['path_rows']
 rows=[];prev=None
 decision=decisions[r['shape']]
 assert decision['removal_matches'],decision
 if not decision['keep_specialized']:
  path=[q for q in path if q['label']!='specialized_prologue']
  for q in path:
   if q['label'] in ['prologue_trim','aihpblas5998_preshuffle','preshuffle_to_registers','output_store_hint','kernarg_preload_loads']:
    label='nospec_'+q['label'];q.update(label=label,kernel_path=f"kernels/{r['shape']}-{label}.s")
 for q in path:
  label=q['label'];p=W/q['kernel_path'];assert p.exists()
  pairs=paired(label,prev) if prev else None;fly=paired(label,'flydsl')
  row=dict(**q,median_us=median(values(label)),paired_delta_vs_previous_us=median(pairs) if pairs else None,paired_delta_spread_us=spread(pairs) if pairs else None,paired_delta_sd_us=st.pstdev(pairs) if pairs else None,paired_percent_of_before=median([100*x/y for x,y in zip(pairs,values(prev))]) if pairs else None,paired_delta_vs_flydsl_us=median(fly),paired_delta_vs_flydsl_spread_us=spread(fly),kernel_url=root+q['kernel_path'],source_sha256=sha(p),launch_spec=specs[label]['spec'],hsaco_sha256=data[0]['variants'][label]['hsaco_sha256'],per_order_us=values(label),provenance=next((x for x in lineage if x['shape']==r['shape'] and x['label']==label),None))
  assert len({d['variants'][label]['hsaco_sha256'] for d in data})==1
  if label!='prod':assert next(x for x in static if x['shape']==r['shape'] and x['label']==label)['remaining_unmatched']==0
  rows.append(row);prev=label
 # Audit positive steps against adjacent built-step variation, excluding the library transition.
 chain_spread=max(spread(paired(rows[i]['label'],rows[i-1]['label'])) for i in range(2,len(rows)))
 positives=[dict(label=q['label'],paired_delta_us=q['paired_delta_vs_previous_us'],noise_bound_us=chain_spread) for q in rows[2:] if q['paired_delta_vs_previous_us']>0]
 assert all(q['paired_delta_us']<=max(chain_spread,decision['noise']) for q in positives),positives
 final=rows[-1]['label'];spairs=paired(final,'split_final');copy=[abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in data]
 deltas=[paired(row['label'],'flydsl') for row in rows]+[paired(rows[i]['label'],rows[i-1]['label']) for i in range(1,len(rows))]+[spairs]
 shapes.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu={1152:5,1792:6}[r['M']],bdf={1152:'0000:95:00.0',1792:'0000:e5:00.0'}[r['M']],rows=rows,default_us=median(values('prod')),tuned_label='tuned',tuned_us=median(values('tuned')),final=final,final_us=median(values(final)),flydsl_us=median(values('flydsl')),split_final_us=median(values('split_final')),split_final_kernel_url=root+f"kernels/{r['shape']}-split_final.s",split_final_source_sha256=specs['split_final']['sha256'],default_vs_flydsl_paired_delta_us=median(paired('prod','flydsl')),tuned_vs_flydsl_paired_delta_us=median(paired('tuned','flydsl')),final_vs_flydsl_paired_delta_us=median(paired(final,'flydsl')),final_vs_split_final_paired_delta_us=median(spairs),final_vs_split_final_paired_delta_spread_us=spread(spairs),largest_paired_delta_spread_us=max(map(spread,deltas)),largest_paired_delta_sd_us=max(map(st.pstdev,deltas)),largest_adjacent_chain_delta_spread_us=chain_spread,positive_step_audit=positives,sacrificial_copy_spread_us=max(copy),slots=r['slots'],accepted_orders=3,orders=[d['order'] for d in data],run_files=[str(p.relative_to(W)) for p in files],run_urls=[root+str(p.relative_to(W)) for p in files],power_max_w=max(d['telemetry']['power_w']['max'] for d in data),window_method='standard paired graph windows; 3 orders; full >=400 MiB rotation; sacrificial copies on both sides of default',flydsl_binding=data[0]['flydsl_binding'],validation=dict(strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,static='zero unmatched normalized shipped signatures; inherited generator hazards padded exactly as smalltile',source_hashes_match=True),removal_check=decision,current_final_us=median(values('current_final')),current_final_kernel_url=root+f"kernels/{r['shape']}-current_final.s",selected_final_vs_current_final_paired_delta_us=median(paired(final,'current_final'))))
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor M=weight/output-feature rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T',host='smci355-ccs-aus-n15-17.cs-aus.dcgpu',shapes=shapes,exceptions=['Hand-patched assembly results; default is fresh selected-library-kernel replay.'])
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lines=['# Trimmed MT16×16 chains on MI355X','','All dimensions are hipBLASLt descriptors: M=output-feature/weight rows, N=tokens, K=reduction; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Each shape uses its own complete three-order paired set, with the split-K final from chainfix and FlyDSL’s vLLM configuration on the same operands. Physical GPU 5 measures M=1152 and GPU 6 measures M=1792; N=32, K=5120.','','| M | N | K | Default µs | Tuned µs | Final µs | FlyDSL µs | Split-K final µs | Paired final − FlyDSL µs | Paired final − split-K µs |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|']
for r in shapes:lines.append('| '+' | '.join([str(r['M']),str(r['N']),str(r['K'])]+[f"{r[k]:.3f}" for k in ['default_us','tuned_us','final_us','flydsl_us','split_final_us','final_vs_flydsl_paired_delta_us','final_vs_split_final_paired_delta_us']])+' |')
for r in shapes:
 lines+=['',f"## M={r['M']}, N={r['N']}, K={r['K']}",'','| Built step | µs | Paired Δ previous µs (% of before) | Paired Δ FlyDSL µs | Exact kernel |','|---|---:|---:|---:|---|']
 for row in r['rows']:
  d=row['paired_delta_vs_previous_us'];delta='—' if d is None else f"{d:+.3f} ({row['paired_percent_of_before']:+.1f}%)"
  lines.append(f"| {row['description']} | {row['median_us']:.3f} | {delta} | {row['paired_delta_vs_flydsl_us']:+.3f} | [kernel]({row['kernel_url']}) |")
 decision=r['removal_check'];checks=decision['checks'];rm=checks['remove_six'];sd=checks['specialized_direct'];sf=checks['specialized_at_final']
 lines+=['',f"Removal check: the directly built kernarg-preload-loads kernel minus the [exact current mt16chain final]({root}kernels/{r['shape']}-current_final.s) is {rm['paired_delta_us']:+.3f} µs (three-order spread {rm['spread_us']:.3f} µs), within the complete-set comparison noise bound of {decision['noise']:.3f} µs. Scale preload, epilogue-argument overlap, weight-sharing XCD mapping, MFMA/LDS interleave, third weight-buffer entry fill and the third activation LDS stage are removed.", '',f"Specialized-prologue minus lean-epilogue is {sd['paired_delta_us']:+.3f} µs (spread {sd['spread_us']:.3f}); final with specialization minus the built final with the generic mapper is {sf['paired_delta_us']:+.3f} µs (spread {sf['spread_us']:.3f}). "+('Keep specialized-prologue: its direct gain or downstream dependency is negative in every order and exceeds the spread of the relevant paired comparisons.' if decision['keep_specialized'] else 'Drop specialized-prologue: both comparisons are within their paired comparison noise bound, and all downstream kernels validate with the generic mapper.'),'',f"The paired final minus [split-K final]({r['split_final_kernel_url']}) is {r['final_vs_split_final_paired_delta_us']:+.3f} µs; its three-order spread is {r['final_vs_split_final_paired_delta_spread_us']:.3f} µs. Run-to-run noise: the largest paired Δ spread across final-chain steps, FlyDSL comparisons and the split-K comparison is {r['largest_paired_delta_spread_us']:.3f} µs.", '',f"Every row passes strict FP32 checks in all {r['slots']} rotated slots (≥400 MiB), 20× determinism, 300 stress launches, wrong-scale negative and input head/tail guards. Static scans accept only clean or identical shipped patterns. Standard paired graph windows use sacrificial copies on both sides of default; sampled power peaks at {r['power_max_w']:.0f} W, below the 1330 W sustained-window threshold. Paired runs: "+', '.join(f'[order {i+1}]({u})' for i,u in enumerate(r['run_urls']))+'.']
lines+=['','## Built changes and provenance','','AIHPBLAS-5998-preshuffle changes the weight operand to COL16_4R16 while retaining direct-to-LDS weight loads and LDS reads. The fixed five-tile, two-stage DU1024 loop is built with that step. Preshuffle-to-registers uses the same layout and loop, changes weights to two direct-to-register buffers, and removes weight LDS traffic. Ordinary output stores and kernarg preload loads follow. The base is the exact hazard-padded smalltile MT16×16 DU1024 PGR2 LSU1 one-wave generated kernel, grid 144 / 224 without split K; requested PostLoopStoreInNll=1 is disabled by the generator’s DP eligibility rule.','','Generated ancestor: ROCm/rocm-libraries users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fcbe34f99044e09748805557abd2e05. CI ROCm libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c; TheRock 38faae63e02b7050279a6897528409631a50b700; clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; FlyDSL 0.4.0. Exact source SHA256, build parents and diffs identify the working-tree modifications. Current-final comparator sources are frozen from mt16chain 56aac936; split-K final source hashes exactly match chainfix’s finals.', '',f"Evidence: [build lineage]({root}specs/lineage.json), [static scans]({root}results/static.json), [rebuild verification]({root}results/rebuild.json), [source state]({root}results/source-state.json), [removal decisions]({root}results/decisions.json), [resources]({root}RESOURCES.md), [container stop audit]({root}results/stop-audit.json). All three owned containers are stopped."]
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');print('REPORT_DONE',[(r['shape'],r['final'],r['final_us']) for r in shapes])
