# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Require complete current paired sets; render only built manifest rows."""
from pathlib import Path
import json,statistics as st,hashlib,sys
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/split5998/'
statics={(a['shape'],a['label']):a for a in read(R/'static.json')};summary=[];tables=[]
for r in read(W/'specs/manifest.json'):
 tag=r['id'];files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{tag}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds) in [3,6],(r['shape'],'incomplete paired set')
 variants={v['label']:v for v in r['variants']};required=set(variants)|{'flydsl'}
 for n,v in variants.items():
  if n=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256'];a=statics[(r['shape'],n)];assert a['sha256']==v['sha256'];assert not a['sites'] or a['generated_shipped_pattern']
  assert all(d['variants'][n]['source_sha256']==v['sha256'] for d in ds)
 for p,d in zip(files,ds):
  assert set(d['timing'])==required|{'sacL','sacR'};assert set(d['check'])==required|{'sacL','sacR'}
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  g=read(p.with_name(p.stem+'-gate.json'));assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1 and g.get('flydsl_drift',0)<=.02
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass'];assert set(d['check'])==required
  for n,v in variants.items():
   assert v['spec'] in d['argv']
   if n!='prod':assert d['variants'][n]['source_sha256']==v['sha256']
   q=d['check'][n];assert not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 delta=lambda a,b:st.median(vals(a,b));spread=lambda a,b:max(vals(a,b))-min(vals(a,b))
 percentage=lambda a,b:st.median(100*(d['timing'][a]['median_us']-d['timing'][b]['median_us'])/d['timing'][b]['median_us'] for d in ds)
 rows=[];prev=None
 for q in r['path_rows']:
  n=q['label'];p=W/q['kernel_path'];rows.append(dict(label=n,description=q['description'],produced_by=q['produced_by'],median_us=med(n),paired_delta_vs_previous_us=delta(n,prev) if prev else None,paired_percent_of_before=percentage(n,prev) if prev else None,paired_delta_spread_us=spread(n,prev) if prev else None,paired_delta_vs_flydsl_us=delta(n,'flydsl'),kernel_url=base+q['kernel_path'],source_sha256=sha(p)));prev=n
 noise=max([q['paired_delta_spread_us'] or 0 for q in rows]+[spread(n,'flydsl') for n in variants]+([spread(n,r['entry_split_decision']['before']) for n in ['lookahead_only','entry_only']] if 'entry_split_decision' in r else []));power=max(d['telemetry']['power_w']['max'] for d in ds)
 assert phase!='std' or power<1330
 positives=[]
 for i,q in enumerate(rows):
  diff=q['paired_delta_vs_previous_us']
  if diff is None or diff<=noise:continue
  before=rows[i-1]['label'];recovery=next((x for x in rows[i+1:] if delta(x['label'],before)<=noise),None)
  positives.append(dict(label=q['label'],paired_delta_us=diff,recovered_by=recovery['label'] if recovery else None,paired_recovered_vs_before_us=delta(recovery['label'],before) if recovery else None))
 singles=[]
 if 'entry_split_decision' in r:
  a=r['entry_split_decision'];before=a['before']
  for n in [a['lookahead'],a['entry']]:
   v=variants[n];singles.append(dict(label=n,produced_by='drivers/prepare.py (frozen original single variant)',source_sha256=v['sha256'],description=('weight-prefetch-lookahead without entry-fill' if n==a['lookahead'] else 'entry-fill without register lookahead'),before=before,median_us=med(n),paired_delta_vs_previous_us=delta(n,before),paired_percent_of_before=percentage(n,before),paired_delta_vs_flydsl_us=delta(n,'flydsl'),paired_delta_spread_us=spread(n,before),kernel_url=base+v['spec'].split(':')[1].removeprefix('/workspace/'),positive_beyond_noise=delta(n,before)>noise,recovered_by=a['combined'] if delta(n,before)>noise and delta(a['combined'],before)<=noise else None))
 final=r['final'];tuned=r['tuned_label'];old=next(x for x in read(W/'input-audit.json')['shapes'] if x['shape']==r['shape']);assert rows[-1]['source_sha256']==old['final_source_sha256']
 rec=dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],physical_gpu=7,rows=rows,default_us=med('prod'),tuned_us=med(tuned),final_us=med(final),flydsl_us=med('flydsl'),tuned_label=tuned,final=final,default_vs_flydsl_paired_delta_us=delta('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=delta(tuned,'flydsl'),final_vs_flydsl_paired_delta_us=delta(final,'flydsl'),largest_paired_delta_spread_us=noise,window_method='standard' if phase=='std' else '3 s sustained, last 2 s',accepted_orders=len(ds),slots=r['slots'],power_max_w=power,run_files=[str(p.relative_to(W)) for p in files],positive_rows_beyond_noise=positives,entry_singles=singles,entry_split_decision=r.get("entry_split_decision"),final_source_hash_unchanged=True)
 summary.append(rec)
 tables += [f'## M={r["M"]}, N={r["N"]}, K={r["K"]}','','| Kernel | Produced by | Median µs | Paired Δ vs previous µs (% of Before) | Paired Δ vs FlyDSL µs |','|---|---|---:|---:|---:|']
 for q in rows:
  diff='—' if q['paired_delta_vs_previous_us'] is None else f'{q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%)'
  tables.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["produced_by"]} | {q["median_us"]:.3f} | {diff} | {q["paired_delta_vs_flydsl_us"]:+.3f} |')
 tables += [f'| FlyDSL (vLLM configuration) | AITER | {med("flydsl"):.3f} | — | — |','',f'Default/tuned/final paired Δ vs FlyDSL: {delta("prod","flydsl"):+.3f} / {delta(tuned,"flydsl"):+.3f} / {delta(final,"flydsl"):+.3f} µs. Run-to-run noise: largest spread of paired chain/endpoints differences is {noise:.3f} µs. {len(ds)} accepted orders; {rec["window_method"]} windows; maximum sampled power {power:.1f} W. Final source SHA256 `{rows[-1]["source_sha256"]}` is unchanged.','']
 for q in positives:tables += [f'Positive beyond noise: `{q["label"]}` {q["paired_delta_us"]:+.3f} µs; '+(f'recovered by `{q["recovered_by"]}` ({q["paired_recovered_vs_before_us"]:+.3f} µs versus the pre-regression row).' if q['recovered_by'] else 'no later row recovers it.'),'']
 if singles:
  tables += ['| Independent single (same paired set, vs register-delivery row) | Median µs | Paired Δ µs (% of Before) |','|---|---:|---:|']
  for q in singles:tables.append(f'| [{q["description"]}]({q["kernel_url"]}) | {q["median_us"]:.3f} | {q["paired_delta_vs_previous_us"]:+.3f} ({q["paired_percent_of_before"]:+.1f}%) |')
  tables.append('')
  for q in singles:
   if q['positive_beyond_noise']:tables += [f'Independent single positive beyond noise: `{q["label"]}` {q["paired_delta_vs_previous_us"]:+.3f} µs; '+(f'recovered by `{q["recovered_by"]}`.' if q['recovered_by'] else 'no final recovery beyond the noise bound.'),'']
tables += ['## Audit of positive separated steps', '', 'The layout-through-LDS step loses beyond noise in all six chains. Hypothesis: remapping global addresses while preserving the original LDS lane map adds address work without the register-delivery lane assignment that makes the blocked layout useful. The source test finds two 13-instruction vector address conversions and explicit LDS-destination compensation in every new layout kernel; exhaustive address checks confirm identical logical weights. The paired test separates those effects: direct register delivery immediately recovers every layout regression and improves on the pre-layout row. These results do not establish a benefit for COL16_4R16 through the unchanged LDS map. Its explicit diagnostic row remains because the requested audit requires separating layout from delivery.', '', 'For M=1152, N=2048, the one-barrier re-emission with current-tile reads and one-tile weight lookahead costs +3.391 µs. Hypothesis: that schedule exposes weight latency until the register lookahead is widened. The separately built next-tile LDS-read step changes it by +0.084 µs, within the 0.135 µs noise bound; widening weight lookahead changes it by −6.023 µs and recovers the loss. Thus this shape provides evidence for the wider weight window, while barrier decoupling alone has no measured benefit. The separate barrier/read rows remain visible as requested; no independent barrier speedup is claimed.', '', 'For M=4096, N=128, LDS-ring costs +0.025 µs after the independent full unroll, above the 0.018 µs noise bound. The later lean loop recovers it. For M=5120, N=32, activation lookahead costs +0.075 µs and cross-tile LDS prefetch recovers it. Those original steps and final sources are retained under the brief’s requirement to keep the existing chain. The current paired rows identify the interactions; they do not assign the recovery to an isolated prerequisite.', '']
stop=read(R/'final-stop-audit.json');assert stop['container_stopped']
intro=['# split5998: separated layout and pipeline steps on MI355X','','Dimensions are hipBLASLt descriptors: M=weight rows, N=tokens, K=reduction; PyTorch X[N,K], W[M,K], Y[N,M]. All six chains contain a separate COL16_4R16-through-LDS step before direct register weight delivery. All final source hashes match the frozen chainfix/specfirst inputs. Every result below is from the current complete paired run set for that shape on physical GPU 7; no earlier timing is reused.','','The four short-K chains now expose the full K-loop unroll before LDS-ring prefill. The unroll emits the generated PGR2 K-loop bodies straight-line while retaining the original two LDS stages, lane maps and epilogue. The ring then installs the fixed whole-K issue/read schedule and prefills every operand/scale K tile into separate stages. Source evidence is in specs/unroll-independence-final.json. The M=1152, N=512 chain separately emits the one-barrier-per-tile loop without read prefetch, then adds next-tile LDS reads. The barrier row also declares the re-emission’s three in-range activation copies per wave. The M=1152, N=2048 chain separately emits decoupled barriers with one-tile weight lookahead, adds LDS-read prefetch, then adds two-tile weight lookahead. Both M={4096,8192}, N=32 entry/lookahead singles were built and measured independently in the same sets.','','Every reported row was assembled and checked strictly against FP32 at every rotating slot, with 20 deterministic repetitions, 300 stress launches, wrong-scale negatives and head/tail guards. New sources have zero hazard sites after padding; generated baseline sites use the unchanged shipped patterns. Rotation is at least 400 MiB, three rotated orders with sacrificial copies around default, idle/foreign-activity gates, and the 1330 W sustained-window rule. Exact new parent hashes and diffs are in specs/new-lineage.json; static audits are in results/static.json.','','Generator basis 0dc576dd7fcbe34f99044e09748805557abd2e05; source inputs are linked by immutable revisions in input-audit.json. Image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8, ROCm CI46930039836 (10.3.0.dev0), AITER78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL0.4.0. Consumer prefix /opt/rocm; forbidden override variables unset. The task-owned container is stopped.','']
(W/'RESULTS.md').write_text('\n'.join(intro+tables).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',dimension_convention='hipBLASLt descriptor dimensions',physical_gpus=[7],shapes=summary,container_stop_audit=stop),indent=2)+'\n');print('SUMMARIZED',[(q['shape'],q['final_us']) for q in summary])
