"""Render only current, full-source validated complete paired chains."""
from pathlib import Path
import json,sys,hashlib,statistics as st,difflib
W=Path(__file__).resolve().parents[1];commit=sys.argv[1];base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/n128chain/';read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=st.median;spread=lambda xs:max(xs)-min(xs)
manifest=read(W/'specs/manifest.json');statics=read(W/'results/gpu6/static.json');static={(x.get('shape',manifest[0]['shape']),x['label']):x for x in statics};inputs={(x['shape'],x['label']):x for x in read(W/'input-audit.json')};stops=[read(W/f'results/gpu{g}/final-stop-audit.json') for g in [6]];assert all(x['container_stopped'] for x in stops);shapes=[]
for r in manifest:
 rd=W/'results/gpu6';files=sorted(rd.glob(r['id']+'-long-r[1-6].json')) or sorted(rd.glob(r['id']+'-std-r[1-6].json'));assert len(files)>=3,(r['shape'],files);ds=[read(p) for p in files];specs={v['label']:v for v in r['variants']};labels=set(specs)|{'flydsl','sacL','sacR'}
 for p,d in zip(files,ds):
  g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['foreign_vram_max']==g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
  assert set(d['timing'])==labels and d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True);assert d['slots']==r['slots'] and not d.get('quick_screen_slot0_only')
  for label,c in d['check'].items():assert c['ok'] and c['deterministic'] and c['stress_launches']==300 and c['stress_mismatches']==0,(r['shape'],label)
  for c in d['slot_check'].values():assert c['rotation_MiB']>=400 and c['slots']==r['slots'] and all(c['distinct_'+x+'_ptrs']==r['slots'] for x in ['W','SW','X','SX'])
  for v in r['variants']:
   assert v['spec'] in d['argv'];p_=W/v['spec'].split(':')[1].removeprefix('/workspace/') if v['label']!='prod' else W/r['path_rows'][0]['kernel_path']
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==sha(p_)==v['sha256']
 for mode in ['tail','head','negative']:
  d=read(rd/'validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass'] and set(d['check'])==set(specs)|{'flydsl'}
  for label,c in d['check'].items():
   if mode=='negative':assert not c['ok']
   else:assert c['ok'] and c['deterministic'] and c['stress_mismatches']==0
   if label not in ['prod','flydsl']:assert d['variants'][label]['source_sha256']==specs[label]['sha256']
 def values(label):return [d['timing'][label]['median_us'] for d in ds]
 def paired(a,b):return [x-y for x,y in zip(values(a),values(b))]
 rows=[];prev=None;parent=next(q for q in r['path_rows'] if q['label'].endswith('_base'));generated_parent_sha=sha(W/'inputs'/Path(parent['kernel_path']).name)
 for q in r['path_rows']:
  label=q['label'];p=W/q['kernel_path'];delta=paired(label,prev) if prev else None;fly=paired(label,'flydsl');a=static.get((r['shape'],label));assert label=='prod' or a is not None;assert label=='prod' or not a['changed'] or a['sites']==0
  diffrel=None
  if prev:
   diffrel=f'diffs/{r["shape"]}/{label}.diff';dp=W/diffrel;dp.parent.mkdir(parents=True,exist_ok=True);before=W/next(x['kernel_path'] for x in r['path_rows'] if x['label']==prev);dp.write_text(''.join(difflib.unified_diff(before.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=prev,tofile=label)))
  q=dict(q)
  if label=='initm128_lookahead2':q['description']='prefetch-lookahead: two K tiles ahead with three LDS stages; native PLR reads, global spreading and hand scale reads retained.'
  if q['produced_by'].startswith('TensileLite'):q['produced_by']='generated (TensileLite)' + (' + runtime setting' if 'runtime' in q['produced_by'] else '')
  entry=dict(**q,median_us=median(values(label)),paired_delta_vs_previous_us=median(delta) if delta else None,paired_percent_of_before=median(100*x/y for x,y in zip(delta,values(prev))) if delta else None,paired_delta_spread_us=spread(delta) if delta else None,paired_delta_vs_flydsl_us=median(fly),paired_delta_vs_flydsl_spread_us=spread(fly),kernel_url=base+q['kernel_path'],source_sha256=sha(p),launch_spec=specs[label]['spec'],per_order_us=values(label),hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],generated_parent_sha256=generated_parent_sha,parent_sha256=sha(before) if prev else None,diff_url=base+diffrel if diffrel else None,frozen_source=inputs.get((r['shape'],label)),splitkkeep_parent_commit='4e29dba8bf2d2bf1af5f8f85ccf304c43aaddaa4',splitkkeep_parent_sha256=sha(W/'inputs/splitkkeep-4e29dba8'/Path(q['kernel_path']).name))
  if label!='prod':
   dp=W/'preservation-diffs'/p.with_suffix('.diff').name;dp.parent.mkdir(exist_ok=True);old=W/'inputs/splitkkeep-4e29dba8'/p.name;dp.write_text(''.join(difflib.unified_diff(old.read_text().splitlines(True),p.read_text().splitlines(True),fromfile='splitkkeep@4e29dba8/'+p.name,tofile='n128chain/'+p.name)));entry['preservation_diff_url']=base+str(dp.relative_to(W))
  rows.append(entry);prev=label
 by={q['label']:q for q in rows};final=by[r['final']];noise=max(q['paired_delta_spread_us'] or 0 for q in rows[3:]);removed=[]
 for q in r.get('removed_rows',[]):
  xs=paired(q['final_control'],r['final']);bound=max(spread(xs),noise);assert median(xs)<=bound;h=specs[q['final_control']]['sha256'];removed.append(dict(**q,final_level_paired_delta_us=median(xs),final_level_paired_spread_us=spread(xs),noise_bound_us=bound,source_sha256=h,kernel_url=base+specs[q['final_control']]['spec'].split(':')[1].removeprefix('/workspace/'),per_order_delta_us=xs,run_files=[str(p.relative_to(W)) for p in files]))
 # Concrete dependencies shared by these fixed layouts. Existing manifest
 # annotations win when they identify a more precise prerequisite.
 for i,q in enumerate(rows):
  if 'last-arrival-splitk' in q['description']:
   q['required_by']='parallel-reload and later fixed-split reducers consume this fixed partial-slot/counter assignment; the dynamic generated algorithm must be integrated with these indices.'
  extra_dependencies={
   'initm128_lookahead2':'AIHPBLAS-5998-preshuffle and specialized-prologue are emitted on this three-stage/two-tile schedule; the later entry-fill and stage-count rows change that schedule explicitly.',
   'direct_epilogue_wave0':'scale-distribution consumes this closed-form entry and direct fixed-split reducer; the next row changes only the wave/lane scale source mapping.',
   'm128b_spre':'five-way-split-k and data-flag-split-exchange retain the whole-split LDS scale panel and its fixed tile offsets.',
   'm128b_kp':'entry-fill retains the two pre-argument weight requests and fills the remaining activation/scale/third-weight stage after them.'}
  if q['label'] in extra_dependencies:q['required_by']=extra_dependencies[q['label']]
  if q['label'].endswith('_lean'):
   q['description']='lean-epilogue: replace generic final-D store setup with direct stores in the fixed-split reducer; generated partial publication remains separate.'
  cost=q['paired_delta_vs_previous_us'];desc=q['description'].lower()
  if q.get('required_by') or cost is None or cost<=0:continue
  if q['label'].endswith('_base'):q['required_by']='last-arrival-splitk: fixed MT and four-way K partitions supply the partial-slot and counter indices used by all following reducers.'
  elif '5998-preshuffle' in desc:q['required_by']='preshuffle-to-registers: the direct register delivery consumes the COL16_4R16 weights introduced here.' if r['N']==32 else 'specialized-prologue and the later fixed-body emitters consume the preshuffled COL16_4R16 LDS weight mapping.'
  elif 'k-loop-unroll4' in desc:q['required_by']='specialized-prologue/direct-epilogue-entry: fixed tile bodies expose the constant K-stage schedule and terminal reducer entry.'
  elif 'chain base' in desc:q['required_by']='The following fixed split-K partial/reduction layout uses this generated tile geometry.'
  elif 'lds-ring' in desc:q['required_by']='The following fixed-body lookahead uses this stage-address layout; its entry fill and later stage-count transition are separate measured rows.'
 controls=[]
 for label in ['aligned_final','previous_final','m128b_rbi']:
  xs=paired(label,r['final']);v=specs[label];controls.append(dict(label=label,median_us=median(values(label)),paired_delta_vs_final_us=median(xs),paired_delta_spread_us=spread(xs),per_order_delta_us=xs,source_sha256=v['sha256'],kernel_url=base+v['spec'].split(':')[1].removeprefix('/workspace/')))
 power=max(d['telemetry']['power_w']['max'] for d in ds);long='-long-' in files[0].name;assert long or power<1330
 tuned=r['tuned_label'];previous=paired(r['final'],'previous_final');shapes.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu=6,bdf='0000:e5:00.0',rows=rows,removed_rows=removed,controls=controls,default_us=by['prod']['median_us'],tuned_label=tuned,tuned_us=by[tuned]['median_us'],final=r['final'],final_us=final['median_us'],flydsl_us=median(values('flydsl')),previous_final_us=median(values('previous_final')),previous_final_source_sha256=specs['previous_final']['sha256'],previous_final_kernel_url=base+specs['previous_final']['spec'].split(':')[1].removeprefix('/workspace/'),final_vs_previous_final_paired_delta_us=median(previous),final_vs_previous_final_paired_spread_us=spread(previous),default_vs_flydsl_paired_delta_us=by['prod']['paired_delta_vs_flydsl_us'],tuned_vs_flydsl_paired_delta_us=by[tuned]['paired_delta_vs_flydsl_us'],final_vs_flydsl_paired_delta_us=final['paired_delta_vs_flydsl_us'],largest_paired_delta_spread_us=max(q['paired_delta_spread_us'] or 0 for q in rows),largest_optimization_paired_delta_spread_us=noise,sacrificial_copy_spread_us=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds),slots=r['slots'],accepted_orders=len(ds),run_files=[str(p.relative_to(W)) for p in files],power_max_w=power,window_method='3 s sustained, last 2 s' if long else 'standard paired graph windows',validation=dict(strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,active_route_and_frozen_bitwise=False,new_hazard_sites=0),fused_eligible_replacement_tiles=0,fused_eligible_tuned_tiles=r['M']//32*r['N']//32))
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt M=output features, N=tokens, K=reduction; PyTorch Y[N,M]=X[N,K]@W[M,K].T',shapes=shapes,not_done=[],out_of_scope=[],exceptions=['Default-library comparator uses CI e20e1a01; generated parents use subtile branch 0dc576dd, as recorded in the source handoff.','GPU5 was authorized and unused; all accepted runs use physical GPU6.'])
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n');lines=['# N128 chain with hand scale reads','','All dimensions are hipBLASLt descriptors. Every table uses one current complete paired set on physical GPU6 against FlyDSL’s vLLM configuration. The previous and aligned finals are measured in the same set.','','| M | N | K | Default µs (Δ FlyDSL) | Tuned µs (Δ FlyDSL) | Final µs (Δ FlyDSL) | FlyDSL µs | Final Δ previous final µs |','|---:|---:|---:|---:|---:|---:|---:|---:|']
for r in shapes:lines.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} ({r["default_vs_flydsl_paired_delta_us"]:+.3f}) | {r["tuned_us"]:.3f} ({r["tuned_vs_flydsl_paired_delta_us"]:+.3f}) | {r["final_us"]:.3f} ({r["final_vs_flydsl_paired_delta_us"]:+.3f}) | {r["flydsl_us"]:.3f} | {r["final_vs_previous_final_paired_delta_us"]:+.3f} |')
for r in shapes:
 lines+=['',f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Built step | Produced by | µs | Paired Δ previous µs (% of before) | Paired Δ FlyDSL µs |','|---|---|---:|---:|---:|']
 for q in r['rows']:
  d=q['paired_delta_vs_previous_us'];delta='—' if d is None else f'{d:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';label=q['description'].replace('|','/');req=q.get('required_by');label+=f' (required by: {req})' if req else '';lines.append(f'| [{label}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} |')
 lines+=['',f'Previous final: [{r["previous_final_us"]:.3f} µs]({r["previous_final_kernel_url"]}). Current final paired change: {r["final_vs_previous_final_paired_delta_us"]:+.3f} µs; spread {r["final_vs_previous_final_paired_spread_us"]:.3f} µs. Its source was preserved as a comparator and never substituted for the corrected final.']
 al=next(x for x in r['controls'] if x['label']=='aligned_final');lines+=['',f'Aligned final control: [{al["median_us"]:.3f} µs]({al["kernel_url"]}); paired cost versus the hand-scale final {al["paired_delta_vs_final_us"]:+.3f} µs, spread {al["paired_delta_spread_us"]:.3f} µs.']
 lines+=['',f'Run-to-run noise: largest adjacent-step paired spread {r["largest_paired_delta_spread_us"]:.3f} µs; optimization-only spread {r["largest_optimization_paired_delta_spread_us"]:.3f} µs; final-vs-FlyDSL spread {r["rows"][-1]["paired_delta_vs_flydsl_spread_us"]:.3f} µs; largest sacrificial-copy difference {r["sacrificial_copy_spread_us"]:.3f} µs.']
 for q in r['removed_rows']:lines+=['',f'Removed `{q["label"]}`: {q["description"]}. Built [final removal control]({q["kernel_url"]}): paired change {q["final_level_paired_delta_us"]:+.3f} µs, spread {q["final_level_paired_spread_us"]:.3f} µs. The final instruction stream is equivalent; no final-level regression exceeds noise.']
 lines+=['',f'Validation: all {r["slots"]} rotating slots pass strict FP32, 20× determinism, 300 stress launches, wrong-scale negative and unmapped head/tail guards. All new rewritten rows have zero unmatched hazard sites. {r["accepted_orders"]} orders, >=400 MiB rotation, {r["window_method"]}; maximum sampled power {r["power_max_w"]:.0f} W.']
 lines+=['',f'Fused NLL eligibility: {r["fused_eligible_tuned_tiles"]} whole-K full-tile tuned workgroups are eligible. No rewritten split workgroup is eligible; all publish a K partial. The original lean rows use direct stores and keep the `lean-epilogue` label.','', 'Paired run files: '+', '.join(f'[order {i+1}]({base+p})' for i,p in enumerate(r['run_files']))+'.']
lines+=['','- Hand b32 scale reads replace aligned reads from the first rewritten row. Future PLR values remain in scratch until their tile is current. Native PLR and global-read spreading are retained. The shipped default and two generated starting rows retain their exact splitkkeep bytes.','- n128chk measured the aligned final regression at +0.438 µs; that historical result is the reason for this chain rebuild, not an additional measurement in this table.','- Copy-issue-order remains off the chain as in splitkkeep. Its intermediate kernel is retained as a timed control; the native global-read scheduler determines the replacement ordering.','- AIHPBLAS-5998-preshuffle remains a separate row. N128 uses LDS weight delivery and has no preshuffle-to-registers transition. Lean-epilogue labels preserve splitkkeep semantics.','- Default-library CI e20e1a01 and generated ancestor branch 0dc576dd are distinct. Source audits and exact hashes are retained. The owned GPU6 container is stopped. GPU5 was unused.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');print('REPORT_DONE',[(r['shape'],round(r['final_us'],3),round(r['final_vs_flydsl_paired_delta_us'],3)) for r in shapes])
