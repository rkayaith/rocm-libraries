# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Publish only complete accepted merged-path run sets, with unrounded paired medians."""
from pathlib import Path
import json,statistics as st,sys,hashlib
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text())
rows=read(W/'specs/merged-manifest.json');links=read(W/'specs/kernel-links.json') if (W/'specs/kernel-links.json').exists() else {}
committed_paths=read(W/'specs/committed-kernel-paths.json')
fly_source=dict(path='aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py',sha256='d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df',url='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py')
summary=[];lines=['# Paired merged-chain measurements','','Dimensions are hipBLASLt descriptor M=output features, N=tokens, K=input features; PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. All measurements use the unchanged complete CI ROCm 10.3.0.dev0 build from run 46930039836 and TheRock torch 2.16.0a0+rocm10.3.0a20261127. Kernels and launch arguments are the frozen casefix versions. FlyDSL uses AITER’s shipped vLLM configuration.','', 'Each shape has one paired run set with all path kernels, hipBLASLt default and FlyDSL sharing the operand buffers. Per-slot X/SX/W/SW rotate at least 400 MiB per variant. Strict FP32 checks on every slot, 20 bitwise repetitions, 300 stress launches, wrong-scale negatives and head/tail guards are required. Three rotated orders are required, rising to six when sacrificial-copy spread exceeds 1 µs. Capped shapes use 3 s sustained windows, measuring the final 2 s. All accepted runs pass foreign-activity and 2% FlyDSL-drift gates. No kernel bytes were edited.','']
def med(ds,n):return st.median(d['timing'][n]['median_us'] for d in ds)
def paired(ds,a,b):return st.median(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
def spread(ds,a,b):
 x=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds];return max(x)-min(x)
for r in rows:
 ds=[];paths=[]
 for phase in ['long','std']:
  paths=[p for i in range(1,7) if (p:=R/f"{r['id']}-{phase}-r{i}.json").exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(paths)>=3:ds=[read(p) for p in paths];break
 assert len(ds)>=3,r['id']
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3),(r['id'],copies,len(ds))
 for d in ds:
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
 for mode in ['tail','head','negative']:assert read(R/f"validation/{r['id']}-{mode}.json")['validation_pass']
 vm={v['label']:v for v in r['variants']};records=[];prev=None;noise=0
 lines += [f"## M={r['M']} N={r['N']} K={r['K']}",'', '| Kernel | Produced by | µs | Δ vs previous row µs |','|---|---|---:|---:|']
 for q in r['path_rows']:
  n=q['label'];v=vm[n];desc=q['original_description'];kind=q.get('original_produced_by',v['kind']);h=v.get('sha256');link=links.get(h)
  if v.get('not_remeasured'):
   lines.append(f"| {desc} | {kind} | unavailable | — |");records.append(dict(label=n,not_remeasured=v['not_remeasured'],sha256=h));prev=None;continue
  for d in ds:
   if h and ':prod:' not in v['spec']:assert d['variants'][n]['source_sha256']==h
  delta=paired(ds,n,prev) if prev else None
  if prev:noise=max(noise,spread(ds,n,prev))
  desc=desc.replace('hipbmm default','hipBLASLt default (`hipb_mm`)')
  if n=='nt1792_final':desc='+ partial-store-scope + staged-packed-sum + scale-preload: device-scope arrival, staged sums, scale panels, plain partial stores'
  # Strip historical timings from frozen descriptions; only the current set supplies numbers.
  import re
  desc=re.sub(r'\s*\(separate runs:[^)]*\)','',desc)
  desc=re.sub(r'\s*\([^)]*(?:−[0-9]|\+[0-9]|µs)[^)]*\)','',desc)
  # Anchors refer to the main report rather than unresolved local headings.
  import re
  desc=re.sub(r'\[([^]]+)\]\(#[^)]+\)',r'\1',desc)
  if link:desc += f" ([kernel]({link}))"
  lines.append(f"| {desc} | {kind} | {med(ds,n):.3f} | {delta:+.3f}"+' |' if delta is not None else f"| {desc} | {kind} | {med(ds,n):.3f} | — |")
  records.append(dict(label=n,description=q['original_description'],produced_by=kind,median_us=med(ds,n),paired_delta_vs_previous_us=delta,source=v['spec'],sha256=h or ds[0]['variants'][n].get('hsaco_sha256'),sha256_kind='assembly' if h else 'shipped code object',committed_kernel_path=committed_paths.get(h),kernel_link=link))
  prev=n
 final=r['final'];noise=max(noise,spread(ds,final,'flydsl'));fd=paired(ds,final,'flydsl')
 lines += [f"| FlyDSL (vLLM config), [kernel source](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | {med(ds,'flydsl'):.3f} | — |",'',f"hipBLASLt default: {med(ds,'prod'):.3f} µs. Final vs FlyDSL paired Δ: {fd:+.3f} µs. Largest run-to-run spread of paired Δ: {noise:.3f} µs. Accepted orders: {len(ds)}; sacrificial-copy spread: {copies:.3f} µs.",'', 'Exact timed sources:','']
 lines.append(f"- FlyDSL: `{fly_source['path']}` at AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; SHA256 `{fly_source['sha256']}`.")
 for z in records:
  if z.get('sha256'):lines.append(f"- `{z['label']}`: `{z.get('committed_kernel_path') or z.get('source')}`; SHA256 `{z['sha256']}`.")
  else:lines.append(f"- `{z['label']}`: shipped CI production code object; identity is retained in the accepted run’s variant metadata.")
 lines += ['',f"Status-final SHA check: {'matches' if r['status_sha_audit']['same'] else 'MISMATCH'}. Chain `{r['status_sha_audit']['final_sha256']}`; status `{r['status_sha_audit']['status_sha256']}`. Executable instructions equal with wait padding removed: `{r['status_sha_audit']['executable_equal_without_wait_padding']}`.",'']
 rec=dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],runs=len(ds),run_files=[str(p.relative_to(W)) for p in paths],window_method=ds[0].get('window_method','standard'),slots=r['slots'],default_identity=ds[0]['variants']['prod'],flydsl_source=fly_source,flydsl_binding=ds[0].get('flydsl_binding'),flydsl_fixture=ds[0].get('flydsl_fixture'),rows=records,default_us=med(ds,'prod'),flydsl_vllm_config_us=med(ds,'flydsl'),final=final,final_us=med(ds,final),final_vs_flydsl_paired_delta_us=fd,largest_paired_delta_spread_us=noise,sacrificial_copy_spread_us=copies,status_sha_audit=r['status_sha_audit'])
 if r['case']==4:
  rec['status1792']=dict(median_us=med(ds,'status1792'),paired_delta_vs_chain_final_us=paired(ds,'status1792','nt1792_final'),sha256=vm['status1792']['sha256'],source=vm['status1792']['spec'],executable_diff=r.get('nt1792_vs_status'));rec['nt1792_final']=dict(median_us=med(ds,'nt1792_final'),sha256=vm['nt1792_final']['sha256'])
  lines += [f"Additional status-table kernel r512fix/hazard-finals/32_5120_1792.s: {med(ds,'status1792'):.3f} µs; paired Δ vs nt1792_final: {paired(ds,'status1792','nt1792_final'):+.3f} µs. The complete executable difference is retained in results.json.",'']
 summary.append(rec)
(W/'results.json').write_text(json.dumps(dict(shapes=summary,continuation_join=read(W/'specs/continuation-join.json')),indent=2)+'\n');(W/'RESULTS.md').write_text('\n'.join(lines).rstrip()+'\n');print('SUMMARIZED',len(summary))
