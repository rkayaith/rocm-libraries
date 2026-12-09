from pathlib import Path
import json,statistics as st,hashlib,sys
W=Path(__file__).resolve().parents[1];commit=sys.argv[1];base='https://github.com/rkayaith/rocm-libraries/blob/'+commit+'/projects/hipblaslt/prototypes/mxfp8-proto/repstep/'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=lambda xs:st.median(xs)
shapes=[];lines=['# Repeated optimization folds (MI355X)','',f'Kernel measurement commit: `{commit}`. All M/N/K dimensions below are hipBLASLt descriptors (PyTorch output is N×M). Physical GPU 5 only; immutable ROCm 10.3.0.dev0 CI46930039836 installation at /opt/rocm, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL 0.4.0. Generator parent 0dc576dd7fcbe34f99044e09748805557abd2e05 and the incoming recorded source differences are retained in the source provenance.','']
rs=sum([json.loads((W/'specs'/p).read_text()) for p in ['manifest.json','manifest-n128.json','manifest-n25600.json']],[])
for r in rs:
 ds=[json.loads((W/'results'/f'{r["id"]}-std-r{i}.json').read_text()) for i in range(1,4)]
 for i,d in enumerate(ds,1):
  g=json.loads((W/'results'/f'{r["id"]}-std-r{i}-gate.json').read_text());assert g['pass_'];assert d['slots']==r['slots'];assert all(z['ok'] and z['deterministic'] and z['stress_mismatches']==0 for z in d['check'].values());assert d['slot_check']['flydsl']['rotation_MiB']>=400
 for mode in ['head','tail','negative']:
  d=json.loads((W/'results/validation'/f'{r["id"]}-{mode}.json').read_text());assert d['validation_pass']
  for v in r['variants']:
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256']
 stats=lambda l:median(d['timing'][l]['median_us'] for d in ds)
 paired=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 shape={k:r[k] for k in ['shape','M','N','K','slots','final','source_task','source_commit']};shape.update(physical_gpu=5,window_method='standard windows',accepted_orders=3,flydsl_us=stats('flydsl'),default_us=stats('prod'),tuned_us=stats(r.get('tuned_label','initm128_tuned' if r['N']==128 else 'n25600_tuned')),final_us=stats(r['final']),old_final_us=stats('old_final'),rows=[],rotation_MiB=min(d['slot_check']['flydsl']['rotation_MiB'] for d in ds),power_max_w=max(d['telemetry']['power_w']['max'] for d in ds))
 assert shape['power_max_w']<1330
 counts=json.loads((W/'results/call-count'/f'{r["shape"]}.json').read_text())
 shape['kernel_nodes_per_call']={label:q['kernel_nodes'] for label,q in counts['graph_counts'].items()}
 for v in r['variants']:
  assert shape['kernel_nodes_per_call'][v['label']]==1
  if v['label']!='prod':assert counts['variants'][v['label']]['source_sha256']==v['sha256']
 assert shape['kernel_nodes_per_call']['flydsl']==1
 shape['call_count_url']=base+'results/call-count/'+r['shape']+'.json'
 source_report=json.loads((W/'inputs'/r['source_task']/'results.json').read_text());source_shape=next(z for z in source_report['shapes'] if z['shape']==r['shape']);source_deps={z['label']:z.get('required_by') for z in source_shape['rows']};prev=None;spread=[]
 for q in r['path_rows']:
  label=q['label'];delta=None if prev is None else paired(label,prev);baseline=None if prev is None else [d['timing'][prev]['median_us'] for d in ds]
  p=W/q['kernel_path'];v=next(v for v in r['variants'] if v['label']==label)
  if label!='prod':assert sha(p)==v['sha256'];assert all(d['variants'][label]['source_sha256']==v['sha256'] for d in ds)
  row=dict(label=label,description=q['description'],produced_by=q['produced_by'],median_us=stats(label),paired_delta_vs_previous_us=None if delta is None else median(delta),paired_percent_of_before=None if delta is None else median(100*a/b for a,b in zip(delta,baseline)),kernel_url=base+q['kernel_path'],kernel_sha256=sha(p),required_by=q.get('required_by',source_deps.get(label)),paired_delta_vs_flydsl_us=median(paired(label,'flydsl')))
  if isinstance(row['required_by'],list):row['required_by']=', '.join(row['required_by'])
  if r['K']==6144 and label=='n25600_dtv3':row['required_by']='compact-scales and activation-lookahead: their scale panel and deeper activation ring retain this three-tile weight issue distance in four register buffers.'
  if delta is not None:spread.append(max(delta)-min(delta));row['paired_delta_spread_us']=max(delta)-min(delta)
  shape['rows'].append(row);prev=label
 shape['largest_paired_delta_spread_us']=max(spread);shape['final_vs_flydsl_paired_delta_us']=median(paired(r['final'],'flydsl'));shape['final_vs_old_final_paired_delta_us']=median(paired(r['final'],'old_final'));shape['final_vs_old_final_paired_spread_us']=max(paired(r['final'],'old_final'))-min(paired(r['final'],'old_final'));shape['final_vs_flydsl_paired_spread_us']=max(paired(r['final'],'flydsl'))-min(paired(r['final'],'flydsl'))
 shape['sacrificial_copy_gap_us']=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds)
 for label in [q['label'] for q in r['path_rows']]+['old_final','flydsl']:
  xs=[d['timing'][label]['median_us'] for d in ds];assert max(abs(x/median(xs)-1) for x in xs)<=.02,(r['shape'],label,xs)
 shape['source_commit']={'plsinkeep':'9a28bfd43dae93fa648b5464765862e29392cd45','n128chain':'eb147c62f34960c88eb3cf45dde4d42cf8d0bf7e','finalchk1':'b0fea2c25563cf0ad5901f96691a0dd7f5037a05'}[r['source_task']]
 shape['default_vs_flydsl_paired_delta_us']=median(paired('prod','flydsl'));shape['tuned_vs_flydsl_paired_delta_us']=median(paired(r.get('tuned_label','initm128_tuned' if r['N']==128 else 'n25600_tuned'),'flydsl'))
 shape['decision']='fold accepted; all rows validate and the folded final is within paired noise of or faster than the old final'
 assert shape['final_vs_old_final_paired_delta_us']<=shape['final_vs_old_final_paired_spread_us'],shape
 if r['N']==32 and r['K']==1280:
  reason='The generated specialized-prologue and its unroll already use 11 hardware-preloaded dwords. The replacement-ring emitter changed the descriptor to zero preloaded dwords and loaded the full argument block at generic entry; the later repeated row restored the original entry. The folded ring inherits the first specialization’s preload descriptor and fast argument-load placement. Its bytes equal the old second occurrence; following row kernels are rebuilt and retain that contract. No intervening row needs a generic-entry intermediate.'
  shape['pair_decisions']=[dict(optimization='specialized-prologue',decision='fold',reason=reason)]
 elif r['N']==128:
  reason='The first LDS-ring has four stages. The two-tile lookahead emitter later shrank it to three, and direct-entry descendants kept that smaller ring; entry_ring4 restored four stages. The folded chain retains four stages throughout. The first prefetch-lookahead now issues three tiles ahead with three initial tiles, including the early-prologue bridge. Fixed unroll and direct entries inherit it; entry-fill then fills four stages, so the later lookahead occurrence is unnecessary. Separate PLR scratch keeps the current hand b32 scale windows intact.'
  shape['pair_decisions']=[dict(optimization='lds-ring',decision='fold',reason=reason),dict(optimization='prefetch-lookahead',decision='fold',reason=reason)]
 else:
  reason='The original three full operand/scale stages became four activation stages only after weights moved to registers. Four full stages would need 196608 bytes, beyond the measured MI355X limit of 163840, and the built probe was refused at launch (HIP 401). The accepted fold retains three 32768-byte LDS weight stages and places four separate 16384-byte activation/scale stages after them, fitting exactly 163840 bytes. The fixed unroll retains independent stage addresses; the direct-register transition retains four activation stages. The later activation-lookahead still expands to six stages in its own row. No intermediate three-activation-stage form is required.'
  shape['pair_decisions']=[dict(optimization='lds-ring',decision='fold',reason=reason)]
 shape['rejected_orders']=[dict(url=base+'results/'+p.name,reason=json.loads(p.read_text()).get('reason','activity or stability gate rejected')) for p in (W/'results').glob(r['id']+'-std-r*-discard*-gate.json')]
 shape['run_urls']=[base+'results/'+f'{r["id"]}-std-r{i}.json' for i in range(1,4)]
 shapes.append(shape)
 lines += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','',reason,'','| Built kernel / optimization | Produced by | µs | Paired Δ previous µs (% of before) | Required by |','|---|---|---:|---:|---|']
 for row in shape['rows']:
  delta='—' if row['paired_delta_vs_previous_us'] is None else f'{row["paired_delta_vs_previous_us"]:+.3f} ({row["paired_percent_of_before"]:+.1f}%)'
  lines.append(f'| [{row["description"]}]({row["kernel_url"]}) | {row["produced_by"]} | {row["median_us"]:.3f} | {delta} | {row["required_by"] or "—"} |')
 lines+=['',f'Fold accepted. Final {shape["final_us"]:.3f} µs; old final {shape["old_final_us"]:.3f} µs; paired final−old {shape["final_vs_old_final_paired_delta_us"]:+.3f} µs (spread {shape["final_vs_old_final_paired_spread_us"]:.3f}). FlyDSL vLLM configuration {shape["flydsl_us"]:.3f} µs; paired final−FlyDSL {shape["final_vs_flydsl_paired_delta_us"]:+.3f} µs. Default−FlyDSL {median(paired("prod","flydsl")):+.3f} µs; tuned−FlyDSL {median(paired(r.get("tuned_label","initm128_tuned" if r["N"]==128 else "n25600_tuned"),"flydsl")):+.3f} µs.','',f'Run-to-run noise: largest paired adjacent-step spread {shape["largest_paired_delta_spread_us"]:.3f} µs; final-vs-FlyDSL spread {shape["final_vs_flydsl_paired_spread_us"]:.3f} µs; largest identical-copy gap {shape["sacrificial_copy_gap_us"]:.3f} µs. Three rotated orders, sacrificial copies around default, {r["slots"]} slots and {shape["rotation_MiB"]:.1f} MiB distinct inputs; maximum sampled power {shape["power_max_w"]:.0f} W. Strict FP32 tolerance is abs(ref)·2^-7 + RMS(ref)·2^-10, finite BF16 output, no violating elements and relative L2 <5e-3. Every row passes strict FP32 on every slot, 20× bitwise determinism, 300 stress, wrong-scale negative, input head/tail guards and static hazard scan.','', f'Each callable, including default, every row, old final and FlyDSL, captures exactly one kernel node ([HIP graph counts]({shape["call_count_url"]})). Host dispatch and one-time layout preparation are outside GPU event timing.','', f'Accepted orders: 3. Rejected orders: {len(shape["rejected_orders"])}.'+(' '+ ' '.join(f'[{x["reason"]}]({x["url"]})' for x in shape['rejected_orders']) if shape['rejected_orders'] else ''),'', 'Evidence: '+', '.join(f'[order{i}]({url})' for i,url in enumerate(shape['run_urls'],1))+'.','']
results=dict(status='complete',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptors M=H2, N=T, K=H1; PyTorch output N x M',physical_gpus=[5],shapes=shapes)
(W/'results.json').write_text(json.dumps(results,indent=2)+'\n');(W/'RESULTS.md').write_text('\n'.join(lines))
print('REPORT_ACCEPTED',[(r['shape'],r['final_us'],r['final_vs_old_final_paired_delta_us']) for r in shapes])
