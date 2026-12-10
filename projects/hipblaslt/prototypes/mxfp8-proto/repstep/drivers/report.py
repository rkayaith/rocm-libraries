from pathlib import Path
import json,statistics as st,hashlib,sys
W=Path(__file__).resolve().parents[1];commit=sys.argv[1];base='https://github.com/rkayaith/rocm-libraries/blob/'+commit+'/projects/hipblaslt/prototypes/mxfp8-proto/repstep/'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=lambda xs:st.median(xs)
audits=json.loads((W/'specs/schedule-audit.json').read_text())
removals=json.loads((W/'specs/removal-decisions.json').read_text()) if (W/'specs/removal-decisions.json').exists() else []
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
 anchor_names={'ring_step':'lds-ring'}
 for z in source_shape['rows']+r['path_rows']:
  desc=z['description'].lstrip('+ ').replace('`','');anchor_names[z['label']]=desc.split(':',1)[0].split(' (',1)[0]
 def anchors(reason):
  if not reason:return reason
  if isinstance(reason,list):reason=', '.join(reason)
  for label in sorted(anchor_names,key=len,reverse=True):reason=__import__('re').sub(r'\b'+__import__('re').escape(label)+r'\b',lambda m:anchor_names[label],reason)
  return reason
 for q in r['path_rows']:
  label=q['label'];delta=None if prev is None else paired(label,prev);baseline=None if prev is None else [d['timing'][prev]['median_us'] for d in ds]
  p=W/q['kernel_path'];v=next(v for v in r['variants'] if v['label']==label)
  if label!='prod':assert sha(p)==v['sha256'];assert all(d['variants'][label]['source_sha256']==v['sha256'] for d in ds)
  row=dict(label=label,description=q['description'],produced_by=q['produced_by'],median_us=stats(label),paired_delta_vs_previous_us=None if delta is None else median(delta),paired_percent_of_before=None if delta is None else median(100*a/b for a,b in zip(delta,baseline)),kernel_url=base+q['kernel_path'],kernel_sha256=sha(p),required_by=q.get('required_by',source_deps.get(label)),paired_delta_vs_flydsl_us=median(paired(label,'flydsl')))
  row['required_by']=anchors(row['required_by'])
  if r['N']==128 and label!='prod':
   lineage=next(x for x in __import__('json').loads((W/'specs/attributed-lineage.json').read_text()) if x['label']==label);assert lineage['sha256']==sha(p);assert lineage['parent_sha256']==sha(W/lineage['parent_source']);row['parent_sha256']=lineage['parent_sha256'];row['parent_kernel_url']=base+lineage['parent_source'];row['diff_url']=base+lineage['diff']
  if r['N']==128 and label=='initm128_ring3one':
   proof=next(x for x in removals if x['label']=='no_native_lookahead');row['required_by']=f'prefetch-lookahead and k-loop-unroll4: the replacement loop needs three stages to issue two tiles ahead while the current tile is live. Removing that distance at the final regresses {proof["paired_removal_minus_final_us"]:+.3f} µs versus {proof["paired_delta_spread_us"]:.3f} µs paired spread. The one-tile ring is measured separately before the lookahead row.'
  if r['K']==6144 and label=='n25600_dtv3':
   proof=next(x for x in removals if x['label']=='no_weight_lookahead');row['required_by']=f'AIHPBLAS-5999-compact-scales, prologue-trim and activation-lookahead: their final schedule retains three-tile weight distance in four register buffers. Removing it at the final (two-tile distance, three buffers) regresses {proof["paired_removal_minus_final_us"]:+.3f} µs versus {proof["paired_delta_spread_us"]:.3f} µs paired spread.'
  if delta is not None:spread.append(max(delta)-min(delta));row['paired_delta_spread_us']=max(delta)-min(delta)
  shape['rows'].append(row);prev=label
 shape['largest_paired_delta_spread_us']=max(spread);shape['final_vs_flydsl_paired_delta_us']=median(paired(r['final'],'flydsl'));shape['final_vs_old_final_paired_delta_us']=median(paired(r['final'],'old_final'));shape['final_vs_old_final_paired_spread_us']=max(paired(r['final'],'old_final'))-min(paired(r['final'],'old_final'));shape['final_vs_flydsl_paired_spread_us']=max(paired(r['final'],'flydsl'))-min(paired(r['final'],'flydsl'))
 shape['sacrificial_copy_gap_us']=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds)
 for label in [q['label'] for q in r['path_rows']]+['old_final','flydsl']:
  xs=[d['timing'][label]['median_us'] for d in ds];assert max(abs(x/median(xs)-1) for x in xs)<=.02,(r['shape'],label,xs)
 shape['source_commit']={'plsinkeep':'9a28bfd43dae93fa648b5464765862e29392cd45','n128chain':'eb147c62f34960c88eb3cf45dde4d42cf8d0bf7e','finalchk1':'b0fea2c25563cf0ad5901f96691a0dd7f5037a05'}[r['source_task']]
 shape['default_vs_flydsl_paired_delta_us']=median(paired('prod','flydsl'));shape['tuned_vs_flydsl_paired_delta_us']=median(paired(r.get('tuned_label','initm128_tuned' if r['N']==128 else 'n25600_tuned'),'flydsl'))
 shape['decision']='fold accepted; all rows validate and the folded final is within paired noise of or faster than the old final'
 shape['final_vs_old_final_noise_bound_us']=max(shape['final_vs_old_final_paired_spread_us'],shape['sacrificial_copy_gap_us'])
 assert shape['final_vs_old_final_paired_delta_us']<=shape['final_vs_old_final_noise_bound_us'],shape
 if r['N']==32 and r['K']==1280:
  reason='The generated specialized-prologue and its unroll already use 11 hardware-preloaded dwords. The replacement-ring emitter changed the descriptor to zero preloaded dwords and loaded the full argument block at generic entry; the later repeated row restored the original entry. The folded ring inherits the first specialization’s preload descriptor and fast argument-load placement. Its bytes equal the old second occurrence; following row kernels are rebuilt and retain that contract. No intervening row needs a generic-entry intermediate.'
  shape['pair_decisions']=[dict(optimization='specialized-prologue',decision='fold',reason=reason)]
 elif r['N']==128:
  trial=json.loads((W/'specs/pgr2-decision.json').read_text());assert trial['native_PGR2_valid'] and trial['native_lds_stages']==2
  proof=next(x for x in removals if x['label']=='no_native_lookahead')
  reason=f'Option (b) accepted. The PGR2 generator trial succeeds with MT64×64×256, four waves, PLR1 and PostLoopStoreInNll=1, but emits two 33792-byte XOR-swapped LDS buffers (67584 bytes), rather than the required three stages. The generated chain base therefore remains PGR1 with one-tile distance and two LDS buffers. The tuned row is PGR2. last-arrival-splitk now retains the native generated PGR1 loop and changes only the reducer. lds-ring separately introduces three stages at one-tile distance. prefetch-lookahead separately changes distance to two tiles. All descendants are rebuilt on that schedule. Removing two-tile distance from the final regresses {proof["paired_removal_minus_final_us"]:+.3f} µs (paired spread {proof["paired_delta_spread_us"]:.3f}); lds-ring supplies the stage needed by prefetch-lookahead and k-loop-unroll4. Four-stage depth and three-tile distance remain removed after their earlier final-level checks were within noise.'
  shape['generator_trial']=dict(trial,config_url=base+trial['config_path'],state_url=base+trial['state_path'],kernel_url=base+trial['source_path'])
  shape['pair_decisions']=[dict(optimization='lds-ring',decision='retain separate three-stage/one-tile row; remove fourth stage',reason=reason),dict(optimization='prefetch-lookahead',decision='retain separate two-tile row; remove third-tile distance',reason=reason)]
  shape['decision']='native PGR1 reducer, three-stage ring and two-tile lookahead measured as separate rows; final accepted within paired noise of eafad7f0'
  oldv=next(v for v in r['variants'] if v['label']=='old_final');shape['old_final_revision']='eafad7f0fd15d6caf5130b3f538fe83a966cfd0a';shape['old_final_kernel_url']=base+oldv['spec'].split(':')[1].removeprefix('/workspace/');shape['old_final_sha256']=oldv['sha256'];shape['final_matches_old_source']=oldv['sha256']==next(v for v in r['variants'] if v['label']==r['final'])['sha256'];assert shape['final_matches_old_source'];assert all(d['variants'][r['final']]['hsaco_sha256']==d['variants']['old_final']['hsaco_sha256'] for d in ds)

 else:
  reason='The original three full operand/scale stages became four activation stages only after weights moved to registers. Four full stages would need 196608 bytes, beyond the measured MI355X limit of 163840, and the built probe was refused at launch (HIP 401). The accepted fold retains three 32768-byte LDS weight stages and places four separate 16384-byte activation/scale stages after them, fitting exactly 163840 bytes. The fixed unroll retains independent stage addresses; the direct-register transition retains four activation stages. The later activation-lookahead still expands to six stages in its own row. No intermediate three-activation-stage form is required.'
  shape['pair_decisions']=[dict(optimization='lds-ring',decision='fold',reason=reason)]
 shape['final_level_removal_checks']=[]
 for proof in [x for x in removals if x['shape']==r['shape']]:
  labels={'no_ring_and_lookahead':'three-stage ring and two-tile lookahead','no_extra_lookahead':'four-stage ring and two-tile lookahead','no_weight_lookahead':'two-tile weight distance in three register buffers','no_native_lookahead':'three-stage final with native one-tile global distance'}
  proof=dict(proof,description=labels[proof['label']])
  p=W/proof['kernel_path'];assert sha(p)==proof['sha256']
  tag=Path(proof['run_paths'][0]).name.split('-std-r')[0]
  graph=json.loads((W/'results/call-count'/f'{tag}.json').read_text());assert graph['graph_counts'][proof['label']]['kernel_nodes']==1;assert graph['variants'][proof['label']]['source_sha256']==proof['sha256']
  for mode in ['head','tail','negative']:
   v=json.loads((W/'results/validation'/f'{tag}-{mode}.json').read_text());assert v['validation_pass'];assert v['variants'][proof['label']]['source_sha256']==proof['sha256']
  proof=dict(proof,kernel_nodes_per_call=1,call_count_url=base+'results/call-count/'+tag+'.json')
  for rel in proof['run_paths']:
   d=json.loads((W/rel).read_text());gate=json.loads((W/rel.replace('.json','-gate.json')).read_text());assert gate['pass_'];assert d['variants'][proof['label']]['source_sha256']==proof['sha256'];assert all(v['ok'] and v['deterministic'] and v['stress_mismatches']==0 for v in d['check'].values());assert d['slot_check']['flydsl']['rotation_MiB']>=400;assert d['telemetry']['power_w']['max']<1330
  x=dict(proof,kernel_url=base+proof['kernel_path'],run_urls=[base+p for p in proof['run_paths']]);shape['final_level_removal_checks'].append(x)
 audit=next(x for x in audits if x['shape']==r['shape']);shape['schedule_audit']=dict(audit,url=base+'specs/schedule-audit.json');
 for entry in shape['schedule_audit']['rows']:
  assert sha(W/entry['source'])==entry['sha256'];entry['kernel_url']=base+entry['source']
 shape['rejected_orders']=[dict(url=base+'results/'+p.name,reason=json.loads(p.read_text()).get('reason','activity or stability gate rejected')) for p in (W/'results').glob(r['id']+'-std-r*-discard*-gate.json')]
 shape['run_urls']=[base+'results/'+f'{r["id"]}-std-r{i}.json' for i in range(1,4)]
 shapes.append(shape)
 lines += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','',reason,'','| Built kernel / optimization | Produced by | µs | Paired Δ previous µs (% of before) | Required by |','|---|---|---:|---:|---|']
 for row in shape['rows']:
  delta='—' if row['paired_delta_vs_previous_us'] is None else f'{row["paired_delta_vs_previous_us"]:+.3f} ({row["paired_percent_of_before"]:+.1f}%)'
  lines.append(f'| [{row["description"]}]({row["kernel_url"]}) | {row["produced_by"]} | {row["median_us"]:.3f} | {delta} | {row["required_by"] or "—"} |')
 if r['N']==128:lines += ['', 'Generated PGR2 trial: [exact assembly]('+base+trial['source_path']+'), [resolved state]('+base+trial['state_path']+'), [input configuration]('+base+trial['config_path']+'). The rejected option is a generation diagnostic, outside the timed path.']
 lines += ['', 'Stage/lookahead audit ([source inventory]('+base+'specs/schedule-audit.json)):', '']
 lines += ['- '+finding for finding in audit['findings']]
 for x in shape['final_level_removal_checks']:
  lines+=['',f'Final-level check: [{x["description"]}]({x["kernel_url"]}), removal−final {x["paired_removal_minus_final_us"]:+.3f} µs (paired spread {x["paired_delta_spread_us"]:.3f}); decision: {x["decision"]}. Evidence: '+', '.join(f'[order{i}]({u})' for i,u in enumerate(x['run_urls'],1))+'.']
 lines+=['',f'{"Rebuilt chain accepted" if r["N"]==128 and removals else "Fold accepted"}. Final {shape["final_us"]:.3f} µs; old final {shape["old_final_us"]:.3f} µs; paired final−old {shape["final_vs_old_final_paired_delta_us"]:+.3f} µs (spread {shape["final_vs_old_final_paired_spread_us"]:.3f}; noise bound including identical-copy gap {shape["final_vs_old_final_noise_bound_us"]:.3f}). FlyDSL vLLM configuration {shape["flydsl_us"]:.3f} µs; paired final−FlyDSL {shape["final_vs_flydsl_paired_delta_us"]:+.3f} µs. Default−FlyDSL {median(paired("prod","flydsl")):+.3f} µs; tuned−FlyDSL {median(paired(r.get("tuned_label","initm128_tuned" if r["N"]==128 else "n25600_tuned"),"flydsl")):+.3f} µs.','',f'Run-to-run noise: largest paired adjacent-step spread {shape["largest_paired_delta_spread_us"]:.3f} µs; final-vs-FlyDSL spread {shape["final_vs_flydsl_paired_spread_us"]:.3f} µs; largest identical-copy gap {shape["sacrificial_copy_gap_us"]:.3f} µs. Three rotated orders, sacrificial copies around default, {r["slots"]} slots and {shape["rotation_MiB"]:.1f} MiB distinct inputs; maximum sampled power {shape["power_max_w"]:.0f} W. Strict FP32 tolerance is abs(ref)·2^-7 + RMS(ref)·2^-10, finite BF16 output, no violating elements and relative L2 <5e-3. Every row passes strict FP32 on every slot, 20× bitwise determinism, 300 stress, wrong-scale negative, input head/tail guards and static hazard scan.','', f'Each callable, including default, every row, old final and FlyDSL, captures exactly one kernel node ([HIP graph counts]({shape["call_count_url"]})). Host dispatch and one-time layout preparation are outside GPU event timing.','', f'Accepted orders: 3. Rejected orders: {len(shape["rejected_orders"])}.'+(' '+ ' '.join(f'[{x["reason"]}]({x["url"]})' for x in shape['rejected_orders']) if shape['rejected_orders'] else ''),'', 'Evidence: '+', '.join(f'[order{i}]({url})' for i,url in enumerate(shape['run_urls'],1))+'.','']
results=dict(status='complete',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptors M=H2, N=T, K=H1; PyTorch output N x M',physical_gpus=[5],shapes=shapes)
(W/'results.json').write_text(json.dumps(results,indent=2)+'\n');(W/'RESULTS.md').write_text('\n'.join(lines))
print('REPORT_ACCEPTED',[(r['shape'],r['final_us'],r['final_vs_old_final_paired_delta_us']) for r in shapes])
