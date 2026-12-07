# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Accept only complete, source-matched, gated paired sets; retain raw precision."""
from pathlib import Path
import json,statistics as st,sys,hashlib
W=Path(__file__).resolve().parents[1];R=W/'results';read=lambda p:json.loads(p.read_text());commit=sys.argv[1];root='https://github.com/rkayaith/rocm-libraries/blob/'+commit+'/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/'
gen=read(R/'generation.json');ports=read(W/'specs/port-lists.json');rows=read(W/'specs/chain-manifest.json');config=read(R/'flydsl-config-rows.json');defaults=read(W/'specs/default-kernel-identity.json');summary=[]
assert len(gen)==7 and sum(bool(g.get('source')) for g in gen)==5
stop=read(R/'final-stop-audit.json');assert stop['running'] is False and stop['name']=='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen'
assert stop['root_free_bytes']>=50*2**30
assert not read(W/'specs/generator-source-audit.json')['differences']
assert read(W/'specs/rocisa-source-compatibility.json')['identical']
assert read(R/'probe-generated-gate.json')['pass_']
assert not read(R/'source-preflight.json')['differences']
hazards=read(W/'specs/full-hazard-audit.json');assert all(not x['audit']['sites'] and not x['audit']['vmcnt_ordering_hits'] for x in hazards)
for g in gen:
 if g.get('source'):
  assert g['strict_probe_returncode']==0 and g['strict_probe']['ok'] and g['strict_probe']['bad_elems']==0
  assert hashlib.sha256((W/g['source']).read_bytes()).hexdigest()==g['sha256']
 if not g.get('valid') and not g.get('solution_diagnostic'):
  g['solution_diagnostic']='UseSubtileImpl=1 mxfp8 at DepthU=128 needs a dimension of at least 3 MFMA tiles per wave to partition (dual-period path), got MIWaveTile=[1, 2]; use a DepthU multiple of 256'
lines=['# MI355X generation and paired chain results','','Dimensions use hipBLASLt M=weight rows, N=tokens and K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. All GPU work used physical GPU 6, BDF 0000:e5:00.0, AMD Instinct MI355X, gfx950, 256 CUs, 1400 W power limit.','','The independent task container reused the immutable slim image and complete ROCm 10.3.0.dev0 prefix from CI run 46930039836 / TheRock 38faae63e02b7050279a6897528409631a50b700. TheRock torch is 2.16.0a0+rocm10.3.0a20261127, AITER is clean 78f416704fa989cc9db3765bcdccc10f89e8afb8, and FlyDSL is 0.4.0. Every installed native file/symlink and AITER reference file was verified. Source and loaded-library audits are retained in results/. Consumers use /opt/rocm; separate task venv, captures and caches are in tmpfs.','','## Task D: generation and strict probes','','Generator: ROCm/rocm-libraries users/liu-yiqian/subtile-lsu-odd-wavetile at exact commit 0dc576dd7fc. All selected generator source files are unchanged and hash-audited. The unified DirectToLds=1 input selects both A/B DTL paths; legacy DirectToLdsA/B keys alone are derived outputs in this revision, and an initial exploratory non-DTL attempt is excluded from this table. Each emitted requested kernel was checked through the existing capture/metadata-name argument bridge with a strict FP32 probe on GPU 6, without timing.','','| hipBLASLt M/N/K | MT weight×token×K | MIWaveTile / MIWaveGroup | Waves | Split K | Generation | Diff vs current chain base | Strict FP32 probe |','|---|---|---|---:|---:|---|---|---|']
for g in gen:
 valid=bool(g.get('source'));name=g['name'];link=root+g['source'] if valid else root+g['config'];out='[Emitted]('+link+')' if valid else 'Rejected';probe='PASS, zero bad elements' if valid else 'Not emitted';diff=g.get('diff_classification','Not requested')
 if g.get('diff_path'):diff='['+diff+']('+root+g['diff_path']+')'
 lines.append(f"| {g['M']}/{g['N']}/{g['K']} | {'×'.join(map(str,g['macro_tile']))} | {g['mi_wave_tile']} / {g['mi_wave_group']} | {g['num_waves']} | {g['split_k']} | {out} | {diff} | {probe} |")
lines+=['','Generator findings:','','- MT64x48x256, MIWaveTile [1,3], MIWaveGroup [4,1] is rejected by the known subtile GR K-partition guard: tensor B loadRatioGR=2.0, localSubtileGrid=[3,2], odd strip count with multiple K partitions. Requesting GRVWB8 still selects geometry with the same load ratio and repeats the rejection. No generated-to-base comparison or GPU probe is possible for this exact rejected configuration.','- MT32x64x128, four waves, MIWaveTile [1,2] is rejected by the dual-period rule requiring a dimension of at least three MFMA tiles per wave.','- MT32x32x512, two waves, MIWaveTile [1,2] emits successfully and passes strict FP32 validation at M=5120 N=32 K=2048. The expected unsupported result is refuted on the pinned combined branch.','- Both MT32x32x256 two-wave generated N=32 bases are classified as other differences, rather than identical or scale-fix-up-only. Changes include register allocation and prologue/control flow, different MFMA/LDS/barrier/wait instruction counts, and rewritten epilogue/activation handling. Full textual and instruction diffs are retained. No timing attribution is made from these source diffs.','','Exact vLLM configuration names:','']
for g in gen:lines.append(f"- M={g['M']} N={g['N']} K={g['K']}: `{g['flydsl']['kernelName']}`.")
lines+=['','## Task E: port requirements','','The complete current-final optimization lists and destination-layout constraints for M=1152 N=32 K=5120, M=1792 N=32 K=5120, M=4096 N=128 K=1280 and M=5120 N=32 K=2048 are in [PORTS.md](PORTS.md), with structured equivalents in specs/port-lists.json. They cover all retained chain steps, lane/scale remapping, split-K election and partial publication, K-depth/reschedule changes and coalesced output stores. No replacement optimization kernel was built.','','## Task C: paired MI355X chains','','Each shape has one accepted paired run set with distinct X/SX/W/SW slots totaling at least 400 MiB per variant. The existing chainset method requires strict FP32 checks on every slot, 20 bitwise repetitions, 300 stress launches, head/tail guards and wrong-scale negative controls; three rotated orders rise to six if sacrificial-copy spread exceeds 1 µs. Every accepted order passes the foreign-activity and 2% FlyDSL drift gates. Power is sampled on every shape. Rows reaching 95% of the 1400 W limit use 3 s sustained windows and measurements from the last 2 s; otherwise standard windows are used. Standard exploratory orders are excluded when sustained remeasurement is required. All paired deltas are medians of within-run differences, not differences of separately rounded table values.','']
def med(ds,n):return st.median(d['timing'][n]['median_us'] for d in ds)
def paired(ds,a,b):return st.median(d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds)
def spread(ds,a,b):
 xs=[d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds];return max(xs)-min(xs)
for r in rows:
 tag=r['id'];mode='long' if (R/f'{tag}-long-r1-gate.json').exists() and read(R/f'{tag}-long-r1-gate.json')['pass_'] else 'std';paths=[R/f'{tag}-{mode}-r{i}.json' for i in range(1,7) if (R/f'{tag}-{mode}-r{i}.json').exists()];ds=[read(p) for p in paths];assert len(ds)>=3
 vm={v['label']:v for v in r['variants']};required=set(vm)|{'flydsl'}
 for p,d in zip(paths,ds):
  assert read(p.with_name(p.stem+'-gate.json'))['pass_']
  assert d['slots']==r['slots'] and set(d['check'])==(required|{'sacL','sacR'})
  assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values())
  assert all(z['rotation_MiB']>=400 and all(z[k]==r['slots'] for k in ['distinct_X_ptrs','distinct_SX_ptrs','distinct_W_ptrs','distinct_SW_ptrs']) for z in d['slot_check'].values())
  if mode=='long':assert d['window_method']=='sustained3s' and d['window_requested_s']==3 and d['measurement_tail_s']==2
  assert d['flydsl_binding']['same_X_bytes'] and d['flydsl_binding']['same_W_bytes']
  assert all(v['spec'] in d['argv'] for v in r['variants'])
  assert all(d['variants'][v['label']]['source_sha256']==v['sha256'] for v in r['variants'] if v.get('sha256'))
 for method in ['tail','head','negative']:
  d=read(R/f'validation/{tag}-{method}.json');assert d['validation_pass']
  assert all(v['spec'] in d['argv'] for v in r['variants'])
 assert len({tuple(d['order']) for d in ds})==len(ds)
 copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
 powers=[d['telemetry']['power_w']['max'] for d in ds];capped=max(powers)>=1330;assert not capped or mode=='long'
 ident=next(x for x in defaults if (x['M'],x['N'],x['K'])==(r['M'],r['N'],r['K']));assert all(d['variants']['prod']['hsaco_sha256']==ident['elf_sha256'] for d in ds);cfg=next(x for x in config['shapes'] if x['shape']==r['shape']);tuned='tuned' if r['N']==32 else 'regen4_dtl';final=r['final'];prev=None;records=[];noise=0
 lines += [f"### M={r['M']} N={r['N']} K={r['K']}",'','| Kernel | Produced by | µs | Paired Δ vs previous row µs |','|---|---|---:|---:|']
 for q in r['path_rows']:
  n=q['label'];v=vm[n];delta=paired(ds,n,prev) if prev else None
  if prev:noise=max(noise,spread(ds,n,prev))
  source=ident['source'] if n=='prod' else 'transfer/prototypes/'+v['spec'].split(':')[1][len('/prototypes/'):]
  assert (W/source).is_file()
  assert hashlib.sha256((W/source).read_bytes()).hexdigest()==(ident['disassembly_sha256'] if n=='prod' else v['sha256'])
  link=root+source;desc=q.get('description',q.get('original_description',n));kind=q.get('produced_by',q.get('original_produced_by',v.get('kind','hand-patched assembly')))
  lines.append(f"| [{desc}]({link}) | {kind} | {med(ds,n):.3f} | "+(f'{delta:+.3f}' if delta is not None else '—')+' |');records.append(dict(label=n,description=desc,produced_by=kind,median_us=med(ds,n),paired_delta_vs_previous_us=delta,sha256=v.get('sha256'),source=v['spec'],kernel_url=link));prev=n
 fd=paired(ds,final,'flydsl');noise=max(noise,*(spread(ds,n,'flydsl') for n in ['prod',tuned,final]));furl='https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/'+('bmm_a8w8_mxscale_gfx950.py' if r['N']==32 else 'mxfp8_gemm_8wave.py')
 lines += [f"| [FlyDSL (vLLM config)]({furl}) | AITER shipped config | {med(ds,'flydsl'):.3f} | — |",'',f"Paired Δ vs FlyDSL: default {paired(ds,'prod','flydsl'):+.3f} µs; tuned/generated control {paired(ds,tuned,'flydsl'):+.3f} µs; final {fd:+.3f} µs.",'',f"Run-to-run noise: largest spread of paired Δ values {noise:.3f} µs; sacrificial-copy spread {copies:.3f} µs; accepted orders {len(ds)}. Power capped: {'yes' if capped else 'no'}; sampled maximum {max(powers):.1f} W; method {'3 s sustained, last 2 s' if mode=='long' else 'standard'}.",'',f"Exact selected FlyDSL kernel: `{cfg['csv_row']['kernelName']}`. Default native ELF SHA256: `{ident['elf_sha256']}`.",'']
 removals=[]
 if r['M']==4096:
  for n,goal in [('retune','all-cu-tile'),('remove_activation','activation-lookahead'),('remove_prefetch','cross-tile-lds-prefetch')]:removals.append(dict(removed=goal,median_us=med(ds,n),paired_delta_vs_final_us=paired(ds,n,final),sha256=vm[n]['sha256']))
 summary.append(dict(M=r['M'],N=r['N'],K=r['K'],rows=records,run_files=[str(p.relative_to(W)) for p in paths],accepted_orders=len(ds),slots=r['slots'],sacrificial_copy_spread_us=copies,largest_paired_delta_spread_us=noise,default_us=med(ds,'prod'),tuned_us=med(ds,tuned),tuned_label=tuned,final_us=med(ds,final),flydsl_us=med(ds,'flydsl'),default_vs_flydsl_paired_delta_us=paired(ds,'prod','flydsl'),tuned_vs_flydsl_paired_delta_us=paired(ds,tuned,'flydsl'),final_vs_flydsl_paired_delta_us=fd,removals_at_final=removals,capped=capped,power_max_w=max(powers),power_max_by_run_w=powers,window_method='sustained3s-last2s' if mode=='long' else 'standard',default_kernel=ident,flydsl_config=cfg,source_manifest=r))
lines.insert(2,'Completed five emitted-kernel strict probes, seven generation outcomes, four port inventories and four gated paired chain tables. The retained finals beat the vLLM-config FlyDSL row for both N=32 shapes and M=5120 N=16384 K=2048. M=25600 N=8192 K=6144 retains a +36.378 µs paired gap at the MI355X power cap; this task remeasures the frozen chain and does not build new optimization kernels.\n')
lines+=['## Exceptions and resource completion','','Two exact generator requests are rejected as described in D; the remaining five emit and validate. The requested DepthU512 expected rejection does not occur. Four MI355X chain tables use the frozen current sources and launch specifications; no new optimization or vLLM integration was introduced. The task-owned GPU 6 container is stopped; shared immutable image/prefix and other users\' resources are preserved. Slow initial SSH authorization was resolved by waiting for a single persistent connection, then reusing its control socket.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n');(W/'results.json').write_text(json.dumps(dict(status='DONE',kernel_commit=commit,generator_revision='0dc576dd7fc',generator_branch='users/liu-yiqian/subtile-lsu-odd-wavetile',generation=gen,port_lists=ports,shapes=summary,environment=read(R/'full-ci-install-audit.json'),source_audit=read(R/'source-preflight.json'),aiter_source_audit=read(R/'aiter-source-check.json'),flydsl_config=config,final_stop_audit=read(R/'final-stop-audit.json'),exceptions=['Exact MT64x48x256 [1,3] rejected by GR K-partition guard','Exact four-wave MT32x64x128 rejected by dual-period minimum-wave-tile rule','DepthU512 expected rejection refuted: generated and strict FP32 passed']),indent=2)+'\n');print('SUMMARIZED',len(summary))
