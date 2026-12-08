from pathlib import Path
import json,statistics as st,sys,hashlib
W=Path(__file__).resolve().parents[1]; R=W/'results';read=lambda p:json.loads(p.read_text())
commit=sys.argv[1];base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/invretime-a/'
manifest=read(W/'specs/manifest.json');families=read(W/'specs/families.json');shape_data={};shape_summaries=[]
med=lambda ds,n:st.median(d['timing'][n]['median_us'] for d in ds)
pair=lambda ds,a,b:st.median(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
spread=lambda ds,a,b:max(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)-min(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
for r in manifest:
 for phase in ['long','std']:
  files=[R/f"{r['id']}-{phase}-r{i}.json" for i in range(1,7) if (R/f"{r['id']}-{phase}-r{i}.json").exists() and read(R/f"{r['id']}-{phase}-r{i}-gate.json").get('pass_')]
  if len(files)>=3:break
 assert len(files)>=3,r['shape']; ds=[read(p) for p in files]
 for mode in ['head','tail','negative']:assert read(R/'validation'/f"{r['id']}-{mode}.json")['validation_pass']
 for d in ds:
  assert d['slots']==r['slots'];assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  for v in r['variants']:
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 power=max(d['telemetry']['power_w']['max'] for d in ds);assert phase=='long' or power<1330
 shape_data[r['case'] if 'case' in r else (r['M'],r['N'],r['K'])]=(r,ds)
 shape_summaries.append(dict(M=r['M'],N=r['N'],K=r['K'],slots=r['slots'],runs=len(ds),variant_count=len(r['variants']),run_files=[str(p.relative_to(W)) for p in files],default_us=med(ds,'prod'),flydsl_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=pair(ds,'prod','flydsl'),sacrificial_copy_spread_us=copies,max_sampled_power_w=power,capped=power>=1330,window_method=ds[0].get('window_method','standard'),telemetry=[d['telemetry'] for d in ds]))
records=[]
for f in families:
 record=dict(f);record['variants']=[]
 if not f['pairs']:
  record.update(status='SKIPPED',reason='Exact frozen candidate kernel sources missing',best_us=None,best_delta_us=None,variant_count=0,noise_us=None);records.append(record);continue
 r,ds=shape_data[f['M'],f['N'],f['K']];vm={v['label']:v for v in r['variants']}
 for a,b in f['pairs']:
  v=vm[a];control=vm[b]
  record['variants'].append(dict(label=a,control=b,median_us=med(ds,a),paired_delta_vs_control_us=pair(ds,a,b),control_us=med(ds,b),paired_delta_vs_flydsl_us=pair(ds,a,'flydsl'),paired_delta_spread_us=spread(ds,a,b),source_sha256=v['sha256'],spec=v['spec'],kernel_path=v['kernel_path'],kernel_link=base+v['kernel_path'],control_kernel_path=control.get('kernel_path'),control_kernel_link=base+control['kernel_path'] if control.get('kernel_path') else None,per_order_us=[d['timing'][a]['median_us'] for d in ds],per_order_control_us=[d['timing'][b]['median_us'] for d in ds],per_order_paired_delta_us=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]))
 best=min(record['variants'],key=lambda v:v['median_us']);record.update(status='MEASURED',best_label=best['label'],best_control=best['control'],best_us=best['median_us'],best_delta_us=best['paired_delta_vs_control_us'],variant_count=len(record['variants']),noise_us=max(v['paired_delta_spread_us'] for v in record['variants']))
 records.append(record)
lines=['# invretime-a: investigated candidates on MI355X','','Dimensions are hipBLASLt descriptors M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Physical GPU 6 on smci355-ccs-aus-n15-17, BDF 0000:e5:00.0, MI355X gfx950, 256 CUs, 1400 W limit.','', 'Each shape uses one paired run set containing every available candidate family and its exact casefix control, plus the current hipBLASLt default and FlyDSL through plain AITER with its shipped vLLM configuration. All sources and launch settings are frozen from casefix; path relocation is the only spec change. All sources retain their exact SHA256 and no kernel edits were made. Source parent and frozen specs are preserved in specs/source-ledger.json.','', 'Validation: strict FP32 comparison on every full-rotation slot (at least 400 MiB and distinct X/SX/W/SW pointers), 20 bitwise repeats, 300 stress launches, wrong-scale negatives and input head/tail guards. GPU-free builds pass, and all 62 timed source entries have clean hazard scans. The original frozen hazard metadata and shipped-pattern justification are preserved under specs/. The AITER file audit checks all 14,841 pinned files and records working-tree differences.','', 'Environment: immutable image 04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; complete CI ROCm 10.3.0.dev0 run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, torch 2.16.0a0+rocm10.3.0a20261127, AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0. Consumer prefix /opt/rocm; installed-file and own loaded-library/source audits are retained in results/.','', 'Timing uses three rotated orders, sacrificial copies surrounding the default in both pass directions, standard graph windows unless maximum sampled power reaches 1330 W (95% of 1400 W), then 3 s sustained windows measuring the last 2 s. Six orders are required when sacrificial-copy spread exceeds 1 µs. Foreign VRAM/activity and 2% FlyDSL drift gates pass for accepted runs. Paired Δ is the median of candidate minus control within each accepted order; displayed medians can subtract differently. Noise is the largest spread of family candidate/control paired Δ across accepted orders.','', '| M | N | K | Candidates + controls + default | Slots | Orders | Default µs | FlyDSL µs | Default Δ vs FlyDSL µs | Maximum sampled W | Window |','|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|']
for s in shape_summaries:lines.append(f"| {s['M']} | {s['N']} | {s['K']} | {s['variant_count']} | {s['slots']} | {s['runs']} | {s['default_us']:.3f} | {s['flydsl_us']:.3f} | {s['default_vs_flydsl_paired_delta_us']:+.3f} | {s['max_sampled_power_w']:.1f} | {s['window_method']} |")
section=None
for f in records:
 if section!=f['section']:
  section=f['section'];lines+=['',f'## {section}','']
 lines+=['',f"### {f['id']}",'', '| M | N | K | Tried | Best µs | Best Δ µs | Variants |','|---:|---:|---:|---|---:|---:|---:|']
 best=next((v for v in f['variants'] if v['label']==f.get('best_label')),None)
 lines.append(f"| {f['M']} | {f['N']} | {f['K']} | {f['tried']} | "+(f"[{f['best_us']:.3f}]({best['kernel_link']}) | {f['best_delta_us']:+.3f} | {f['variant_count']} |" if best else '— | — | 0 (skipped) |'))
 # Put per-family details below each row to retain exact controls and all candidates.
 lines+=['',f"{f['id']}: casefix case {f['case']}, quote {f['quote']}. "+(f"Run-to-run noise: {f['noise_us']:.3f} µs. Best control: `{f['best_control']}`." if best else f['reason']), '']
 if best:
  lines+=['| Variant | Control | µs | Paired Δ vs control µs | Paired Δ vs FlyDSL µs |','|---|---|---:|---:|---:|']
  for v in f['variants']:lines.append(f"| [{v['label']}]({v['kernel_link']}) | [{v['control']}]({v['control_kernel_link']}) | {v['median_us']:.3f} | {v['paired_delta_vs_control_us']:+.3f} | {v['paired_delta_vs_flydsl_us']:+.3f} |")
 lines+=['']
lines+=['## Missing exact kernels','']
for d in read(W/'specs/missing.json'):lines.append(f"- {d['family']}: `{d['label']}`, expected SHA256 `{d['sha256']}`. No substitute was timed.")
lines+=['', 'The four-stage generated-loop ring family (two candidates) and second-weight-tile issue-order family (three candidates) are skipped because the exact candidate sources could not be recovered locally or from the prototype branch. Their available controls do not establish measurements for those rows. Large-N rows are outside this task.','']
(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n')
(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,shapes=shape_summaries,families=records,missing=read(W/'specs/missing.json'),source_audit=read(R/'aiter-source-check.json'),static_audit=read(R/'static.json'),container_stop_audit=read(R/'final-stop-audit.json'),torch_audit=read(R/'torch-smoke.json')),indent=2)+'\n')
print('SUMMARIZED',sum(f['status']=='MEASURED' for f in records),'measured',sum(f['status']=='SKIPPED' for f in records),'skipped')
