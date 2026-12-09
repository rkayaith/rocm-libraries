# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Validate complete paired sets; render the case-study row schema."""
from pathlib import Path
import json,sys,hashlib,statistics as st,re
W=Path(__file__).resolve().parents[1];R=W/'results';commit=sys.argv[1]
read=lambda p:json.loads(p.read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
base=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/regw/'
fly='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py'
rows=read(W/'specs/manifest.json')+read(W/'specs/small-manifest.json');summary=[];tables=[]
static={(r['shape'],r['label']):r for r in read(R/'static.json')}
for r in rows:
 sh=r['shape'];tag=r['id'];files=[]
 for phase in ['long','std']:
  files=[p for i in range(1,7) if (p:=R/f'{tag}-{phase}-r{i}.json').exists() and read(p.with_name(p.stem+'-gate.json')).get('pass_')]
  if len(files)>=3:break
 ds=[read(p) for p in files];assert len(ds)>=3,(sh,'incomplete paired orders')
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 variants={v['label']:v for v in r['variants']}
 for n,v in variants.items():
  if n=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256']
  a=static[(sh,n)];assert a['sha256']==v['sha256'];assert not a['sites'] or a['generated_shipped_pattern']
  assert all(d['variants'][n]['source_sha256']==v['sha256'] for d in ds)
 for p,d in zip(files,ds):
  assert d['slots']==r['slots'];assert all(q['ok'] and q['deterministic'] and q.get('repeat',20)==20 and q['stress_launches']==300 and q['stress_mismatches']==0 for q in d['check'].values())
  assert all(q['rotation_MiB']>=400 and all(q[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for q in d['slot_check'].values())
  assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
  g=read(p.with_name(p.stem+'-gate.json'));assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0 and g['own_workload_pids_max']<=1 and g.get('flydsl_drift',0)<=.02
  assert set(d['timing'])==set(variants)|{'flydsl','sacL','sacR'}
 for mode in ['head','tail','negative']:
  d=read(R/'validation'/f'{tag}-{mode}.json');assert d['validation_pass']
  assert set(d['check'])==set(variants)|{'flydsl'}
  for v in variants.values():
   assert v['spec'] in d['argv']
   if v.get('sha256'):assert d['variants'][v['label']]['source_sha256']==v['sha256']
   q=d['check'][v['label']];assert not q['ok'] if mode=='negative' else q['ok'] and q['deterministic'] and q['stress_launches']==300 and q['stress_mismatches']==0
 med=lambda n:st.median(d['timing'][n]['median_us'] for d in ds)
 vals=lambda a,b:[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
 paired=lambda a,b:st.median(vals(a,b))
 spread=lambda a,b:max(vals(a,b))-min(vals(a,b))
 records=[];prev=None;noise=0
 lines=[f'## M={r["M"]} N={r["N"]} K={r["K"]}','','| Kernel | Produced by | Median µs | Paired Δ vs previous µs | Requires register weights? |','|---|---|---:|---:|---|']
 for q in r['path_rows']:
  n=q['label'];v=variants[n];p=W/q['kernel_path'];h=sha(p)
  if v.get('sha256'):
   assert h==v['sha256'];assert all(d['variants'][n]['source_sha256']==h for d in ds)
   a=static[(sh,n)];assert a['sha256']==h;assert not a['sites'] or a['generated_shipped_pattern']
  desc=q['description'];kind=q['produced_by'];delta=paired(n,prev) if prev else None;sp=spread(n,prev) if prev else None
  noise=max(noise,sp or 0);link=base+q['kernel_path'];req=q.get('requires_register_weights',False);why=q.get('reason','Generated library path uses LDS weights.')
  rec=dict(label=n,description=desc,produced_by=kind,median_us=med(n),paired_delta_vs_previous_us=delta,paired_delta_spread_us=sp,paired_delta_vs_flydsl_us=paired(n,'flydsl'),kernel_path=q['kernel_path'],kernel_url=link,source_sha256=v.get('sha256'),requires_register_weights=req,reason=why)
  records.append(rec);lines.append(f'| {desc} ([kernel]({link})) | {kind} | {med(n):.3f} | '+(f'{delta:+.3f}' if prev else '—')+f' | {"Yes" if req else "No"}: {why} |');prev=n
 final=r['final'];tuned=r['tuned_label'];reg=r['register_step'];rem=r['removal'];current=r['current_final'];regparent=records[next(i for i,q in enumerate(records) if q['label']==reg)-1]['label']
 for n in ['prod',tuned,final]:noise=max(noise,spread(n,'flydsl'))
 noise=max(noise,spread(rem,final),spread(final,current));power=max(d['telemetry']['power_w']['max'] for d in ds)
 if phase=='std':assert power<1330
 check_delta=paired(rem,final);step_delta=paired(reg,regparent)
 # Removal-check sign is LDS minus registers, so positive favors registers.
 verdict='(a) register weights pay off; they are not a functional prerequisite' if min(vals(rem,final))>0 and check_delta>spread(rem,final) else '(b) register weights do not show a gain beyond noise and should move to Investigated without gain'
 extras=[]
 for n in dict.fromkeys([rem,current,*r.get('comparators_extra',[])]):
  v=variants[n];p=W/v['spec'].split(':')[1].removeprefix('/workspace/');assert sha(p)==v['sha256'];assert all(d['variants'][n]['source_sha256']==v['sha256'] for d in ds);a=static[(sh,n)];assert not a['sites'];x=next(x for x in read(W/'specs/lineage.json')+read(W/'specs/small-lineage.json') if x['shape']==sh and x['label']==n);extras.append(dict(label=n,description=x['description'],produced_by='hand-patched assembly',median_us=med(n),paired_delta_vs_reordered_final_us=paired(n,final),kernel_path=str(p.relative_to(W)),kernel_url=base+str(p.relative_to(W)),source_sha256=v['sha256']))
 lines+= [f'| FlyDSL (vLLM config), [kernel]({fly}) | AITER shipped configuration | {med("flydsl"):.3f} | — | — |','',f'Register-weight step: {step_delta:+.3f} µs (paired spread {spread(reg,regparent):.3f}). Removal check (LDS weights − reordered final): {check_delta:+.3f} µs (paired spread {spread(rem,final):.3f}). Current final comparison (reordered − current): {paired(final,current):+.3f} µs.','',f'Verdict: {verdict}. The preceding chain demonstrates that launch specialization, whole-K unroll, the ring with both operands, compact scales, scale preload, output changes and activation/LDS-read prefetch do not require register weights. The remaining register-prefetch row explicitly schedules VGPR buffers; an equivalent LDS lookahead is retained in the removal check.','',f'Default/tuned/final paired Δ vs FlyDSL: {paired("prod","flydsl"):+.3f} / {paired(tuned,"flydsl"):+.3f} / {paired(final,"flydsl"):+.3f} µs.','',f'Run-to-run noise: largest spread of adjacent-chain, endpoint-vs-FlyDSL, removal or current-final paired Δ is {noise:.3f} µs; accepted orders {len(ds)}; sacrificial-copy spread {copies:.3f} µs. Maximum sampled power {power:.1f} W. Window method: '+('3 s sustained, final 2 s measured.' if phase=='long' else 'standard windows.'),'']
 entry=r.get('entry_fill_decision')
 if entry:
  lines += ['',f'Folded entry-fill with LDS weights: {entry["folded_entry_step_paired_delta_us"]:+.3f} µs (paired spread {entry["folded_entry_step_spread_us"]:.3f}). Final without entry-fill − final with entry-fill: {entry["no_entry_minus_with_entry_paired_delta_us"]:+.3f} µs (spread {entry["no_entry_minus_with_entry_spread_us"]:.3f}). '+('Entry-fill is removed from the final path because the final removal improves time outside noise.' if entry['removed_from_final'] else 'Entry-fill stays on the path, after register lookahead, because removing it loses time outside noise.'),'','Cross-tile LDS prefetch does not depend on entry-fill: the independently built no-entry prefetch, register-weight final and LDS-weight final all retain lrp=1 and pass full validation.','']
 if entry and entry.get('reordered_after_register_lookahead'):
  lines+=['',f'The selected entry-fill step is {entry["selected_entry_step_paired_delta_us"]:+.3f} µs after register lookahead, which alone costs {entry["selected_lookahead_step_paired_delta_us"]:+.3f} µs with entry-fill absent. The pair improves the register-weight kernel; the same window is useful in the other shapes. Entry-fill can run with LDS weights but is deferred here to show its measured benefit after register prefetch.','']
 lines+=['| Comparison | Median µs | Paired Δ vs reordered final µs |','|---|---:|---:|']
 for q in extras:lines.append(f'| {q["description"]} ([kernel]({q["kernel_url"]})) | {q["median_us"]:.3f} | {q["paired_delta_vs_reordered_final_us"]:+.3f} |')
 lines+=[''];tables+=lines
 summary.append(dict(shape=sh,M=r['M'],N=r['N'],K=r['K'],rows=records,comparators=extras,default_us=med('prod'),tuned_label=tuned,tuned_us=med(tuned),final=final,final_us=med(final),flydsl_us=med('flydsl'),default_vs_flydsl_paired_delta_us=paired('prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(tuned,'flydsl'),final_vs_flydsl_paired_delta_us=paired(final,'flydsl'),register_weight_step_paired_delta_us=step_delta,register_weight_step_before=regparent,removal_check_lds_minus_registers_paired_delta_us=check_delta,current_final_us=med(current),reordered_minus_current_final_paired_delta_us=paired(final,current),largest_paired_delta_spread_us=noise,register_weight_step_delta_spread_us=spread(reg,regparent),removal_check_delta_spread_us=spread(rem,final),verdict=verdict,slots=r['slots'],accepted_orders=len(ds),run_files=[str(p.relative_to(W)) for p in files],power_max_w=power,window_method='3 s sustained, last 2 s' if phase=='long' else 'standard',sacrificial_copy_spread_us=copies,entry_fill_decision=entry))
assert len(summary)==4
stop=read(R/'final-stop-audit.json');assert stop['container_stopped']
intro=['# Register-weight attribution on MI355X','','Every chain starts from the pinned branch generated base with PostLoopStoreInNll=1, folds raw-gather/register/preshuffle prerequisites into one coalesced register-weight step, and applies the independent launch, LDS and output features with generated row-major LDS weights. M=4096, N=32 defers entry-fill until register lookahead to expose its measured benefit. The ring holds both operands before the switch. Each final is paired against its LDS-weight removal and the exact published plsin2/rb4 final.','','All dimensions below are hipBLASLt descriptor dimensions: M = weight rows, N = tokens, K = reduction. PyTorch Y[N,M] = X[N,K] @ W[M,K].T.','','| M | N | K | Register-weight step Δ µs | Removal: LDS − registers µs | Reordered final µs | Current final µs | FlyDSL µs | Verdict |','|---:|---:|---:|---:|---:|---:|---:|---:|---|']
for r in summary:intro.append(f'| {r["M"]} | {r["N"]} | {r["K"]} | {r["register_weight_step_paired_delta_us"]:+.3f} | {r["removal_check_lds_minus_registers_paired_delta_us"]:+.3f} | {r["final_us"]:.3f} | {r["current_final_us"]:.3f} | {r["flydsl_us"]:.3f} | {r["verdict"]} |')
intro+=['','The generated A DTL/LR swizzle, row chunks, M0 offsets and wave partitioning are copied in closed form from the generated parents; no raw row-major gather intermediate is charged to register weights. The compact-scale-only LDS rows place the compact panel in the unused expanded-MXSA region at 0x4000 because its original 0x1000 slot overlaps restored stage-0 weights; the global scale data and MFMA semantics are unchanged. The folded register-prefetch step restores the original interleaved weight issue placement together with its final lookahead window, avoiding a separate scheduling prerequisite. The removal preserves the final weight issue/lookahead order, register allocation, activation/scales, epilogue and launch; only the weight path and its required LDS storage/reads change. It demonstrates that an LDS weight-prefetch analogue exists, so register weights are not a functional prerequisite for prefetch as a general technique.','','For M={4096,8192}, N=32, K=1280, the early fixed/rolled/specialized/unrolled rows reuse s5120’s parametric emitter on the exact generated rb4 parent, with hardware kernarg preload disabled and arguments loaded explicitly through SMEM. The kernarg-preload-loads row introduces the preload entry and early LDS weight loads together as one built, paired step. The two entry-fill rows are emitted directly as a single final-order/two-tile-fill step. M=4096 includes the complete independent LDS path without entry-fill and dependency checks in the same paired set; entry-fill is deferred to the final register-prefetch stage because it costs time with LDS weights and helps the final. M=8192 retains the folded entry before its cross-tile/activation prefetch rows. M=5120, N=32 folds both lookahead rows into one direct whole-K-to-four-tile step. The exact current finals remain comparators.','','Each shape has one complete paired set: three rotated orders, sacrificial copies on both sides of the shipped kernel, at least 400 MiB of distinct X/SX/W/SW buffers, strict FP32 every slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives, unmapped input head/tail guards and a clean hazard scan for new rows. Generated parents retain their audited shipped patterns. Activity/foreign-VRAM gates and the 95%-of-1400-W sustained-window rule apply to every accepted run. Physical GPU 2 alone was used; the owned container is stopped.','','Environment: immutable full CI run 46930039836, ROCm 10.3.0.dev0, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock 38faae63e02b7050279a6897528409631a50b700, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, FlyDSL 0.4.0; generator users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fcbe34f99044e09748805557abd2e05. All consumers use /opt/rocm. Parent/output hashes, exact diffs, baseline configurations, stale-source discrepancy records and static audits accompany the kernels. Failed stale-source batches are excluded; no historical timing is reused.','',*tables]
(W/'RESULTS.md').write_text('\n'.join(intro).rstrip()+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',physical_gpu=2,dimensions='hipBLASLt descriptor M=weight rows N=tokens K=reduction',shapes=summary,static_audit='results/static.json',lineage=['specs/lineage.json','specs/small-lineage.json'],environment=read(R/'full-ci-install-audit.json') if (R/'full-ci-install-audit.json').exists() else None,container_stop_audit=stop,excluded=['results/diagnostic-stale-source','results/diagnostic-panel-collision','results/diagnostic-before-fold','results/diagnostic-nopreload-bridge','results/diagnostic-weight-order','results/diagnostic-pre-entry-reorder'],source_preflight=['specs/reference-source-preflight.json','specs/rb4-source-preflight.json']),indent=2)+'\n');print('SUMMARIZED',[(r['shape'],r['register_weight_step_paired_delta_us'],r['removal_check_lds_minus_registers_paired_delta_us']) for r in summary])
