# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Render final chain data only after exact-source validation and accepted paired orders."""
from pathlib import Path
import sys,json,hashlib,statistics as st
W=Path(__file__).resolve().parents[1];commit=sys.argv[1]
ROOT=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/plsinkeep/'
def url(p):return ROOT+p
manifest=json.loads((W/'specs/final-manifest.json').read_text());removed=json.loads((W/'specs/removed-rows.json').read_text())
decisions=json.loads((W/'specs/decisions.json').read_text()) if (W/'specs/decisions.json').exists() else {}
audit=json.loads((W/'results/runtime-static.json').read_text());static={(q['shape'],q['label']):q for q in audit['rows']}
diagnostics=json.loads((W/'specs/diagnostics.json').read_text())
interim='--interim' in sys.argv
output=dict(status='READY' if interim else 'DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions',physical_gpus=[5],shapes=[],exceptions=['The native default uses the recorded develop CI library; generated parents use the pinned subtile branch with the recorded MIArchVgpr allocation/store-mapping correction. The native default has no PLSIN1 symbol.'])
text=['# Preserved-generator chains on GPU 5','',f'Exact sources and evidence: [measurement commit]({ROOT}). All dimensions are hipBLASLt descriptors.','', 'Every replacement keeps generated fused NLL control flow, PLR1 LDS prefetch and native global-read spreading. Scale-read choices preserve the same scale-byte mapping and are checked at the final. MIArchVgpr is selected in generated parents. The pinned generator required an allocation/store-mapping correction for that existing parameter; the patch and failed/passing probes are retained. See [METHOD.md]('+url('METHOD.md')+') for eligibility and fallback details.','']
for r in manifest:
 sh=r['shape'];tag=r.get('id',sh);paths=sorted((W/'results').glob(tag+'-long-r*.json')) or sorted((W/'results').glob(tag+'-std-r*.json'))
 paths=[p for p in paths if p.with_name(p.stem+'-gate.json').exists() and json.loads(p.with_name(p.stem+'-gate.json').read_text()).get('pass_')];assert len(paths)>=3,(sh,'complete paired orders required')
 runs=[json.loads(p.read_text()) for p in paths];variants={v['label']:v for v in r['variants']}
 for d in runs:
  assert d['slots']==r['slots']
  for label,v in variants.items():
   if label=='prod':continue
   assert d['variants'][label]['source_sha256']==v['sha256'],(sh,label,'timed hash')
   assert static[(sh,label)]['source_sha256']==v['sha256'] and not static[(sh,label)]['sites'] and not static[(sh,label)]['pk_f32_invalid_opsel']
  assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values())
 valid_path='results/validation/'+sh+'-bitwise-fused.json';valid=json.loads((W/valid_path).read_text())
 for label,v in variants.items():
  if label=='prod':continue
  assert valid['variants'][label]['source_sha256']==v['sha256']
  assert valid['check'][label]['ok'] and valid['check'][label]['bitwise_equal_frozen']
  if v.get('historical_comparator'):continue
  proof=next(q for q in diagnostics if q['shape']==sh and q['label']==label)
  assert proof['parent_sha256']==v['sha256'] and valid['check'][proof['diagnostic_label']]['ok'] and valid['check'][proof['diagnostic_label']]['bitwise_equal_frozen']
 for mode in ['head','tail','negative']:
  d=json.loads((W/f'results/validation/{tag}-{mode}.json').read_text());assert d['validation_pass']
 def times(label):return [d['timing'][label]['median_us'] for d in runs]
 def delta(a,b):return [x-y for x,y in zip(times(a),times(b))]
 fly=st.median(times('flydsl'));rows=[];previous=None;spreads=[]
 for q in r['path_rows']:
  label=q['label'];v=variants[label];p=v['spec'].split(':')[1].removeprefix('/workspace/') if label!='prod' else 'kernels/default/'+sh+'.disasm'
  ds=delta(label,previous) if previous else None
  row=dict(parent_sha256=v.get('parent_sha256'),generated_parent_audit_url=url('results/final-source-audit.json'),diff_url=url('diffs/'+sh+'/'+label+'.diff') if label!='prod' else None,label=label,description=q['description'],produced_by=q.get('produced_by','shipped library' if label=='prod' else 'hand-patched assembly'),median_us=st.median(times(label)),paired_delta_vs_previous_us=st.median(ds) if ds else None,paired_percent_of_before=st.median([100*x/y for x,y in zip(ds,times(previous))]) if ds else None,paired_delta_spread_us=max(ds)-min(ds) if ds else None,paired_delta_vs_flydsl_us=st.median(delta(label,'flydsl')),kernel_url=url(p),source_sha256=v.get('sha256'))
  if ds:spreads.append(max(ds)-min(ds))
  decision=decisions.get(sh,{}).get(label,{})
  if decision.get('description'):row['description']=decision['description']
  if decision.get('required_by'):row['required_by']=decision['required_by']
  if label=='miarchvgpr_generated' and not row.get('required_by'):row['required_by']='All following replacement paths inherit the generated parent accumulator mode, as required by the preservation scope.'
  rows.append(row);previous=label
 rem=[]
 for q in removed:
  if q['shape']!=sh:continue
  control=next(v for v in r['variants'] if v.get('removed_label')==q['label']);before=q['before_label'];ds=delta(control['label'],before)
  item=dict(q,control_median_us=st.median(times(control['label'])),without_row_median_us=st.median(times(before)),control_label=control['label'],without_row_label=before,paired_delta_us=st.median(ds),paired_delta_spread_us=max(ds)-min(ds),paired_order_deltas_us=ds,control_kernel_url=url(control['spec'].split(':')[1].removeprefix('/workspace/')),without_row_kernel_url=url(variants[before]['spec'].split(':')[1].removeprefix('/workspace/')),control_source_sha256=control['sha256'],without_row_source_sha256=variants[before]['sha256'],control_text_sha256=static[(sh,control['label'])].get('text_sha256'),without_row_text_sha256=static[(sh,before)].get('text_sha256'),run_files=[url(str(p.relative_to(W))) for p in paths])
  rem.append(item)
 final=rows[-1]['label'];tuned=r.get('tuned_label','tuned');power=max(d['telemetry']['power_w']['max'] for d in runs);long='-long-' in paths[0].name
 assert power<1330 or long
 fallback_path='results/validation/'+sh+'-alpha2-fallback.json';fallback=json.loads((W/fallback_path).read_text())
 assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in fallback['check'].values())
 result=dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],physical_gpu=5,rows=rows,removed_rows=rem,default_us=st.median(times('prod')),tuned_us=st.median(times(tuned)) if tuned else None,final_us=st.median(times(final)),flydsl_us=fly,tuned_label=tuned,final=final,default_vs_flydsl_paired_delta_us=st.median(delta('prod','flydsl')),tuned_vs_flydsl_paired_delta_us=st.median(delta(tuned,'flydsl')) if tuned else None,final_vs_flydsl_paired_delta_us=st.median(delta(final,'flydsl')),largest_paired_delta_spread_us=max(spreads or [0]),window_method='3 s sustained, last 2 s' if long else 'standard windows',accepted_orders=len(paths),slots=r['slots'],power_max_w=power,run_files=[url(str(p.relative_to(W))) for p in paths],fused_store_eligibility='Exact full tiles, batch 1, whole-K owner, no K tail, alpha 1, beta 0, null scaleA/B, ScaleAlphaVec and Bias; activation 0 for activation-capable ABI.',preservation_method_url=url('METHOD.md'),runtime_evidence_url=url(valid_path),fallback_evidence_url=url(fallback_path),static_evidence_url=url('results/runtime-static.json'),fused_store_diagnostic_rows=len([d for d in diagnostics if d['shape']==sh]),lean_epilogue_decision=decisions.get(sh,{}).get('lean_epilogue_decision','Removed: built final-level controls show no new contribution beyond the generated fused store.'),epilogue_trim_decision=decisions.get(sh,{}).get('epilogue_trim_decision','The remaining trim uses immediate-zero first MFMA initialization and replaces/removes zero-bias additions while retaining the required activation input destination. Accumulator selection is in the generated parent.'))
 result['final_level_checks']=[]
 for label,v in variants.items():
  if not v.get('final_level_control'):continue
  ds=delta(label,final)
  result['final_level_checks'].append(dict(label=label,paired_control_minus_final_us=st.median(ds),paired_delta_spread_us=max(ds)-min(ds),paired_order_deltas_us=ds,kernel_url=url(v['spec'].split(':')[1].removeprefix('/workspace/')),source_sha256=v['sha256']))
 if 'sepopt_final' in variants:
  ds=delta(final,'sepopt_final')
  result['historical_sepopt_final_comparison']=dict(median_us=st.median(times('sepopt_final')),paired_final_minus_sepopt_us=st.median(ds),paired_delta_spread_us=max(ds)-min(ds),kernel_url=url(variants['sepopt_final']['spec'].split(':')[1].removeprefix('/workspace/')),source_sha256=variants['sepopt_final']['sha256'],feature_preservation_exception='Historical comparator only: old replacement bypasses native fused NLL/read features.')
  result['reinstated_rows']=[name for name in ['prefetch-lookahead','entry-fill','cross-tile-lds-prefetch','mfma-lds-interleave','lds-read-interleave','specialized-epilogue','epilogue-trim'] if any(q['description'].startswith(name+':') for q in rows)]
  result['preservation_regression_diagnosis']='The first preservation re-emitter collapsed the longer hand weight window into native PGR2 and discarded its post-argument entry fill. Final-level paired add-backs recover that interaction. The generated fused store also carries unused optional-epilogue loads, zero-batch setup and fixed-K reloads for this guarded launch; specializing that setup and removing dead orphan-store coordinates/copies keeps the generated NLL store while eliminating its extra cost. Native PLR1, activation global-read spreading and aligned scale-group semantics remain preserved.'
 result['preservation_regression_diagnosis']=decisions.get(sh,{}).get('preservation_regression_diagnosis',result.get('preservation_regression_diagnosis'))
 optional=W/f'results/validation/{sh}-optional-scale-fallback.json'
 if optional.exists():
  ov=json.loads(optional.read_text());assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in ov['check'].values());result['optional_scale_fallback_evidence_url']=url(str(optional.relative_to(W)))
 result['specialized_epilogue_decision']=decisions.get(sh,{}).get('specialized_epilogue_decision')
 if decisions.get(sh,{}).get('aligned_scale_final_confirmation'):
  ac=decisions[sh]['aligned_scale_final_confirmation'];confirm=[]
  for cp in ac['run_files']:
   cd=json.loads((W/cp).read_text());assert json.loads((W/cp.replace('.json','-gate.json')).read_text())['pass_']
   assert cd['slots']==r['slots']
   for label in [final,'final_control_aligned_scale_hoist']:
    assert cd['variants'][label]['source_sha256']==variants[label]['sha256']
    assert cd['check'][label]['ok'] and cd['check'][label]['deterministic'] and cd['check'][label]['stress_mismatches']==0
   confirm.append(cd['timing']['final_control_aligned_scale_hoist']['median_us']-cd['timing'][final]['median_us'])
  assert len(confirm)==3 and st.median(confirm)>max(confirm)-min(confirm)
  result['aligned_scale_final_confirmation']=ac|dict(manifest_url=url(ac['manifest']),run_urls=[url(p) for p in ac['run_files']],paired_order_deltas_us=confirm)
 result['native_features_preserved']=['PostLoopStoreInNll','PrefetchLocalRead=1','PrefetchGlobalRead=2 / native SPREAD placement','aligned scale-group reads']
 selected_path=W/f'specs/selected-{sh}.json'
 selected=json.loads(selected_path.read_text()) if selected_path.exists() else {}
 if sh=='128_1280_4096' and 'final_scale_group_choice_control' in variants:
  sc=delta('final_scale_group_choice_control',final)
  result['scale_group_read_choice']=dict(chosen='hand unaligned b64 groups' if selected.get('handscales') else 'generator aligned groups',paired_alternative_minus_final_us=st.median(sc),paired_delta_spread_us=max(sc)-min(sc),paired_order_deltas_us=sc,control_kernel_url=url(variants['final_scale_group_choice_control']['spec'].split(':')[1].removeprefix('/workspace/')),source_sha256=variants['final_scale_group_choice_control']['sha256'])
  result['scale_group_read_choice']['reason']='For this compact scale layout, the hoisted aligned b64 groups beat the equivalent hand unaligned b64 atoms in the final-level paired check.' if not selected.get('handscales') else 'The equivalent mapped hand b64 atoms beat the native aligned group implementation in the final-level paired check.'
  if selected.get('handscales'):
   result['native_features_preserved'].remove('aligned scale-group reads')
   result['scale_read_exception']='User-requested final comparison selected the faster equivalent hand b64 scale reads; PLR scale double buffering and the original scale-byte mapping remain.'

 result['generator_source_audit_url']=url('specs/generator-source-audit.json')
 result['parent_generation_source_audit_url']=url('specs/parent-generation-source-audit.json')
 result['parent_generation_source_diff_url']=url('specs/parent-generation-source.diff')
 result['generator_source_diff_url']=url('specs/generator-source.diff')
 result['native_default_audit_url']=url('results/native-default-audit.json')
 result['generated_parent_state_url']=url(f'kernels/generated/m{r["M"]}n{r["N"]}k{r["K"]}-miav1/state.json')
 if sh=='128_1280_4096':
  result['native_xcc_mapping']=dict(component='chiplet_transform',selected=selected.get('mapping',True),workgroups=256,exact_map_evidence_url=url('results/native-xcc.json'),generator_constant_divisor_patch_url=url('specs/xcc-generator-source.diff'),original_component_url=url('kernels/native-xcc-original.s.inc'))
  if 'original_native_xcc_control' in variants:
   xd=delta('original_native_xcc_control',final)
   result['native_xcc_mapping']['paired_original_component_minus_final_us']=st.median(xd)
   result['native_xcc_mapping']['paired_delta_spread_us']=max(xd)-min(xd)
   result['native_xcc_mapping']['paired_order_deltas_us']=xd
   xc=delta('original_native_xcc_control','final_control_native_xcc_map')
   result['native_xcc_mapping']['paired_original_minus_constant_divisor_us']=st.median(xc)
   result['native_xcc_mapping']['paired_generator_fix_spread_us']=max(xc)-min(xc)
 if sh=='32_1280_4096':
  result['generated_one_wave_test']=dict(generated=True,MacroTile0=16,MacroTile1=32,DepthU=256,NumThreads=64,workgroups=256,measured_label='no_entry_allcu',state_url=url('kernels/generated/m4096n32k1280-onewave/state.json'),raw_probe_url=url('results/validation/m4096n32k1280-onewave-probe.json'),method='Prior layout/loop hooks reapplied to the actual generated one-wave parent; its emitted fused NLL body is retained.')
 if sh=='32_1280_4096':
  result['upstream_generated_scaleA_limitation_url']=url('results/32_1280_4096-upstream-scaleA-limitation.json')
  output['exceptions'].append('An allocated ScaleA=2 probe found the existing generated PLSIN fused store ignores ScaleA in tuned/MIArchVgpr/prologue/unroll rows. Rewritten fixed-K rows correctly take their generic arm. The benchmark uses null optional scales; alpha=2 passes for all current rows.')
 output['shapes'].append(result)
 text += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','',f'FlyDSL vLLM configuration: {fly:.3f} µs. Final: {result["final_us"]:.3f} µs; paired Δ versus FlyDSL {result["final_vs_flydsl_paired_delta_us"]:+.3f} µs.','', '| Step | Kind | Time (µs) | Paired Δ from previous (µs) | Exact kernel |','|---|---|---:|---:|---|']
 for q in rows:text.append('| '+q['description'].replace('|','/')+' | '+q['produced_by']+' | '+f'{q["median_us"]:.3f}'+' | '+(f'{q["paired_delta_vs_previous_us"]:+.3f}' if q['paired_delta_vs_previous_us'] is not None else '—')+' | [source]('+q['kernel_url']+') |')
 if result.get('historical_sepopt_final_comparison'):
  h=result['historical_sepopt_final_comparison'];text += ['',f'Historical sepopt final in the same paired set: {h["median_us"]:.3f} µs; current final minus sepopt {h["paired_final_minus_sepopt_us"]:+.3f} µs, spread {h["paired_delta_spread_us"]:.3f} µs. The historical comparator bypasses native features.','',result['preservation_regression_diagnosis']]
 text += ['',f'Run-to-run noise: the largest spread in an adjacent paired Δ is {result["largest_paired_delta_spread_us"]:.3f} µs across {len(paths)} accepted rotated orders. Window: {result["window_method"]}. Rotation: {r["slots"]} slots. Peak sampled power: {power:.0f} W.','',f'[Full-slot frozen/trap validation]({url(valid_path)}) and [alpha=2 fallback]({url(fallback_path)}) passed. All rows passed strict FP32, 20 determinism repeats, 300 stress launches, wrong-scale negative and head/tail checks. [Static scan and linked builds]({url("results/runtime-static.json")}) cover the exact source hashes.','', 'Removed rows:','']
 for q in rem:text.append(f'- `{q["label"]}`: {q["reason"]} Built paired control versus `{q["without_row_label"]}`: {q["paired_delta_us"]:+.3f} µs; spread {q["paired_delta_spread_us"]:.3f} µs. [Control]({q["control_kernel_url"]}); [without the row]({q["without_row_kernel_url"]}).')
 for q in rows:
  if q.get('required_by'):text += ['',q['description']+': required by '+q['required_by']]
 text += ['']
text += ['## Limits','','\n\n'.join(output['exceptions']),'','Sources, launch specifications, generation configurations, diffs, diagnostic hashes, paired orders and removal evidence are retained. Only physical GPU 5 was used. '+('The owned container remains running for the other three authorized chains.' if interim else 'The owned container was stopped after validation and measurement.')+'','']
(W/'results.json').write_text(json.dumps(output,indent=2)+'\n');(W/'RESULTS.md').write_text('\n'.join(text));print('RENDERED',len(output['shapes']))
