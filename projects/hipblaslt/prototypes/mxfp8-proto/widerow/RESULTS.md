# widerow: midgap's load-path steps carried to the other LDS-DMA activation finals (MI350X)

hipBLASLt problem dimensions throughout: M = H2 (weight rows, A), N = T (tokens, B), K = H1. MXFP8 E4M3 with UE8M0 scales (1×32 activation, 32×32 weight blocks), BF16 output. Every kernel here is hand-written assembly (generators named per row); none is a hipBLASLt library kernel.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing, counters and every unvalidated or diagnostic kernel on physical GPU 5 (PCI `0000:98:00.0`); validation of kernels already checked on GPU 5 on shared dev GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow` (round7 env image `df83b293…`): hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`, asmlab `62827327` with the round-7 shape fixture ([environment-audit.json](results/environment-audit.json)).

Prototype commit: [`72efc2640f2`](https://github.com/rkayaith/rocm-libraries/commit/72efc2640f2b61553cb3b8b28cb0002cdb8745f4) ("mxfp8-proto: widerow" on `rkayaith/mxfp8-proto`, `projects/hipblaslt/prototypes/mxfp8-proto/widerow/`; generators, harness, build lists, specs, results; no `.s`).

## Answer

| M | N | K | Start (prior final) | **Final** | Final − start | FlyDSL best (config) | Final − FlyDSL best (range) | hipbmm default |
|---:|---:|---:|---|---:|---:|---|---:|---:|
| 1152 | 16384 | 5120 | m1152big `c16_q` (bigload rebuild `q16`) 100.290 | **98.672 (`p16s`)** | −1.614 (−2.427 to −1.396) | 121.793 (`t128x192x128_w1x4_nb2_sk1_bd1`) | **−23.494** (−23.809 to −23.117) | 126.930 |
| 1152 | 2048 | 5120 | rotgap `c7` 22.485 | **21.759** (`w1fc`) | −0.726 (−0.843 to −0.648) | 24.694 (tuned `t96x128x256_w1x4_nb3_sk1_bd2_xcd` / `nb4`) | **−2.935** (−3.274 to −2.773) | 33.053 |
| 1152 | 512 | 5120 | rotgap `a5` 10.861 | **10.737** (`w5c`) | −0.128 (−0.149 to −0.120) | 12.385 (`t48x64x256_w1x4_nb9_sk1_bd2_xcd`) | **−1.654** (−1.681 to −1.644) | 25.718 |
| 1792 | 512 | 5120 | rotgap `h2` 12.725 | **12.640** (`h2c`) | −0.084 (−0.097 to −0.082) | 15.812 (`t64x64x256_w1x4_nb5_sk1_bd2` / `nb4`) | **−3.165** (−3.241 to −3.112) | 26.076 |
| 5120 | 512 | 2048 | coverage `g128xb` 11.200 | **10.560** (`ax4`) | −0.639 (−0.646 to −0.623) | 13.375 (tuned call) | **−2.823** (−2.825 to −2.793) | 17.208 |
| 8192 | 512 | 1280 | coverage `g128xb` 10.215 | **9.245** (`bx6`) | −0.970 (−0.972 to −0.931) | 12.411 (`t128x128x128_w4x2_nb4_sk1`) | **−3.166** (−3.174 to −3.129) | 15.504 |
| 25600 | 128 | 6144 | coverage `l128` 40.584 (sustained) | **39.908** (`e3`, sustained) | −0.655 (−0.795 to −0.295) | 43.457 sustained (`t128x128x128_w1x4_nb4_sk1_bd2_nt`) | **−3.514** (−3.839 to −3.049) sustained | 47.632 |
| 25600 | 512 | 6144 | l512 final | unchanged | copy-shape bound +0.12: stop | | | |
| 8192 | 8192 | 1280 | bigload `b3` 91.3 | unchanged | copy-shape bound −0.39 (0.4 %): stop, lead | | | |
| 1152 | 8192 | 5120 | m1152big `c8_q` 55.8 | unchanged | copy-shape bound −0.23: stop | | | |

- The UTCL1 in-flight-max stall counter does not predict what pays. Ours is 3.7–4.7× FlyDSL at the two N=512 gen128 shapes but the 1-KB-contiguous copy bound there is only −0.05 / −0.14; it is below FlyDSL at l512 / l128 / M=1792 N=512, and the largest bound (−2.56 at M=1152 N=16384) comes with a ratio of 1.06. Wide copies lower the counter only modestly (M=8192 N=512 0.87 M → 0.63 M; n2048b 2.12 M → 1.96 M; FlyDSL 0.23 M / 0.98 M). The bound that decided each shape is the timed diagnostic below.
- `wide-row-activation-copies` (midgap's step) pays where the bound is large and the emitter allows it: M=1152 N=16384 −1.61 (−1.76 over five runs) (new column-staggered pair regions, below), n2048b −0.25 (no K-tile pairing needed: its K tile is already 256 B), n512c −0.10, M=8192 N=512 −0.11; at M=5120 N=512 and l128 only together with `weight-refill-spread` (each alone is slower, both together −0.08 / −0.33).
- `AIHPBLAS-5999-compact-scales` (weight scales from FlyDSL's compact 32×32 tensor) is the other step that pays broadly: n2048b −0.32, l128 −0.30 sustained, M=1792 N=512 −0.08, M=5120/8192 N=512 −0.06 / −0.03, n512c −0.03 (new in `emit2048.py`, `emit512.py` and `gen64.py`).
- From midgap's M=1792 N=2048 chain also `output-store-hint` (`nt` output stores: −0.32 / −0.69 at M=5120 / M=8192 N=512; +0.17 sustained at l128, not kept there) and `tail-overlap` (−0.18 / −0.14; neutral at l128). Plain weight loads (`nontemporal-weights` off) are slower at every shape tried here (+0.5 to +3.8); `copy-issue-order` weights-first −0.18 at n2048b.
- Every final is bitwise equal to the production `hipb_mm` output, passes the strict probe on every slot, is deterministic over 20 launches, has 0 mismatches in 300 bitwise stress launches over the rotating slots, and fails both negative controls (rolled weight scales; `NEG=1` build reading the other K half of the weight scales).

## Method

- **Harness**: midgap's (retime48 `rt.py` with `RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales, ≥ 400 MiB rotated; FlyDSL bound to the same X / preshuffled W slot bytes; `pc` rows and FlyDSL read the compact 32×32 weight-scale tensors). Captures: coverage's production `hipb_mm` captures.
- **Order rule**: [pr.sh](patches/pr.sh): production flanked by sacrificial copies of the shape's validated starting kernel (`sac0`, `sac1`, never reported); three repeated paired runs per shape in forward, reversed and shuffled order (six at n2048b, four at M=1792 N=512); µs = median over runs; Δ = median (min to max) of per-run paired differences ([csum.py](patches/csum.py)); FlyDSL best = fastest FlyDSL call per run (tuned call + the best configs from the earlier studies, [specs/*.fly](specs)).
- **Power-capped l128**: the graph timer is order-sensitive there (identical kernels in `sac0` / `sac1` differ by up to 2.8 µs). The primary measurement is the sustained replay ([rt.py](patches/rt.py) `ptime`: every variant's graph replayed back to back for 3 s, forward then reverse order, same buffers; [ptsum.py](patches/ptsum.py)); six runs = 12 passes. Graph-timer runs are reported next to it.
- **Gate**: coordinator's relaxed gate in every timed run ([timed.sh](patches/timed.sh), [gate.py](patches/gate.py), [results/idle](results/idle)): GPU 5 at 0 % and baseline VRAM before and after, foreign VRAM 0 and foreign GFX-time growth 0 while sampling. Every run used here PASSES. One run (`JM-shuf`) produced no timing line (transient; not reproduced) and was rerun under the same tag; an extra shuffled run `JM-shuf2` is included.
- **Validation**: quick checks of every new kernel on GPU 5 ([qchk.sh](patches/qchk.sh)); then [val.sh](patches/val.sh) on GPU 7: strict probe on every slot (relative L2 < 5e-3 and every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20× determinism, bitwise vs production, 300-launch bitwise stress (`RT_STRESS`), rolled-scale negative ([val-*.json](results), [neg-*.json](results)); `NEG=1` builds fail on GPU 5 ([qneg_*.json](results)). Hazards: `hazfix.py` + `hazscan.py` (gen128 / gen64 / emit_l), `hazscan.py fix` (emit2048 / emit512), `hazscan_m.py fix` (emitq): 0 remaining sites.
- **Counters**: [survey.sh](patches/survey.sh) (rocprofv3, 24 eager launches over the rotating slots, per-dispatch medians; one kernel per run, `--no-real`).

## UTCL1 survey and copy-shape bounds

Copy-shape bound = a diagnostic (wrong output) in which every activation LDS-DMA copy reads 1 KB contiguous instead of 8 token rows × 128 B, with the SAME unique bytes per call (copy of 8-row block g at K tile u reads 1 KB piece u of the block's contiguous 8·K bytes). A first version that re-read overlapping 1 KB windows (1/8 of the unique bytes) overstated the bounds by 3–12 µs and was discarded. One gated paired run each.

| M | N | K | Kernel (generator) | Copy shape | UTCL1 in-flight-max stalls ours / FlyDSL best (M per call) | Copy-shape bound µs |
|---:|---:|---:|---|---|---:|---:|
| 1152 | 16384 | 5120 | `q16` (emitq) | 8 rows × 128 B | 6.42 / 6.05 | **−2.557** (100.346 → 97.789) |
| 1152 | 2048 | 5120 | `c7` (emit2048, generated DTL layout) | 8 rows × 128 B (two K halves) | 2.12 / 0.98 | −0.509 |
| 1152 | 512 | 5120 | `a5` (emit512) | 8 rows × 128 B (two K halves) | 1.45 / 1.05 | −0.339 |
| 8192 | 8192 | 1280 | `b3` (emit8) | 8 rows × 128 B | 4.75 / 3.82 | −0.394 |
| 1152 | 8192 | 5120 | `q8` (emitq) | 8 rows × 128 B | 3.01 / 1.96 | −0.232 |
| 8192 | 512 | 1280 | coverage `g128xb` (gen128) | 8 rows × 128 B | 0.86 / 0.23 | −0.244 (−0.142 after nt stores, tail, compact scales) |
| 5120 | 512 | 2048 | coverage `g128xb` (gen128) | 8 rows × 128 B | 0.73 / 0.16 | −0.045 (−0.047 after) |
| 25600 | 128 | 6144 | coverage `l128` (gen128) | 8 rows × 128 B | 2.81 / 3.02 | −0.78 / −0.13 (graph timer at the cap) |
| 25600 | 512 | 6144 | `l512` (emit_l) | 8 rows × 128 B | 1.29 / 3.97 | +0.118 |
| 1792 | 512 | 5120 | rotgap `h2` (gen64) | already 4 rows × 256 B | 1.67 / 2.01 | not needed |
| 1792 | 2048 | 5120 | midgap `r2g` (reference) | 4 rows × 256 B | 2.35 / 0.39 | (midgap) |

Diagnostics: [En2048](results/En2048.json), [En512](results/En512.json), [Eq8](results/Eq8.json), [Eq16](results/Eq16.json), [E8192](results/E8192.json), [El512](results/El512.json), gen128 `dg*aseq` rows in [sA](results/sA.json), [sB](results/sB.json), [sC](results/sC.json), [sA2](results/sA2.json), [sB2](results/sB2.json), [sC2](results/sC2.json). Counters: [survey3.log](results/survey3.log), [survey2.log](results/survey2.log) (finals: `ax4` 0.66 M, `bx6` 0.63 M, `w1f` 1.95 M, `w5` 1.44 M).

## M=1152 N=16384 K=5120

Copy-shape bound −2.56 µs (the largest of this round), but midgap's form of the step needs pairs of 128-B K tiles per stage: emitq at N=16384 runs 288×256 tiles with S = 2 stages of 36 KB weights + 32 KB tokens (136 KB); a second pair stage would need 2 × 64 KB of tokens + 72 KB of weights = 200 KB. Layouts tried (one tile per workgroup, 256 workgroups, everything else as `q16`):

| Kernel | Layout | µs (median of runs) | Δ vs `q16` |
|---|---|---:|---:|
| `q16` (start) | 2 stages × (weights 36 KB + tokens 32 KB), copies 8 rows × 128 B | 100.290 | |
| `p16` (`TP=1`) | weights 2 × 36 KB + ONE token pair region (256 rows × 256 B = 64 KB): same 136 KB. The tokens of a K tile are read into VGPRs at the previous tile's second barrier, so the region is free at the start of tile 2k−1; the pair (2k, 2k+1) is issued there (16 copies per wave) and must land by the second barrier of tile 2k−1 | 103.298 | +3.008 (+2.679 to +3.280) |
| **`p16s`** (`TP=2`, **final**) | same 136 KB, the token region split by wave column: column 0 rows (tokens 0–127) hold pairs (2k, 2k+1), column 1 rows hold pairs (2k−1, 2k); every K tile issues 8 copies per wave (as `q16`), alternately for one column; the halves outside K (tile −1 in column 1's first pair, tile 40 in its last) are filled by lanes that re-read in-range bytes | **98.672** | **−1.614 (−2.427 to −1.396)** |
| `p16sc` | `p16s`, 2 copies per MFMA slot (copies issued faster) | 101.005 | +2.94 vs `p16s` (one run) |
| `p16sr` | `p16s`, weight read-ahead 2 blocks (second barrier one block earlier) | 98.475 | +0.41 vs `p16s` (one run) |
| `s16q8` | 288×128 tiles (m1152big's N=8192 layout, 3 stages, 512 workgroups) | 108.272 | +7.51 (one run, K16a) |
| `dg2_s16q8` | same, 1-KB-contiguous copy diagnostic (its copy-shape bound) | 107.605 | +6.85: the 288×128 tile cannot win even with ideal copies |
| `dg2_q16` | copy-shape bound of `q16` | 97.456 | −2.46 to −2.87 |

Final runs [LQ-fwd](results/LQ-fwd.json), [LQ-rev](results/LQ-rev.json), [LQ-shuf](results/LQ-shuf.json); screening [K16a](results/K16a.json), [K16b](results/K16b.json), [K16c](results/K16c.json) (with them: `p16s` −1.759 (−2.427 to −1.396) over five runs). `p16` loses because twice the copy bytes land in one K tile's window and none in the next (the copy burst stalls the second barrier); staggering the pairing phase by wave column keeps the per-tile copy volume of `q16` while every copy is 4 rows × 256 B. `p16s` realizes −1.6 to −2.0 of the −2.5 to −2.9 bound. Options not built, shown worse by measurement: weights straight to registers to free LDS for two pair stages (m1152big measured own weights per wave +3.1 µs at this shape, more than the whole −2.56 bound; and 144 weight VGPRs do not fit next to 288 accumulators and 128 token VGPRs); a 256-wide token K tile with the same LDS bytes per stage halves the token rows per stage, i.e. the 288×128 tile (`s16q8`, +7.5, ideal copies still +6.9). Validation: strict probe on every slot, 20× deterministic, bitwise = production, 300-launch stress 0 mismatches, rolled-scale negative fails ([val-Q16.json](results/val-Q16.json), [neg-Q16.json](results/neg-Q16.json)); emitq has no `NEG=1` build option (as in m1152big).

## M=1152 N=2048 K=5120 (n2048b)

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| rotgap final `c7` (MT128x96x256 tile, 4 activation stages, load spread) | hand-written loop (`emit2048.py`) | 22.485 | |
| + [`wide-row-activation-copies`](#wide-row-activation-copies): `WIDE=1`, 6 copies per wave of 4 token rows × the whole 256-B K tile (`w1`) | hand-written | 22.226 | −0.248 (−0.356 to −0.178) |
| + `copy-issue-order`: weight loads before the activation copies within the spread (`WFIRST`, `w1f`) | hand-written | 22.045 | −0.179 (−0.316 to −0.092) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales) (`CS=1`, **final** `w1fc`) | hand-written | **21.759** | −0.320 (−0.378 to −0.151) |
| FlyDSL best (same buffers) | AITER | 24.694 | final − this: −2.935 (−3.274 to −2.773) |

Six paired runs ([IN-*](results/IN-fwd.json), [JN-*](results/JN-fwd.json)). Leave-one-out at the final (three runs, JN): without wide rows (`lo1`) +0.380 (+0.261 to +0.448); without weights-first (`lo2`) +0.300 (+0.270 to +0.371); without compact scales (`w1f`) +0.32 (chain row). Tried: grouped copies `BPAIR=2` on `w1f` / `w1fc` (`w1bf`, `w1bfc`) +0.02 / +0.01; weights-first without wide rows (`c7f`) −0.04 to −0.16 vs `c7`.

## M=1152 N=512 K=5120 (n512c)

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| rotgap final `a5` (MT64x48x256, 11 stages, grouped copies, 4×2 XCD map) | hand-written loop (`emit512.py`) | 10.861 | |
| + `wide-row-activation-copies` (`WIDE=1`, 3 copies per wave of 4 rows × 256 B, `w5`) | hand-written | 10.764 | −0.100 (−0.108 to −0.086) |
| + `AIHPBLAS-5999-compact-scales` (`CS=1`, **final** `w5c`) | hand-written | **10.737** | −0.033 (−0.041 to −0.028) |
| FlyDSL best `t48x64x256_w1x4_nb9_sk1_bd2_xcd` | AITER | 12.385 | final − this: −1.654 (−1.681 to −1.644) |

Runs [J5-*](results/J5-fwd.json); `w5` also in [G5-*](results/G5-fwd.json) (−0.097, three runs). Leave-one-out: without wide rows (`a5c`) +0.108 (+0.104 to +0.121). Tried (G5, Wn512b): issue order `WLBMN` / 10 stages −0.02 (same optimizations as rotgap's chain, not added); grouping off (`w5p1`) +0.43; grouping by 2 (`w5b`) +0.05. Remaining copy-shape bound after the step: ≈ −0.24 (−0.34 bound, −0.10 realized): the rest of the diagnostic's gain is the row-sequential fetch, which `grouped-activation-prefetch` already takes in groups of 4 K tiles.

## M=1792 N=512 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| rotgap final `h2` (64×64 tiles, 6 stages, copies already 4 rows × 256 B) | hand-written (`gen64.py`) | 12.725 | |
| + `AIHPBLAS-5999-compact-scales` (`CS=1`, **final** `h2c`) | hand-written | **12.640** | −0.084 (−0.097 to −0.082) |
| FlyDSL best | AITER | 15.812 | final − this: −3.165 (−3.241 to −3.112) |

Runs [JM-*](results/JM-fwd.json) (4). Tried: `nt` weight loads (`h2nt`) +0.077 (+0.055 to +0.128) vs final (screening −0.10, final runs ±0.04 vs `h2`): not kept; issue order `BWL` +0.11 (screening).

## M=5120 N=512 K=2048 and M=8192 N=512 K=1280 (gen128)

| Kernel | M=5120 N=512 K=2048 µs | Δ | M=8192 N=512 K=1280 µs | Δ |
|---|---:|---:|---:|---:|
| coverage `g128xb` (l128 generator, 128×128 tiles, 5 stages, nt weights, plain stores) | 11.200 | | 10.215 | |
| + `output-store-hint` (`nt` output stores, `NTD=1`) | 10.888 | −0.317 (−0.318 to −0.312) | 9.527 | −0.687 (−0.688 to −0.648) |
| + `tail-overlap` (`TAIL=2`) | 10.700 | −0.175 (−0.187 to −0.174) | 9.386 | −0.141 (−0.162 to −0.112) |
| + `AIHPBLAS-5999-compact-scales` (`CS=1`) | 10.640 | −0.059 (−0.060 to −0.057) | 9.359 | −0.027 (−0.055 to +0.000) |
| + `wide-row-activation-copies` (`BL=row2 S=6`) | (+0.17 alone: `ax6`) | | **9.245** (`bx6`, final) | −0.114 (−0.170 to −0.067) |
| + `wide-row-activation-copies` + `weight-refill-spread` (`PRE= INTER=RWB`) | **10.560** (`ax4`, final) | −0.080 (−0.096 to −0.073) | (9.250 `bx4`) | |
| FlyDSL best | 13.375 | −2.823 (−2.825 to −2.793) | 12.411 | −3.166 (−3.174 to −3.129) |

Runs [FA-*](results/FA-fwd.json), [FB-*](results/FB-fwd.json). Leave-one-out at the finals: without `nt` stores +0.360 / +0.576; without tail-overlap +0.114 / +0.198; without compact scales +0.065 / +0.060; without the copy step (= previous row) +0.080 / +0.114. Interaction at M=5120: wide rows alone +0.254 vs final (`ax6`), refill spread alone +0.147 (`ax5`); only both together pay. Tried (screening `sA`, `sB`): plain weight loads +1.04 / +0.51; grouped copies `BPAIR=2` −0.02 / 0.

## M=25600 N=128 K=6144 (l128, power-capped)

Sustained (`ptime`, 12 passes: [PE1-3](results/PE1.json), [PF1-3](results/PF1.json)); at the cap every kernel draws 1000 W, so time follows cycles × energy per cycle (MHz column):

| Kernel | µs | MHz | Δ vs previous row |
|---|---:|---:|---:|
| coverage `l128` (`c0`) | 40.584 | 1450 | |
| + `AIHPBLAS-5999-compact-scales` (`e2`) | 40.265 | 1436 | −0.304 (−0.412 to −0.215) |
| + `wide-row-activation-copies` + `weight-refill-spread` (`e3`, **final**) | **39.908** | 1374 | −0.328 (−0.539 to +0.003) |
| FlyDSL best `t128x128x128_w1x4_nb4_sk1_bd2_nt` | 43.457 | 1566 | final − this: −3.514 (−3.839 to −3.049) |

Same passes: wide rows alone on `e2` (`e4`) +0.327 (−0.032 to +0.651), refill spread alone (`e5`) +0.797 (+0.542 to +0.905). With tail-overlap ([PD1-3](results/PD1.json)): `TAIL=2` alone +0.060, then the same two steps −0.29 / −0.24; `nt` output stores on top (`cx4` vs `d3`) about +0.2: not kept. Graph-timer runs ([FE-*](results/FE-fwd.json)) agree on compact scales (−1.033, −1.855 to −0.376) but not on the copy step (+0.858, −0.159 to +1.230); the graph timer is dominated by order effects at this shape (`sac0` 2.8 µs faster than the identical `c0`), so the sustained numbers are used.

## Steps

FlyDSL reference: [bmm_a8w8_mxscale_gfx950.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) at AITER `78f41670` (activation LDS-DMA copies in `step`, L928–L948; compact 32×32 weight scales read per tile).

### `wide-row-activation-copies`

midgap's step: each LDS-DMA copy covers 4 token rows × 256 B instead of 8 rows × 128 B (row pitch 256 B in LDS, 16-B chunk c of row r at slot c ^ (r % 16), conflict-free `ds_read_b128`). FlyDSL copies activations with dword / dwordx4 LDS-DMA of its own shape (not wide rows); this is not a FlyDSL technique. Per emitter:

- `emit2048.py` `WIDE=1` (n2048b) and `emit512.py` `WIDE=1` (n512c): their K tile is 256 B, so a stage already holds both K halves; the generated DTL layout split each tile into two 128-B halves (8 rows per copy). The wide layout needs no K-tile pairing: same stage size, same copy count, new lane offsets (rows 32a + 16h + 4w + l/16 at n2048b; 4(w + 4i) + l/16 at n512c) and 4 (n2048b: 8, two 48 KB halves of the ring) read bases. n512c raises `accum_offset` to 196 for 8 more base registers (one workgroup per CU, no occupancy cost).
- `gen128.py` `BL=row2` (midgap): pairs of 128-B K tiles per stage (6 stages).
- `emitq.py` `TP=1|2` (M=1152 N=16384, new): see the M=1152 N=16384 section.

### `AIHPBLAS-5999-compact-scales`

Weight scales from FlyDSL's compact 32×32 tensor (bind layout `pc`): each 32-row group is one 160-B row (K/32 bytes); one dword LDS-DMA per wave replaces the 5–10 KB expanded panel per workgroup; per K tile two `ds_read_u8` (one per 128-K half) into two registers, MFMA scale byte 0 (`op_sel` / `op_sel_hi` of A = 0), as midgap's gen128 `CS=1`. New in `emit2048.py` (`CS=1`; SRD base MXSA + 640·tile), `emit512.py` (`CS=1`; replaces route512's three MXSA panel loads; `align_scale.py` not applied), `gen64.py` (`CS=1`). NOTE: packing both K halves into one register (`ds_read_u8` + `ds_read_u8_d16_hi`, byte selected by `op_sel_hi`) gave wrong results (relative L2 0.71, then 1.0 with `op_sel`), so the byte-select semantics of `v_mfma_scale` are not "byte = op_sel + 2·op_sel_hi" for this use; separate byte registers are correct. FlyDSL reads exactly this tensor.

### `weight-refill-spread`, `output-store-hint`, `tail-overlap`, `copy-issue-order`

As in midgap / rotgap (gen128 `PRE= INTER=RWB`, `NTD=1`, `TAIL=2`; emit2048 `WFIRST`).

## What is left / stops

- **M=25600 N=512 K=6144 (l512)**: our UTCL1 stalls are 1/3 of FlyDSL's and the copy-shape bound is +0.12: nothing to gain from the copy shape.
- **M=8192 N=8192 K=1280 (bigload `b3`)**: bound −0.39 µs of 91.3 (0.4 %), counter ratio 1.24. emit8's 4 token stages (128 KB) would hold two 64-KB pair stages, but the persistent loop, `k-order-snake` and the read-ahead register ring make it a full rework of the token path for ≤ 0.39 µs. Recorded as a lead, not built.
- **M=1152 N=8192 K=5120 (`q8`)**: bound −0.23. The column-staggered pair regions of `TP=2` would fit next to 3 weight stages (108 + 32 KB), but tokens could then be issued only one K tile ahead instead of two; low value.
- **M=1792 N=512 K=5120**: copies were already 4 rows × 256 B; only compact scales paid.
- **Leads**: the remaining copy-shape bounds after the steps (n2048b ≈ −0.17, n512c ≈ −0.24, M=8192 N=512 −0.14) are below the run-to-run range of the other steps tried.

## Files

- Generators: [gen128.py](patches/gen128.py) (midgap's), [gen64.py](patches/gen64.py) (+ `CS`), [emit2048.py](patches/emit2048.py) (+ `WIDE`, `CS`, `NEG`, `DGASEQ`), [emit512.py](patches/emit512.py) (+ `WIDE`, `CS`, `NEG`, `DGASEQ`), [emitq.py](patches/emitq.py) (+ `TP=1|2`, `DGASEQ`), [emit8.py](patches/emit8.py) and [emit_l.py](patches/emit_l.py) (+ `DGASEQ`); builders [bld.sh](patches/bld.sh) (gen128; `pc` layout for `CS=1`), [build2048.sh](patches/build2048.sh), [build512.sh](patches/build512.sh), [build1792.sh](patches/build1792.sh), [mkq.sh](patches/mkq.sh); lists [lists/](lists); specs [specs/](specs).
- Harness: [rt.py](patches/rt.py), [pr.sh](patches/pr.sh), [timed.sh](patches/timed.sh), [gate.py](patches/gate.py), [idle.sh](patches/idle.sh), [qchk.sh](patches/qchk.sh), [val.sh](patches/val.sh), [csum.py](patches/csum.py), [ptsum.py](patches/ptsum.py), [survey.sh](patches/survey.sh), [pmc.sh](patches/pmc.sh); queues `q1.sh`–`q17.sh`.
- Final kernels (remote `round7/widerow/kernels`, not committed; first 16 hex digits of SHA-256): `g/ax4.s` `d5d493a17b23141b`, `g/bx6.s` `55a0ecb8c20e5b1a`, `e/w1fc.s` `fec54abad15ef6da`, `e/w5c.s` `c9fc4db09339fbd2`, `e/h2c.s` `e3808219f861dc81`, `g/e3.s` `a6d593ba11b21158`, `p16s.s` `ef2ecc36e81a0f07`. Base kernels reproduced byte for byte from their generators (gen128 → coverage `g128xb` / `l128`; emit2048 / emit512 / gen64 → rotgap `c7` / `a5` / `h2`; emit8 → bigload `b3`; emit_l + hazfix → coverage `l512`; emitq → bigload's `q8` / `q16`, which differ from m1152big's workspace kernels by 8 moved address instructions).
