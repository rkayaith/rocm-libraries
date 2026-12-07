# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Accept complete gated paired sets only and retain all unrounded values."""
from pathlib import Path
import json,statistics as st,sys
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text())
rows=read(W/'specs/manifest.json');links=read(W/'specs/kernel-links.json');commit=sys.argv[1];root='https://github.com/rkayaith/rocm-libraries/blob/'+commit+'/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/'
hazards=read(W/'specs/full-hazard-audit.json');assert all(not z['audit']['sites'] and not z['audit']['vmcnt_ordering_hits'] for z in hazards)
assert read(W/'specs/emitter-jump.json')['correct_guard_fast_store_reached']
summary=[];lines=['# Paired N=32 chains','','Dimensions are hipBLASLt descriptor M=output features, N=tokens, K=input features. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Both shapes use the unchanged complete CI ROCm 10.3.0.dev0 installation from run 46930039836 and TheRock torch 2.16.0a0+rocm10.3.0a20261127. FlyDSL uses the shipped AITER vLLM configuration.','', 'Each shape has one paired run set. Every variant rotates at least 400 MiB in distinct X/SX/W/SW slots; variants of the same layout share addresses. Strict FP32 validation on every slot, 20 bitwise repetitions, 300 stress launches, wrong-scale negatives and head/tail guards are required. Three rotated orders rise to six if the sacrificial-copy spread exceeds 1 µs. All reported runs pass the foreign-activity and 2% FlyDSL drift gates. These uncapped shapes use the standard windows.','']
def med(ds,n):return st.median(d['timing'][n]['median_us'] for d in ds)
def paired(ds,a,b):return st.median(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
def spread(ds,a,b):
 x=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds];return max(x)-min(x)
for r in rows:
 paths=[R/f"{r['id']}-std-r{i}.json" for i in range(1,7) if (R/f"{r['id']}-std-r{i}.json").exists()];ds=[read(p) for p in paths]
 assert len(ds)>=3
 for p in paths:assert read(p.with_name(p.stem+'-gate.json'))['pass_']
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 for d in ds:
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(z['rotation_MiB']>=400 for z in d['slot_check'].values())
  assert all(v['spec'] in d['argv'] for v in r['variants'])
  assert all(d['variants'][v['label']]['source_sha256']==v['sha256'] for v in r['variants'] if v.get('sha256'))
  assert d['flydsl_binding']['same_X_bytes'] and d['flydsl_binding']['same_W_bytes']
  assert d['flydsl_fixture']['call']=='plain AITER; shipped config table'
 for mode in ['tail','head','negative']:
  val=read(R/f"validation/{r['id']}-{mode}.json");assert val['validation_pass']
  assert all(v['spec'] in val['argv'] for v in r['variants'])
  assert all(val['variants'][v['label']]['source_sha256']==v['sha256'] for v in r['variants'] if v.get('sha256'))
 vm={v['label']:v for v in r['variants']};records=[];prev=None;noise=0
 lines += [f"## M={r['M']} N={r['N']} K={r['K']}",'','| Kernel | Produced by | µs | Δ vs previous row µs |','|---|---|---:|---:|']
 for q in r['path_rows']:
  n=q['label'];v=vm[n];delta=paired(ds,n,prev) if prev else None
  if prev:noise=max(noise,spread(ds,n,prev))
  link=root+links[n+'-'+str(r['M'])];desc=q['description'];h=v.get('sha256')
  if h:assert all(d['variants'][n]['source_sha256']==h for d in ds)
  text=f"[{desc}]({link})" if n in ['prod','base','tuned'] else f"+ [{desc}]({link})"
  lines.append(f"| {text} | {q['produced_by']} | {med(ds,n):.3f} | "+(f'{delta:+.3f}' if delta is not None else '—')+' |')
  records.append(dict(label=n,description=desc,produced_by=q['produced_by'],median_us=med(ds,n),paired_delta_vs_previous_us=delta,sha256=h,source=v['spec'],kernel_url=link));prev=n
 final=r['final'];noise=max(noise,*(spread(ds,n,'flydsl') for n in ['prod','tuned',final]));fd=paired(ds,final,'flydsl')
 lines += [f"| [FlyDSL (vLLM config)]({root+links['flydsl']}) | AITER shipped config | {med(ds,'flydsl'):.3f} | — |",'',f"Paired Δ vs FlyDSL: hipBLASLt default {paired(ds,'prod','flydsl'):+.3f} µs; tuned-kernels {paired(ds,'tuned','flydsl'):+.3f} µs; final {fd:+.3f} µs.",'',f"Run-to-run noise: the largest spread of paired Δ values in this study is {noise:.3f} µs; steps of comparable size do not establish a consistent gain. Accepted orders: {len(ds)}; sacrificial-copy spread: {copies:.3f} µs.",'']
 if r['M']==8192:lines += ['The two-wave decomposition already launches 256 workgroups of 32 weight rows × 32 tokens. The one-wave all-cu-tile step is omitted because its intended goal of filling 256 CUs is already met.','']
 removals=[]
 if r['M']==4096:
  for label,goal in [('retune','all-cu-tile'),('remove_activation','activation-lookahead'),('remove_prefetch','cross-tile-lds-prefetch')]:removals.append(dict(removed=goal,median_us=med(ds,label),paired_delta_vs_final_us=paired(ds,label,final),paired_delta_vs_flydsl_us=paired(ds,label,'flydsl'),sha256=vm[label]['sha256']))
 summary.append(dict(M=r['M'],N=r['N'],K=r['K'],rows=records,run_files=[str(p.relative_to(W)) for p in paths],accepted_orders=len(ds),slots=r['slots'],sacrificial_copy_spread_us=copies,largest_paired_delta_spread_us=noise,default_us=med(ds,'prod'),tuned_us=med(ds,'tuned'),final_us=med(ds,final),flydsl_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=paired(ds,'prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(ds,'tuned','flydsl'),final_vs_flydsl_paired_delta_us=fd,removals_at_final=removals))
lines += ['The complete source audit found zero all-rule hazard sites and zero VM load/store ordering flags in every measured assembly. Default rows link to the exact selected shipped kernel disassembly; the archive records the native ELF hash. Both FlyDSL rows select `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` from the pinned AITER vLLM configuration.', '', '## Emitter jump','','The former 5.593 µs guarded-launch final and 3.978 µs emitter control used byte-identical assembly (SHA256 dd69d9c16958031b9ca9ff48075fb9c4d1bd63b7809fdd525df1cc6d54ac5e8e). The guarded launch supplied kernel info1=0 and used the new default capture; the emitter launch restored kernel info1=0x40010001 and the original w2n4 capture. The kernel checks that exact word, and a mismatch selects the generic fallback. A diagnostic poisons only the guarded fast-path store: the former launch still passes, while the corrected launch fails, proving which code path executes. The old jump was a launch defect. This chain restores the correct launch at the specialized-prologue row and represents the actual preload-entry specialization as its own linked step. No unexplained control row remains.','','## Removal-at-final checks','','These measurements are for the requested ordering audit only. They are excluded from the report chain tables.','','| Removed from M=4096 N=32 K=1280 final | µs | Paired Δ vs final µs |','|---|---:|---:|']
for z in summary[0]['removals_at_final']:lines.append(f"| {z['removed']} | {z['median_us']:.3f} | {z['paired_delta_vs_final_us']:+.3f} |")
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,shapes=summary,emitter_jump=read(W/'specs/emitter-jump.json'),flydsl_config=read(W/'specs/flydsl-config.json'),default_kernels=read(W/'specs/default-kernel-identity.json'),environment_source_audit=read(W/'specs/environment-source-audit.json'),all_hazard_sites=0,all_vmcnt_ordering_hits=0,final_stop_audit=read(R/'final-stop-audit.json')),indent=2)+'\n');print('SUMMARIZED',flush=True)
