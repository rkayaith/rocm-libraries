# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Report only exact-source, fully validated accepted paired complete-chain sets."""
from pathlib import Path
import json,sys,hashlib,statistics as st
W=Path(__file__).resolve().parents[1];commit=sys.argv[1];base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/unbundle2/';read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();median=st.median
manifest=read(W/'specs/manifest.json');lineage={(x['shape'],x['label']):x for x in read(W/'specs/lineage.json')};static={(x['shape'],x['label']):x for x in read(W/'results/static.json')};finals={x['shape']:x for x in read(W/'specs/final-hashes.json')};stop=read(W/'results/stop-audit.json');assert stop['all_stopped'];shapes=[]
for r in manifest:
 files=sorted((W/'results').glob(r['id']+'-long-r[1-6].json')) or sorted((W/'results').glob(r['id']+'-std-r[1-6].json'));assert len(files)>=3,files
 ds=[read(p) for p in files];specs={v['label']:v for v in r['variants']};labels=set(specs)|{'flydsl','sacL','sacR'}
 for p,d in zip(files,ds):
  g=read(p.with_name(p.stem+'-gate.json'));assert g['pass_'] and g['foreign_vram_max']==g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']==1
  assert set(d['timing'])==labels and d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  assert not d.get('quick_screen_slot0_only') and d['slots']==r['slots']
  for label,c in d['check'].items():assert c['ok'] and c['deterministic'] and c.get('repeat',20)==20 and c['stress_launches']==300 and c['stress_mismatches']==0,(r['shape'],label,c)
  for c in d['slot_check'].values():assert c['rotation_MiB']>=400 and c['slots']==r['slots'] and all(c['distinct_'+x+'_ptrs']==r['slots'] for x in ['W','SW','X','SX'])
  for v in r['variants']:
   assert v['spec'] in d['argv']
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==sha(W/next(q['kernel_path'] for q in r['path_rows'] if q['label']==v['label']))==v['sha256']
 for mode in ['tail','head','negative']:
  d=read(W/'results/validation'/f'{r["id"]}-{mode}.json');assert d['validation_pass']
  assert set(d['check'])==set(specs)|{'flydsl'}
  for label,c in d['check'].items():
   if mode=='negative':assert not c['ok']
   else:assert c['ok'] and c['deterministic'] and c['stress_mismatches']==0
   if label!='prod' and label!='flydsl':assert d['variants'][label]['source_sha256']==specs[label]['sha256']
 def values(label):return [d['timing'][label]['median_us'] for d in ds]
 def paired(a,b):return [x-y for x,y in zip(values(a),values(b))]
 def spread(xs):return max(xs)-min(xs)
 rows=[];prev=None
 for q in r['path_rows']:
  label=q['label'];p=W/q['kernel_path'];h=sha(p);v=specs[label];assert len({d['variants'][label]['hsaco_sha256'] for d in ds})==1
  if label!='prod':
   a=static[r['shape'],label];assert a.get('unchanged_validated_source') or a['remaining_unmatched']==0
  delta=paired(label,prev) if prev else None;fly=paired(label,'flydsl')
  rows.append(dict(**q,median_us=median(values(label)),paired_delta_vs_previous_us=median(delta) if delta else None,paired_percent_of_before=median(100*x/y for x,y in zip(delta,values(prev))) if delta else None,paired_delta_spread_us=spread(delta) if delta else None,paired_delta_vs_flydsl_us=median(fly),paired_delta_vs_flydsl_spread_us=spread(fly),kernel_url=base+q['kernel_path'],source_sha256=h,launch_spec=v['spec'],hsaco_sha256=ds[0]['variants'][label]['hsaco_sha256'],per_order_us=values(label),provenance=lineage[r['shape'],label]))
  prev=label
 by={q['label']:q for q in rows};final=by[r['final']];assert final['source_sha256']==finals[r['shape']]['sha256'],'final source changed'
 power=max(d['telemetry']['power_w']['max'] for d in ds);long='-long-' in files[0].name;assert long or power<1330
 positives=[]
 # Baseline/tile changes are measured transitions and included, but optimization noise is measured from assembly steps.
 noise=max(q['paired_delta_spread_us'] or 0 for q in rows[3:])
 for i,q in enumerate(rows):
  cost=q['paired_delta_vs_previous_us']
  if cost is None or cost<=0:continue
  recovery=next((rows[j]['label'] for j in range(i+1,len(rows)) if median(paired(rows[j]['label'],rows[i-1]['label']))<=0),None)
  positives.append(dict(label=q['label'],paired_delta_us=cost,own_paired_spread_us=q['paired_delta_spread_us'],noise_bound_us=noise,beyond_noise=cost>noise,exceeds_own_spread=cost>(q['paired_delta_spread_us'] or 0),positive_in_every_order=all(x>0 for x in paired(q['label'],rows[i-1]['label'])),recovered_by=recovery))
 new_labels={'lds_k_loop_unroll4','dtv_only','dtv_ring4','n25600_dtv3','k_loop_unroll4','direct_epilogue_wave0','m128b_sp','entry_fill_only','entry_ring4','m128b_la'}
 new_spread=max(q['paired_delta_spread_us'] or 0 for q in rows if q['label'] in new_labels)
 shapes.append(dict(largest_new_split_delta_spread_us=new_spread,shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu={25600:5,1152:6}[r['M']],bdf={25600:'0000:95:00.0',1152:'0000:e5:00.0'}[r['M']],rows=rows,default_us=by['prod']['median_us'],tuned_label=r['tuned_label'],tuned_us=by[r['tuned_label']]['median_us'],final=r['final'],final_us=final['median_us'],flydsl_us=median(values('flydsl')),default_vs_flydsl_paired_delta_us=by['prod']['paired_delta_vs_flydsl_us'],tuned_vs_flydsl_paired_delta_us=by[r['tuned_label']]['paired_delta_vs_flydsl_us'],final_vs_flydsl_paired_delta_us=final['paired_delta_vs_flydsl_us'],largest_paired_delta_spread_us=max(q['paired_delta_spread_us'] or 0 for q in rows),largest_optimization_paired_delta_spread_us=noise,positive_step_audit=positives,sacrificial_copy_spread_us=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds),slots=r['slots'],accepted_orders=len(ds),orders=[d['order'] for d in ds],run_files=[str(p.relative_to(W)) for p in files],run_urls=[base+str(p.relative_to(W)) for p in files],power_max_w=power,window_method=('3 s sustained, final 2 s' if long else 'standard paired graph windows')+f'; {len(ds)} orders; >=400 MiB rotation; sacrificial copies around default',validation=dict(strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,static='new sources clean; original bytes retain recorded clean/identical-shipped-pattern audits',final_source_sha256_unchanged=True)))
result=dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt M=output features, N=tokens, K=reduction; PyTorch Y[N,M]=X[N,K]@W[M,K].T',shapes=shapes,exceptions=[])
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lines=['# Unbundled optimization chains on MI355X','','Dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T. Each table is one fully validated current paired complete-chain set against FlyDSL’s vLLM configuration. Absolute medians can differ from the sum of rounded paired deltas. Original final source hashes are unchanged.','','| M | N | K | Default µs (paired Δ FlyDSL) | Tuned µs (paired Δ FlyDSL) | Final µs (paired Δ FlyDSL) | FlyDSL µs |','|---:|---:|---:|---:|---:|---:|---:|']
for r in shapes:lines.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["default_us"]:.3f} ({r["default_vs_flydsl_paired_delta_us"]:+.3f}) | {r["tuned_us"]:.3f} ({r["tuned_vs_flydsl_paired_delta_us"]:+.3f}) | {r["final_us"]:.3f} ({r["final_vs_flydsl_paired_delta_us"]:+.3f}) | {r["flydsl_us"]:.3f} |')
for r in shapes:
 lines+=['',f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Built kernel / step | Produced by | µs | Paired Δ previous µs (% of before) | Paired Δ FlyDSL µs |','|---|---|---:|---:|---:|']
 for q in r['rows']:
  d=q['paired_delta_vs_previous_us'];delta='—' if d is None else f'{d:+.3f} ({q["paired_percent_of_before"]:+.1f}%)';lines.append(f'| [{q["description"].replace("|","/")}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {delta} | {q["paired_delta_vs_flydsl_us"]:+.3f} |')
 if r['M']==25600:
  lines+=['','The original register-weight row also introduced full K-loop unrolling; its preshuffled-LDS unroll is now measured before register delivery. The fourth stage and three-tile weight depth are independently buildable and validated, but their combined early-chain change shows no gain beyond noise; the fourth-stage cost is first recovered by lean-epilogue. Later whole-K scale preload has a positive standalone cost recovered by the deeper activation lookahead. Both original final source hashes remain unchanged.']
 else:
  lines+=['','The original direct-entry row is now preceded by a full original-loop unroll and followed by a separate scale-distribution step. Entry-fill retains three stages and two-tile lookahead; a fourth stage follows independently, then three-tile lookahead. The large positive chain-base transition changes MT32×32 one-wave StreamK to MT64×64 four-wave four-way split K; later ring/reduction/prologue steps recover its cost. The original early ring4 row varies more than the new split rows (see the two noise bounds below).']
 lines+=['',f'Physical GPU {r["physical_gpu"]}, BDF {r["bdf"]}; {r["window_method"]}; sampled power maximum {r["power_max_w"]:.0f} W. Run-to-run noise: largest paired adjacent-step spread {r["largest_paired_delta_spread_us"]:.3f} µs (optimization-only spread {r["largest_optimization_paired_delta_spread_us"]:.3f} µs; new split-row spread {r["largest_new_split_delta_spread_us"]:.3f} µs); final-vs-FlyDSL spread {r["rows"][-1]["paired_delta_vs_flydsl_spread_us"]:.3f} µs; largest sacrificial-copy difference {r["sacrificial_copy_spread_us"]:.3f} µs.']
 for q in r['positive_step_audit']:
  lines+=['',f'Positive step `{q["label"]}`: {q["paired_delta_us"]:+.3f} µs, '+('beyond' if q['beyond_noise'] else 'within')+f' the {q["noise_bound_us"]:.3f} µs complete-chain optimization spread (this step’s own spread is {q["own_paired_spread_us"]:.3f} µs); '+('the cost is positive in every order and exceeds this step’s own spread; ' if q['exceeds_own_spread'] and q['positive_in_every_order'] else '')+(f'recovered by `{q["recovered_by"]}`.' if q['recovered_by'] else 'no downstream recovery to the preceding row in this run set.')]
 lines+=['',f'All {r["slots"]} rotating slots pass strict FP32, 20× determinism, 300 stress launches, wrong-scale negative and unmapped head/tail guards. New rows have zero unmatched static hazards; inherited source bytes retain their original validated audits. Final SHA256: `{r["rows"][-1]["source_sha256"]}`. Paired runs: '+', '.join(f'[order {i+1}]({u})' for i,u in enumerate(r['run_urls']))+'.']
lines+=['','Exact original revisions, new-source parents and adjacent diffs are in [lineage.json](specs/lineage.json); [origins.json](specs/origins.json) identifies original source bytes. Generator ancestor: users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fcbe34f99044e09748805557abd2e05, PostLoopStoreInNll=1. Environment: pinned full ROCm CI run 46930039836, image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 (14,841 source hashes verified), FlyDSL 0.4.0, single read-only /opt/rocm prefix. [Container stop audit](results/stop-audit.json) records all task containers stopped.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');print('REPORT_DONE',[(r['shape'],r['final_us'],r['final_vs_flydsl_paired_delta_us']) for r in shapes])
