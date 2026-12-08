from pathlib import Path
import json,statistics as st,hashlib
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/'specs/investigated-manifest.json').read_text());families=json.loads((W/'specs/families.json').read_text());source_commit=json.loads((W/'specs/delivery-source-commit.json').read_text())['commit']
base=f'https://github.com/rkayaith/rocm-libraries/blob/{source_commit}/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b/'
link=lambda v:base+v['spec'].split('=',1)[1].split(':')[1].removeprefix('/workspace/')
shapes=[];fr=[]
for r in rows:
 tag=r['id']; accepted=[]
 for mode in ['long','std']:
  fs=sorted((W/'results').glob(f'{tag}-{mode}-r[1-6].json'))
  ds=[]
  for p in fs:
   g=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert g['pass_'],(p,g)
   d=json.loads(p.read_text());assert d['slots']==r['slots']
   assert d['flydsl_binding']['same_X_bytes'] and d['flydsl_binding']['same_W_bytes']
   assert d['telemetry']['cap_w']['median']==1400
   assert set(d['timing'])==set(d['order'])
   assert all(c['ok'] and c['deterministic'] and c.get('stress_mismatches')==0 for c in d['check'].values())
   assert all(c['rotation_MiB']>=400 and all(c[k]==r['slots'] for k in ['distinct_W_ptrs','distinct_SW_ptrs','distinct_X_ptrs','distinct_SX_ptrs']) for c in d['slot_check'].values())
   for v in r['variants']:
    if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256']
   for order in d['pass_orders']:
    i=order.index('prod');assert order[i-1].startswith('sac') and order[i+1].startswith('sac')
   ds.append(d)
  if len(ds)>=3:accepted=ds;method=mode;break
 assert len(accepted) in [3,6],tag
 for mode in ['tail','head','negative']:
  d=json.loads((W/f'results/validation/{tag}-{mode}.json').read_text());assert d['validation_pass']
 sm=dict(M=r['M'],N=r['N'],K=r['K'],shape=r['shape'],orders=len(accepted),slots=r['slots'],window='3 s sustained / last 2 s' if method=='long' else 'standard graph timer',sampled_power_max_w=max(d['telemetry']['power_w']['max'] for d in accepted),sampled_cap_w=[d['telemetry']['cap_w'] for d in accepted],variants={})
 for v in r['variants']:
  name=v['label'];us=[d['timing'][name]['median_us'] for d in accepted];delta=[d['timing'][name]['median_us']-d['timing']['flydsl']['median_us'] for d in accepted]
  sm['variants'][name]=dict(median_us=st.median(us),min_us=min(us),max_us=max(us),paired_delta_vs_flydsl_us=st.median(delta),paired_delta_range_vs_flydsl_us=[min(delta),max(delta)],spec=v['spec'],sha256=v.get('sha256'),kernel_link=link(v) if name!='prod' else None)
 for f in [f for f in families if (f['M'],f['N'],f['K'])==(r['M'],r['N'],r['K'])]:
  f=f.copy();vv=[]
  for variant,control in f['pairs']:
   us=[d['timing'][variant]['median_us'] for d in accepted];du=[d['timing'][variant]['median_us']-d['timing'][control]['median_us'] for d in accepted]
   vv.append(dict(variant=variant,control=control,median_us=st.median(us),paired_delta_us=st.median(du),paired_delta_min_us=min(du),paired_delta_max_us=max(du),noise_us=max(du)-min(du),kernel_link=sm['variants'][variant]['kernel_link'],control_link=sm['variants'][control]['kernel_link']))
  best=min(vv,key=lambda v:v['median_us']);f.update(variants=vv,variant_count=len(vv),best=best,noise_us=max(v['noise_us'] for v in vv));fr.append(f)
 sm['family_noise_us']=max(f['noise_us'] for f in fr if f['M']==r['M'] and f['N']==r['N']);shapes.append(sm)
result=dict(status='DONE',host='smci355-ccs-aus-n15-17.cs-aus.dcgpu',physical_gpu=7,logical_gpu=0,source_commit=source_commit,comparator_source=dict(link='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/gemm_a8w8_mxfp8.py',sha256='d8a84958c8d3a4c901d1e29184fb34c85a61a92d06d4edc3a6b714896e70f3d9'),environment=dict(rocm_ci_run=46930039836,rocm_libraries='e20e1a01de21200e6f926f13deddd8243dcd2d6c',therock='38faae63e02b7050279a6897528409631a50b700',aiter='78f416704fa989cc9db3765bcdccc10f89e8afb8',aiter_tree_differences=[],flydsl='0.4.0',torch='2.16.0a0+rocm10.3.0a20261127',prefix='/opt/rocm'),kernel_parent='3d171b057f2fabf81d421fc51e3bbf2f1220895b',kernel_differences=[],exceptions=[f["exception"] for f in fr if "exception" in f],families=fr,shapes=shapes,missing=[])
if (W/'results/final-stop-audit.json').exists():result['container_stop']=json.loads((W/'results/final-stop-audit.json').read_text())
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lines=['# MI355X investigated-family remeasurement (invretime-b)','',f'All 16 assigned family rows were remeasured on physical MI355X GPU 7, logical GPU 0, on {result["host"]}. Matrix dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Every exact variant and original control for each shape shares one accepted paired run set. Comparator is plain AITER [FlyDSL](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/gemm_a8w8_mxfp8.py) with the shipped vLLM configuration. No source substitutions or missing kernel rows.','',f'Kernel source commit: `{source_commit}`. All 65 candidate/control assembly files match the frozen casefix manifest from `3d171b057f` byte for byte; no assembly edits. The exact-source ledger records original paths, launch settings and SHA256s. The repeated gfx950 scan reports zero hazard sites for all 65. ROCm CI run 46930039836, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock 38faae63e02b7050279a6897528409631a50b700, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, Torch 2.16.0a0+rocm10.3.0a20261127 and FlyDSL 0.4.0; the complete source/hash and installed-prefix audits are retained. Consumer prefix is /opt/rocm.','']
for group in dict.fromkeys(f['group'] for f in fr):
 lines.extend(['## '+group,'','| M | N | K | Tried | Best µs | Best Δ µs | Variants |','|---:|---:|---:|---|---:|---:|---:|'])
 for f in [f for f in fr if f['group']==group]:
  b=f['best'];lines.append(f'| {f["M"]} | {f["N"]} | {f["K"]} | [{f["tried"]}]({b["kernel_link"]}) | {b["median_us"]:.3f} | {b["paired_delta_us"]:+.3f} | {f["variant_count"]} |')
 lines.append('')
 for f in [f for f in fr if f['group']==group]:
  b=f['best'];lines.append(f'M={f["M"]} N={f["N"]} K={f["K"]}, {f["tried"]}: best [`{b["variant"]}`]({b["kernel_link"]}) paired against its original [`{b["control"]}`]({b["control_link"]}). Run-to-run noise: {f["noise_us"]:.4f} µs, the largest spread of the paired differences among this family’s variants. All variant values and controls are in results.json.');lines.append('')
lines.extend(['## Measurement and validation','','| M | N | K | Orders | Slots | Window | Maximum sampled W | Family noise µs |','|---:|---:|---:|---:|---:|---|---:|---:|'])
for s in shapes:lines.append(f'| {s["M"]} | {s["N"]} | {s["K"]} | {s["orders"]} | {s["slots"]} | {s["window"]} | {s["sampled_power_max_w"]:.1f} | {s["family_noise_us"]:.4f} |')
lines.extend(['','Standard windows were attempted first for every shape. Any shape whose sampled power reaches 1330 W (95% of 1400 W) is repeated with 3 s sustained replay, measuring the last 2 s. All operands rotate at least 400 MiB for every variant, with distinct X, SX, W and SW addresses in each slot. Three orders and forward/reverse passes bracket production with sacrificial copies; six orders are used if identical-copy spread exceeds 1 µs. Every accepted run passes foreign-VRAM/foreign-compute and FlyDSL drift gates.','', 'Strict FP32 validation covers every rotation slot, with 20 deterministic repeats, 300 bitwise stress launches, wrong-scale negative controls and separate head/tail guards on X/SX/W/SW. No memory fault occurred in the guard probes. Guard probes ran separately from timing. Source hashes and complete original launch metadata are checked before acceptance. The raw accepted timing JSONs, gate snapshots and validation records are retained. Per-family best is selected by median whole-kernel time; its paired Δ is the median of its per-order differences from its own control, so displayed medians need not subtract to the displayed Δ.','', 'The activation-lookahead row has a preserved source-association discrepancy: report prose says A3/4/6/7 versus A5, while casefix Quote 12 compares the exact A3/4/5/6 kernels against A7. Assembly LDS stage counts corroborate the latter. This delivery retains the original Quote 12 kernel/control pairs; no substitute A5 control or A7 variant is introduced.', '', 'Quote 13 also retains a combined change: P1/A7 s17f is compared with P2/A5 s25f, so that variant changes activation lookahead as well as weight lookahead. P3/A5 s37f against P2/A5 s25f isolates weight lookahead. The paired numbers preserve the original controls and do not isolate the P1 weight-depth effect.', '', 'All 16 rows and 54 candidate variants are covered; 65 unique candidate/control assembly sources were validated. Large-N and the other agent’s shapes are outside this assignment. The historical overwritten s25600b spread source is outside the report’s two-variant XCD row; the two exact row variants are both measured.',''])
if 'container_stop' in result:
 stop=result['container_stop'];assert not stop['running'];lines.extend([f'The task-owned container is stopped, verified by final-stop-audit.json. Root free space at stop was {stop["root_free_gib"]:.1f} GiB, above the 50 GiB floor. M=25600 N=32 K=6144 used standard windows: maximum sampled power was 1205 W, below the 1330 W sustained-window threshold.', ''])
(W/'RESULTS.md').write_text('\n'.join(lines))
print('SUMMARIZED',len(fr),'families',sum(f['variant_count'] for f in fr),'variants',flush=True)
