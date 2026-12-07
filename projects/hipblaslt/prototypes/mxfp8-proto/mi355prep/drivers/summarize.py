# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize complete gated MI355X chain sets with immutable exact source links."""
from pathlib import Path
import json,statistics as st,sys,re
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text())
commit=sys.argv[1];base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/mi355prep/'
rows=read(W/'specs/manifest.json');links=read(W/'specs/source-links.json');defaults={d['shape']:d for d in read(W/'specs/default-kernel-identity.json')};configs={d['shape']:d for d in read(R/'flydsl-config-rows.json')['shapes']}
fly_url='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
summary=[];tables=[]
med=lambda ds,n:st.median(d['timing'][n]['median_us'] for d in ds)
paired=lambda ds,a,b:st.median(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
spread=lambda ds,a,b:max(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)-min(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
for r in rows:
 ds=[];files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f"{r['id']}-{phase}-r{i}.json").exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:ds=[read(p) for p in files];break
 assert len(ds)>=3,r['id'];copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3),(r['shape'],copies,len(ds))
 for d in ds:
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
 for mode in ['head','tail','negative']:assert read(R/'validation'/f"{r['id']}-{mode}.json")['validation_pass']
 vm={v['label']:v for v in r['variants']};records=[];prev=None;noise=0;lines=[f"## M={r['M']} N={r['N']} K={r['K']}",'','| Kernel | Produced by | µs | Δ vs previous row µs |','|---|---|---:|---:|']
 for q in r['path_rows']:
  n=q['label'];v=vm[n];h=v.get('sha256');path=links[h] if h else defaults[r['shape']]['path'];link=base+path
  if h:
   for d in ds:assert d['variants'][n]['source_sha256']==h,(r['shape'],n)
  delta=paired(ds,n,prev) if prev else None
  if prev:noise=max(noise,spread(ds,n,prev))
  desc=q['original_description'].replace('hipbmm default','hipBLASLt default (`hipb_mm`)');desc=re.sub(r'\[([^]]+)\]\(#[^)]+\)',r'\1',desc);desc=re.sub(r'\s*\(separate runs:[^)]*\)','',desc)
  desc=desc.replace('(reference, not in the chain A body)','')
  if n=='prod':
   tile=re.search(r'_MT(\d+x\d+x\d+)_',defaults[r['shape']]['kernel_name']).group(1)
   desc=f'hipBLASLt default (`hipb_mm`, fresh MI355X selection, MT{tile})'
  kind=q.get('original_produced_by',v.get('kind','hand-patched assembly'))
  lines.append(f"| {desc} ([kernel]({link})) | {kind} | {med(ds,n):.3f} | "+(f'{delta:+.3f}' if delta is not None else '—')+' |')
  records.append(dict(label=n,description=desc,original_chainset_description=q['original_description'],produced_by=kind,median_us=med(ds,n),paired_delta_vs_previous_us=delta,paired_delta_vs_flydsl_us=paired(ds,n,'flydsl'),source_sha256=h,source_spec=v['spec'],committed_kernel_path=path,kernel_link=link));prev=n
 final=r['final'];tuned=next(q['label'] for q in r['path_rows'] if 'tuned-kernels' in q['original_description']);noise=max(noise,*(spread(ds,label,'flydsl') for label in ['prod',tuned,final]));power=max(d['telemetry']['power_w']['max'] for d in ds);capped=power>=1330
 lines.extend([f"| FlyDSL (vLLM config), [kernel source]({fly_url}) | AITER shipped configuration | {med(ds,'flydsl'):.3f} | — |",'',f"hipBLASLt default vs FlyDSL paired Δ: {paired(ds,'prod','flydsl'):+.3f} µs; tuned vs FlyDSL: {paired(ds,tuned,'flydsl'):+.3f} µs; final vs FlyDSL: {paired(ds,final,'flydsl'):+.3f} µs.",'',f"Run-to-run noise: largest spread of adjacent-chain or default/tuned/final-vs-FlyDSL paired Δ across accepted orders is {noise:.3f} µs. Accepted orders: {len(ds)}; sacrificial-copy spread: {copies:.3f} µs.",'',f"Maximum sampled power: {power:.1f} W; capped: {'yes' if capped else 'no'} (95% of the 1400 W limit is the conservative cap trigger). Window method: {ds[0].get('window_method','standard')}. Exact FlyDSL configuration: `{configs[r['shape']]['csv_row']['kernelName']}`.",''])
 tables.extend(lines)
 summary.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],runs=len(ds),run_files=[str(p.relative_to(W)) for p in files],window_method=ds[0].get('window_method','standard'),slots=r['slots'],rows=records,default_us=med(ds,'prod'),tuned_label=tuned,tuned_us=med(ds,tuned),final=final,final_us=med(ds,final),flydsl_vllm_config_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=paired(ds,'prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(ds,tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(ds,final,'flydsl'),largest_paired_delta_spread_us=noise,sacrificial_copy_spread_us=copies,max_sampled_power_w=power,capped=capped,cap_trigger_w=1330,power_limit_w=1400,sampled_at_power_limit=power>=1400,default_identity=defaults[r['shape']],flydsl_config=configs[r['shape']],default_comparison=read(R/'default-comparison.json')[r['shape']],telemetry=[d['telemetry'] for d in ds]))
lines=['# MI355X paired case-study chains','','Scope: tasks A, B and C for the eight chainset shapes on physical GPU 7. The n32chain/large-N measurements and generation/port preparation are assigned to mi355gen on physical GPU 6.','', 'Dimensions are hipBLASLt descriptor M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T.','', 'The environment is the complete CI ROCm 10.3.0.dev0 installation from run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700 and rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, with TheRock torch 2.16.0a0+rocm10.3.0a20261127, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL 0.4.0. Full installed-file, source and loaded-library audits are retained in results/. All consumers use /opt/rocm.','', 'GPU 7 is AMD Instinct MI355X, gfx950, 256 CUs, BDF 0000:f5:00.0, 1400 W power limit, graphics frequency levels 94/500/2400 MHz and memory 1900 MHz. These static levels are distinct from the sampled workload clocks in results.json.','', 'The capped column uses the unchanged conservative 95%-of-limit rule: maximum sampled power >=1330 W for this 1400 W GPU. This is a window-selection classification; reaching that threshold does not establish a sample at the exact 1400 W limit. Unrounded maximum power and sampled-at-limit flags are retained in results.json.','', 'All rows in each shape use one paired run set, the exact frozen chainset sources and launch settings, and FlyDSL with its shipped vLLM configuration against the same operand buffers. Every variant rotates at least 400 MiB of distinct X/SX/W/SW. Strict FP32 checks on every slot, 20 bitwise repetitions, 300 stress launches, wrong-scale negatives and input head/tail guards pass. Three rotated orders rise to six if sacrificial-copy spread exceeds 1 µs. Foreign-activity and 2% FlyDSL drift gates pass for every accepted run. Shapes reaching the conservative cap trigger use 3 s sustained windows with the final 2 s measured. M=1152 N=512 K=5120, M=1152 N=2048 K=5120 and M=25600 N=32 K=6144 also retain the original chainset sustained-window requirement even when MI355X remains below that trigger.','', '| M | N | K | Default µs (paired Δ vs FlyDSL) | Tuned µs (paired Δ vs FlyDSL) | Final µs (paired Δ vs FlyDSL) | FlyDSL µs | Capped |','|---:|---:|---:|---:|---:|---:|---:|---|']
for r in summary:lines.append(f"| {r['M']} | {r['N']} | {r['K']} | {r['default_us']:.3f} ({r['default_vs_flydsl_paired_delta_us']:+.3f}) | {r['tuned_us']:.3f} ({r['tuned_vs_flydsl_paired_delta_us']:+.3f}) | {r['final_us']:.3f} ({r['final_vs_flydsl_paired_delta_us']:+.3f}) | {r['flydsl_vllm_config_us']:.3f} | {'yes' if r['capped'] else 'no'} |")
lines.extend(['','## Configuration and default selection','','All eight live FlyDSL dispatch selections match the pinned AITER gfx950/256-CU CSV rows used on MI350X. Exact full default names and comparison flags are retained in [the comparison ledger](results/default-comparison.json) and [fresh identities](specs/default-kernel-identity.json).','','| M | N | K | Same default kernel name | MI355X macro tile | MI350X macro tile | Fresh default |','|---:|---:|---:|---|---|---|---|'])
for r in summary:
 c=r['default_comparison'];new=re.search(r'_MT(\d+x\d+x\d+)_',c['mi355x_kernel']).group(1);old=re.search(r'_MT(\d+x\d+x\d+)_',c['mi350x_kernel']).group(1)
 lines.append(f"| {r['M']} | {r['N']} | {r['K']} | {'yes' if c['same_kernel_name'] else 'no'} | {new} | {old} | [disassembly]({base+r['default_identity']['path']}) |")
discarded=sorted(str(p.relative_to(W)) for p in R.glob('*-discard*.json'))
lines.extend(['',f'Rejected timing attempts: {len(discarded)}. Discarded raw results and their activity traces are retained under results/; observed rejection decisions are in results/rejected-gates/. M=25600 N=32 K=6144 had attempts in distinct timing bands and exceeded the 2% FlyDSL drift gate; only the matching accepted band contributes to its table. Retained rejected medians and aggregate loaded-clock samples document the difference without establishing its cause.','',*tables]);(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,shapes=summary,discarded_run_files=discarded,rejected_gate_decisions={p.name:read(p) for p in (R/'rejected-gates').glob('*.json')},environment=read(R/'full-ci-install-audit.json'),source_audit=read(R/'aiter-source-check.json'),container_stop_audit=read(R/'final-stop-audit.json')),indent=2)+'\n');print('SUMMARIZED',len(summary))
