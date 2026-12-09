# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Validate full paired evidence and publish current per-shape chain rows."""
from pathlib import Path
import json,sys,hashlib,statistics as st,difflib
W=Path(__file__).resolve().parents[1];commit=sys.argv[1]
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/finalchk1/'
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
manifest=read(W/'specs/manifest.json');dec=read(W/'specs/decisions.json');static={(x['shape'],x['label']):x for x in read(W/'results/static.json')};result=[];lineage=[];probe_lineage=[]
def span(v):return max(v)-min(v)
def sourcepath(v):return v.get('kernel_path') or v['spec'].split(':')[1].replace('/workspace/','')
for r in manifest:
 d0=dec[r['shape']];files=sorted((W/'results').glob(r['id']+'-long-r[1-6].json')) or sorted((W/'results').glob(r['id']+'-std-r[1-6].json'));assert len(files)>=3
 ds=[read(p) for p in files];specs={v['label']:v for v in r['variants']};labels=set(specs)|{'flydsl','sacL','sacR'};paths={v['label']:sourcepath(v) for v in r['variants'] if v['label']!='prod'};paths['prod']=next(q['kernel_path'] for q in r['path_rows'] if q['label']=='prod')
 for p,d in zip(files,ds):
  g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['foreign_vram_max']==g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1
  assert set(d['timing'])==labels and d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  assert not d.get('quick_screen_slot0_only') and d['slots']==r['slots']
  for label,c in d['check'].items():assert c['ok'] and c['deterministic'] and c.get('repeat',20)==20 and c['stress_launches']==300 and c['stress_mismatches']==0,(r['shape'],label)
  for c in d['slot_check'].values():assert c['rotation_MiB']>=400 and c['slots']==r['slots'] and all(c['distinct_'+x+'_ptrs']==r['slots'] for x in ['W','SW','X','SX'])
  for label,v in specs.items():
   assert v['spec'] in d['argv']
   if label!='prod':assert d['variants'][label]['source_sha256']==sha(W/paths[label])==v['sha256']
 for v in r['variants']:
  label=v['label'];assert len({d['variants'][label]['hsaco_sha256'] for d in ds})==1
  if label!='prod' and not v.get('exact_previous'):assert static[r['shape'],label]['remaining_unmatched']==0 and static[r['shape'],label]['source_sha256']==v['sha256']
 for mode in ['tail','head','negative']:
  d=read(W/'results/validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass'] and set(d['check'])==set(specs)|{'flydsl'}
  for l,c in d['check'].items():
   if mode=='negative':assert not c['ok']
   else:assert c['ok'] and c['deterministic'] and c['stress_mismatches']==0
   if l not in ['prod','flydsl']:assert d['variants'][l]['source_sha256']==specs[l]['sha256']
 def values(l):return [d['timing'][l]['median_us'] for d in ds]
 def paired(a,b):return [x-y for x,y in zip(values(a),values(b))]
 def evidence(a,b):
  x=paired(a,b);return dict(built_with_row_kernel_url=base+paths[a],built_without_row_kernel_url=base+paths[b],with_row_source_sha256=sha(W/paths[a]),without_row_source_sha256=sha(W/paths[b]),with_row_hsaco_sha256=ds[0]['variants'][a]['hsaco_sha256'],without_row_hsaco_sha256=ds[0]['variants'][b]['hsaco_sha256'],paired_delta_with_minus_without_us=st.median(x),paired_delta_spread_us=span(x),paired_delta_sd_us=st.stdev(x),same_executable_instructions=ds[0]['variants'][a]['hsaco_sha256']==ds[0]['variants'][b]['hsaco_sha256'],paired_per_order_us=x,run_urls=[base+str(p.relative_to(W)) for p in files],validation='Both kernels pass strict FP32 on every rotating slot, 20 determinism repeats, 300 stress launches, wrong-scale negative and input head/tail guards.',final_level=True)
 rows=[];prev=None
 for q in r['path_rows']:
  q=dict(q);label=q['label'];path=paths[label];p=W/path;h=sha(p);v=specs[label];q['required_by']=q.get('required_by',[])
  assert len({d['variants'][label]['hsaco_sha256'] for d in ds})==1
  if label!='prod':assert static[r['shape'],label]['remaining_unmatched']==0 and static[r['shape'],label]['source_sha256']==h
  diff=None
  if prev and p.suffix=='.s':
   pp=W/paths[prev]
   if pp.suffix=='.s':
    dp=W/'specs'/f'{r["shape"]}-{label}.path.diff';dp.write_text(''.join(difflib.unified_diff(pp.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=paths[prev],tofile=path)));diff=str(dp.relative_to(W))
  prov=dict(shape=r['shape'],label=label,output=path,output_sha256=h,parent=paths[prev] if prev else None,parent_sha256=sha(W/paths[prev]) if prev else None,diff=diff,generator_revision='e20e1a01de21200e6f926f13deddd8243dcd2d6c' if label=='prod' else '0dc576dd7fcbe34f99044e09748805557abd2e05');lineage.append(prov)
  delta=paired(label,prev) if prev else None;fly=paired(label,'flydsl')
  rows.append(dict(**q,median_us=st.median(values(label)),paired_delta_vs_previous_us=st.median(delta) if delta else None,paired_percent_of_before=st.median(100*x/y for x,y in zip(delta,values(prev))) if delta else None,paired_delta_spread_us=span(delta) if delta else None,paired_delta_sd_us=st.stdev(delta) if delta else None,paired_delta_vs_flydsl_us=st.median(fly),paired_delta_vs_flydsl_spread_us=span(fly),kernel_url=base+path,source_sha256=h,launch_spec=v['spec'],hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],per_order_us=values(label),provenance=prov));prev=label
 path_labels={q['label'] for q in rows}
 for v in r['variants']:
  label=v['label']
  if label in path_labels:continue
  path=paths[label];p=W/path;parent=None if v.get('exact_previous') else v.get('compared_to');diff=None
  if parent:
   pp=W/paths[parent];dp=W/'specs'/f'{r["shape"]}-{label}.probe.diff'
   dp.write_text(''.join(difflib.unified_diff(pp.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=paths[parent],tofile=path)));diff=str(dp.relative_to(W))
  probe_lineage.append(dict(shape=r['shape'],label=label,output=path,output_sha256=sha(p),parent=paths[parent] if parent else None,parent_sha256=sha(W/paths[parent]) if parent else None,diff=diff,exact_frozen_previous=v.get('exact_previous',False),baseline_commit=d0['baseline_commit'] if v.get('exact_previous') else None))
 by={q['label']:q for q in rows};final=r['final'];assert final==rows[-1]['label']
 removed=[]
 for item in d0.get('removed',[]):
  a=item['probe'];ev=evidence(a,final);assert ev['same_executable_instructions'] or ev['paired_delta_with_minus_without_us']>=-ev['paired_delta_spread_us'],(r['shape'],item,ev)
  removed.append(dict(label=item['label'],original_label=item.get('original_label',item['label']),reason=item['reason'],required_by=[],evidence=ev))
 findings=[]
 for item in d0.get('feature_findings',[]):findings.append(dict(**item,evidence=evidence(item['candidate'],item['parent'])))
 interactions=[dict(label=v['label'],description=v.get('description',''),evidence=evidence(v['label'],final)) for v in r['variants'] if v.get('interaction_probe')]
 power=max(d['telemetry']['power_w']['max'] for d in ds);long='-long-' in files[0].name;assert long or power<1330
 newold=evidence(final,'previous_final');prior=evidence(d0['incoming_final'],'previous_final')
 tuned=r['tuned_label'];opt=rows[3:];noise=max(q['paired_delta_spread_us'] or 0 for q in opt)
 for q in opt:
  delta=q['paired_delta_vs_previous_us']
  if delta and delta>0:assert q['required_by'],(r['shape'],q['label'],delta,noise,'loss needs required_by')
 result.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu=6,bdf='0000:e5:00.0',rows=rows,removed_rows=removed,feature_findings=findings,interaction_probes=interactions,default_us=by['prod']['median_us'],tuned_label=tuned,tuned_us=by[tuned]['median_us'],final=final,final_us=by[final]['median_us'],flydsl_us=st.median(values('flydsl')),default_vs_flydsl_paired_delta_us=by['prod']['paired_delta_vs_flydsl_us'],tuned_vs_flydsl_paired_delta_us=by[tuned]['paired_delta_vs_flydsl_us'],final_vs_flydsl_paired_delta_us=by[final]['paired_delta_vs_flydsl_us'],previous_final_us=st.median(values('previous_final')),incoming_final_us=st.median(values(d0['incoming_final'])),incoming_vs_previous_final=prior,final_vs_previous_final=newold,largest_paired_delta_spread_us=max(q['paired_delta_spread_us'] or 0 for q in rows),largest_optimization_paired_delta_spread_us=noise,noise_sd_us=max(q['paired_delta_sd_us'] or 0 for q in opt),slots=r['slots'],accepted_orders=len(ds),orders=[d['order'] for d in ds],run_files=[str(p.relative_to(W)) for p in files],run_urls=[base+str(p.relative_to(W)) for p in files],power_max_w=power,window_method=('3 s sustained,final2s' if long else 'standard paired graph windows')+f'; {len(ds)} orders; >=400 MiB rotation; sacrificial copies around default',preservation_notes=d0['notes'],validation=dict(strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,static='All retained nondefault kernels have zero unmatched hazards. Exact historical comparison kernels remain frozen.',phase='targeted tier2; three requested shapes only'),baseline_commit=d0['baseline_commit'],candidate_commit=commit,pattern_check_result='Static gfx950 hazard scan; database pattern check skipped',runtime_driver_version='ROCm10.3.0.dev0,CI46930039836',clocks=[dict(sclk_mhz=d['telemetry']['sclk_mhz'],mclk_mhz=d['telemetry']['mclk_mhz']) for d in ds]))
result.sort(key=lambda r:r['M']);assert read(W/'results/stop-audit.json')['all_stopped']
out=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',source_working_tree_differences=read(W/'specs/generator-working-tree-differences.json'),source_hash_manifest='specs/generator-source-hashes.json',dimension_convention='hipBLASLt M=output features,N=tokens,K=reduction;PyTorch Y[N,M]=X[N,K]@W[M,K].T',shapes=result,exceptions=['MT16x16 resolves PostLoopStoreInNll=false because the generated DP parent fails pairedStoreAvailable. No fused store exists there to preserve.','Shipped defaults use pinned develop CIe20e1a01; generated kernels use pinned branch0dc576dd. The build-consistency TODO remains.','Exact older MT16 comparison kernels retain211 historical scanner sites; every retained/new kernel is clean.'])
(W/'specs/probe-lineage.json').write_text(json.dumps(probe_lineage,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'results.json').write_text(json.dumps(out,indent=2)+'\n')
lines=['# Final-level chain checks','','Dimensions below are hipBLASLt descriptors. PyTorch computes Y[N,M]=X[N,K]@W[M,K].T. Every shape uses one complete current paired set with the exact prior final and FlyDSL’s vLLM configuration.','','| M | N | K | Default µs (Δ FlyDSL) | Tuned µs (Δ FlyDSL) | Final µs (Δ FlyDSL) | FlyDSL µs |','|---:|---:|---:|---:|---:|---:|---:|']
for r in result:lines.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} ({r["default_vs_flydsl_paired_delta_us"]:+.3f}) | {r["tuned_us"]:.3f} ({r["tuned_vs_flydsl_paired_delta_us"]:+.3f}) | {r["final_us"]:.3f} ({r["final_vs_flydsl_paired_delta_us"]:+.3f}) | {r["flydsl_us"]:.3f} |')
for r in result:
 lines+=['',f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Built kernel / step | Produced by | µs | Paired Δ previous µs (% of before) | Paired Δ FlyDSL µs | Required by |','|---|---|---:|---:|---:|---|']
 display_names={q['label']:q['description'].split(':')[0].replace('+ ', '').replace('`', '') for q in r['rows']}
 for q in r['rows']:
  d=q['paired_delta_vs_previous_us'];delta='—' if d is None else f'{d:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';lines.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} | {", ".join(display_names.get(n,n) for n in q["required_by"]) or "—"} |')
 lines+=['']+['- '+x for x in r['preservation_notes']]
 p=r['incoming_vs_previous_final'];f=r['final_vs_previous_final'];lines+=['',f'Exact prior final: [{r["previous_final_us"]:.3f} µs]({f["built_without_row_kernel_url"]}). Incoming preserved final: {r["incoming_final_us"]:.3f} µs, paired Δ prior {p["paired_delta_with_minus_without_us"]:+.3f} µs (spread {p["paired_delta_spread_us"]:.3f}). Selected final: paired Δ prior {f["paired_delta_with_minus_without_us"]:+.3f} µs (spread {f["paired_delta_spread_us"]:.3f}).']
 if r['removed_rows']:
  lines+=['','| Removed row, tested on selected final | With−final µs | Paired spread µs | Evidence |','|---|---:|---:|---|']
  for q in r['removed_rows']:
   e=q['evidence'];lines.append(f'| {q["label"]}: {q["reason"]} | {e["paired_delta_with_minus_without_us"]:+.3f} | {e["paired_delta_spread_us"]:.3f} | [kernel]({e["built_with_row_kernel_url"]}) |')
 if r['feature_findings']:
  lines+=['','| Generator scheduling comparison | Replacement−parent µs | Paired spread µs | Evidence |','|---|---:|---:|---|']
  for q in r['feature_findings']:
   e=q['evidence'];lines.append(f'| {q["description"]} | {e["paired_delta_with_minus_without_us"]:+.3f} | {e["paired_delta_spread_us"]:.3f} | [replacement]({e["built_with_row_kernel_url"]}), [parent]({e["built_without_row_kernel_url"]}) |')
 lines+=['',f'Run-to-run noise: largest paired adjacent-step spread {r["largest_paired_delta_spread_us"]:.3f} µs; optimization-only spread {r["largest_optimization_paired_delta_spread_us"]:.3f} µs; final-vs-FlyDSL spread {r["rows"][-1]["paired_delta_vs_flydsl_spread_us"]:.3f} µs. Physical GPU6; {r["window_method"]}; sampled maximum {r["power_max_w"]:.0f} W. All {r["slots"]} rotating slots pass strict FP32, 20 determinism repeats, 300 stress launches, wrong-scale negative and input head/tail guards. '+', '.join(f'[order{i+1}]({u})' for i,u in enumerate(r['run_urls']))+'.']
lines+=['','## Reproduction and provenance','','Exact launches and source hashes: [manifest.json](specs/manifest.json). Adjacent parents and diffs: [lineage.json](specs/lineage.json). Probe parents and diffs: [probe-lineage.json](specs/probe-lineage.json). Final-level decisions and required dependencies: [decisions.json](specs/decisions.json). [REPRODUCE.md](REPRODUCE.md) describes the owned environment and paired driver. Both task containers are stopped; [stop audit](results/stop-audit.json).','','Pinned environment: immutable full-CI image04d8773313bf,CI46930039836,ROCm10.3.0.dev0,AITER78f416704fa989cc9db3765bcdccc10f89e8afb8,FlyDSL0.4.0,/opt/rocm consumer prefix. Generator source and working-tree manifests are retained in specs/. Exact old finals are diagnostics only; retained/new kernels have zero unmatched static hazards. This is a targeted check of the three requested shapes.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');print('VERIFIED',[(r['shape'],r['final_us'],r['final_vs_flydsl_paired_delta_us']) for r in result])
