# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the self-contained timing correction report from accepted paired results."""
import json, statistics as st
from pathlib import Path
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'results/summary.json').read_text());a=json.loads((W/'results/aggregate.json').read_text());assert len(rows)==48
au=json.loads((W/'specs/order-audit.json').read_text());g=json.loads((W/'results/gates.json').read_text());m=json.loads((W/'specs/manifest.json').read_text())
old=json.loads((W.parent/'coverage/results/summary.json').read_text()) if (W.parent/'coverage/results/summary.json').exists() else m
geo=lambda rs,k:__import__('math').exp(st.mean(__import__('math').log(x[k]) for x in rs))
new=[r for r in rows if r['kernel_source']!='coverage'];unch=[r for r in rows if r['kernel_source']=='coverage'];loss=[r for r in rows if r['win']=='loss'];tie=[r for r in rows if r['win']=='tie']
shapes=lambda rr:'; '.join(f"M={r['M']} N={r['N']} K={r['K']} ({r['delta']:+.3f} µs)" for r in rr) or 'none'
head=f'''# retime48: 48-shape coverage with protected production timing order

The corrected three-order table has **{a['wins']} wins, {a['ties']} ties and {a['losses']} losses** against the best of the previously selected named FlyDSL configuration and the tuned production call. Every shape has three accepted paired runs on physical GPU 6, with the same full activation/weight rotation and slot count as coverage. A win is Δ < −0.05 µs, a loss Δ > +0.05 µs, and the remaining shapes are ties. Δ always means ours − FlyDSL best, in µs.

PyTorch `Y[T,H2] = X[T,H1] @ W[H2,H1].T`; hipBLASLt descriptor **M=H2** (weight rows), **N=T** (tokens), **K=H1**. Inputs use MXFP8 E4M3 with UE8M0 scales (1×32 activation blocks, 32×32 weight blocks) and BF16 output. All numbers below are GEMM-only µs. Our rows are hand-written or hand-patched assembly launched with the captured hipBLASLt ABI; the `hipbmm` column is production `hipb_mm` through the directly linked hipBLASLt library.

## Results

Coverage previously reported 38 wins, 3 ties and 7 losses. This table keeps its kernel choice except seven newer requested finals: m1152big at M=1152 N=8192/16384 K=5120, m1792n128 at M=1792 N=128 K=5120, m4096mid at M=4096 N=512/2048 K=1280, and dec25600 at M=25600 N=1/4 K=6144. All other assembly is copied byte-for-byte from coverage's already validated hazard-padded kernels. No kernels were edited.

Losses: {shapes(loss)}.

Ties: {shapes(tie)}.

`Change` is corrected Δ minus old coverage Δ. Old coverage ran on GPU 4 and this table on GPU 6; seven rows also change kernels. Therefore this column is a comparison of paired results across experiments, **not an isolated estimate of timer bias**. For the 41 unchanged kernels, the median change is {st.median(r['change'] for r in unch):+.3f} µs (range {min(r['change'] for r in unch):+.3f} to {max(r['change'] for r in unch):+.3f}).

'''
lines=[head,(W/'results/table.md').read_text(),'\n## Geometric means\n\n| Measurement | Old coverage | Corrected |\n|---|---:|---:|']
for k,ok,label in [('hipbmm','prod','hipbmm'),('fly_tuned','fly_tuned','FlyDSL tuned'),('fly_best','fly_best','FlyDSL best'),('ours','ours_us','Ours')]:lines.append(f"| {label} | {geo(old,ok):.3f} | {a['geomeans'][k]:.3f} |")
lines.append('''
## Method and validation

Machine `cv350-tnndh2-b04-2.tnn.dcgpu`, MI350X gfx950, 256 CUs. Physical timing GPU 6 (PCI 0000:e8:00.0), container logical GPU 0; shared dev GPU 7 was not used for timing or diagnostic kernels in this task. Task-owned container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-retime48`, remote workspace `round7/retime48`. Hardware metadata: MI350X OAM board `102-G36203-0C`, IFWI `00967317` (`113-M350-01-1K5-010C`), amdgpu driver `6.16.13`, SPX/NPS1 partitions, AUTO performance policy and 1000 W configured/default/maximum package cap; [gpu6-static.json](results/gpu6-static.json) and [gpu6-policy.json](results/gpu6-policy.json) preserve the read-only records. No clock or power controls were changed. Installation prefix `/opt/rocm`; no `CPATH`, `AITER_HIPBLASLT_PATH` or `HIPBLASLT_TENSILE_LIBPATH`.

Environment: immutable round7 image `df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`, hipBLASLt develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` from TheRock CI, mapped library SHA256 `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`; AITER materialized source revision label `78f416704fa989cc9db3765bcdccc10f89e8afb8`, vLLM `ef674770b017ce5e59f358e7472fc785aeb329c1`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`. The round7 environment manifests identify the exact source exports, including their recorded working-tree differences; see the workspace setup record. Assembly revision labels and exact file SHA256 values are recorded per shape in [manifest.json](specs/manifest.json), so a dirty or generated assembly file is not identified by a commit alone.

[bench.py](patches/bench.py) runs each shape sequentially with `RT_XROT=1`, the exact coverage `RT_SLOTS`, 30 timing samples × 5 graph replays, and four alternating forward/reverse passes. Every graph traverses every slot twice. Each slot has its own X/SX/W/SW buffers; paired assembly/FlyDSL reads the same X and preshuffled W bytes, with assertions in every result. Compact-scale kernels use FlyDSL's compact SW layout (`pc` or `plc`). Per-run slot-pointer counts and full-rotation bytes are preserved in the raw JSON.

The three core orders are (hipbmm, ours, named FlyDSL best, tuned), (ours, named best, tuned, hipbmm), and (named best, tuned, hipbmm, ours). Two independently labelled sacrificial copies of the validated candidate flank hipbmm in the actual order: `sacL,prod,sacR`. Thus the next measured variant after production is sacrificial in both forward and reverse passes. The copies use the same assembly and input slots as ours, have separate output graphs, and are excluded from every result and aggregate. [rt.py](patches/rt.py) asserts the six expected labels and preserves all four actual pass orders. Early pilot measurements that used production as the sacrificial copy were discarded before producing this table.

FlyDSL selection: normalize historical labels by their actual kernel name, select the fastest prior named configuration from validated coverage records or the replacement case-study final record, and time it alongside the tuned production call on the same buffers. `FlyDSL best` is the faster of those two within each run. This task does not repeat a full configuration sweep. The full named configurations and per-run winning configuration are in [summary.json](results/summary.json); shortened names in the table remove only the common `flydsl_*` prefixes.

Each timing invocation repeats the strict numerical probe and 20-launch determinism check for production, ours and both sacrificial copies. Named/tuned FlyDSL calls pass the same strict reference check. Historical negative-control, stress and hazard-validation records remain the source validation for the byte-identical kernels; no new kernel optimization or validation shortcut was introduced. [summarize.py](patches/summarize.py) checks every accepted activity gate, matching acceptance and invocation log, expected label, pass order, exact assembly/code-object hash, slot count, distinct activation/weight pointers and shared-input assertion before making the table. µs values are medians over three runs; Δ and its range are computed from the three paired per-run differences, rather than subtracting aggregate medians.
''')
lines.append(f"\nRelaxed activity gate: all {len(g)} accepted runs pass. GPU GFX busy must be 0% and total VRAM below 400,000,000 B before and after (initial baseline 297,766,912 B); `amd-smi process -g 6` is sampled every 2 s during each invocation, foreign VRAM is 0 and foreign GFX-time growth is 0. Maximum accepted tuned-FlyDSL drift versus the preceding paired median is {max(x['flydsl_drift'] for x in g)*100:.3f}%, below the 2% rejection threshold. Gate results, rejected attempts and telemetry are retained. [drift-note.md](results/drift-note.md) details the order-dependent M=25600 N=32 K=6144 retries; the unchanged 2% gate was applied to every attempt. [gates.json](results/gates.json) collects the acceptance evidence. Power/clock per shape are in [summary.json](results/summary.json); accepted cap readings are {min(v for r in rows for v in r['cap_w']):.0f}–{max(v for r in rows for v in r['cap_w']):.0f} W, power medians {min(v for r in rows for v in r['power_w']):.0f}–{max(v for r in rows for v in r['power_w']):.0f} W and GFX clock medians {min(v for r in rows for v in r['sclk_mhz']):.0f}–{max(v for r in rows for v in r['sclk_mhz']):.0f} MHz.\n")
lines.append('''
## Finished case-study order audit

The audit reads actual raw timing-pass key order, not command-line argument order: assembly variants are registered before FlyDSL, even when `--flyk` appears first in the command. [order-audit.json](specs/order-audit.json) retains each reported run's production successor in all four passes.

| Case study | First after production in reported runs | Was the reported final first? | Correction |
|---|---|---|---|
| m1152big, M=1152 N=8192/16384 K=5120 | Original u1–u3 chain: c8_m0/c16_m2; follow-up lo1–lo3: c8_q/c16_q | Yes, in follow-up forward passes | Three protected mixed-order measurements of each final in this table |
| m1792n128, M=1792 N=128 K=5120 | Full chain: g64xb; reverse chain: tuned FlyDSL forward, g64xb reverse; subset/LOO omit production | No | Three protected final measurements in the coverage replacement row |
| dec25600, M=25600 N=1/4 K=6144 | r1: sk4; r2: tuned FlyDSL forward, regepi reverse; r3: tuned FlyDSL forward, sk4 reverse | Yes, in r2 reverse passes | Three protected mixed-order measurements of each final in this table |
| big8k, M=8192 N=8192 K=1280 | Forward chain: c1; reversed chain: tuned FlyDSL forward, c1 reverse | No; reported c4 is never first | Re-timed coverage's chosen hazard-padded kernel for this shape |
| big16k, M=5120 N=16384 K=2048 | Forward chain: tw8; reversed chain: FlyDSL (`fly`) forward, tw8 reverse | No; reported c10 is never first | Re-timed coverage's chosen hazard-padded kernel for this shape |
| m4096mid, M=4096 N=512/2048 K=1280 | g1–g3: sac forward; production is last in reverse passes | No, already protected | Three protected final measurements in the coverage replacement rows |

The original full-chain base rows and some FlyDSL rows can still be order-sensitive even when their reported final is not adjacent to production. This audit does not rewrite historical optimization-step tables. All four reported comparators in the corrected 48-shape table avoid production adjacency.
''')
lines.append('''
## Corrected finals that were adjacent to production

| M | N | K | Final | Ours | FlyDSL best | Paired Δ median (range) | Runs / slots |
|---:|---:|---:|---|---:|---:|---:|---:|''')
for r in new:
    if r['kernel_source'] not in ('m1152big','dec25600'):continue
    lo,hi=r['delta_range'];lines.append(f"| {r['M']} | {r['N']} | {r['K']} | {r['kernel_source']}/{r['kernel']} | {r['ours']:.3f} | {r['fly_best']:.3f} | {r['delta']:+.3f} ({lo:+.3f} to {hi:+.3f}) | 3 / {r['slots']} |")
lines.append('\nArtifacts: [table.csv](results/table.csv), [summary.json](results/summary.json), [aggregate.json](results/aggregate.json), per-run raw JSON and [patches](patches). No kernel files or device-library installation changes are part of this prototype.\n')
(W/'RESULTS.md').write_text('\n'.join(lines))
print('wrote RESULTS.md')
