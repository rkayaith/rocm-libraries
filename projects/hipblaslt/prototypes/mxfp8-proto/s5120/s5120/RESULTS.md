# s5120: M=5120 N=32 K=2048 beats FlyDSL's best MI350X config by 0.06 µs

PyTorch `Y[32,5120] = X[32,2048] @ W[5120,2048].T` (T=32, H1=2048, H2=5120), MXFP8 (E4M3, UE8M0 1×32 activation scales, 32×32 weight scales), BF16 out. hipBLASLt descriptor dimensions: M = H2 = 5120 (A = weights), N = T = 32, K = H1 = 2048: 8 K tiles of 256. Tile names give weight rows × tokens (hipBLASLt `MT<M>x<N>x<DepthU>`); FlyDSL names give tokens × weight rows.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs), timing on physical GPU 6 (PCI `0000:e8:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-s5120` (round7 env image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, asmlab `62827327` with the round-6 shape-configurable fixture. TensileLite generator: round 7's develop `e20e1a01` copy (round7/s4096b tlsrc, n2048 client).

Prototype commit: [`52959fb0`](https://github.com/rkayaith/rocm-libraries/commit/52959fb03b) "mxfp8-proto: s5120" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/s5120/s5120/`: emitter, harness, configs, diagnostics, results; no `.s`).

## Result

| Kernel | µs, median of 3 repeated paired runs (per run) |
|---|---:|
| hipbmm default (MT64x64x256, 8 waves, grid 64) | 11.972 (11.974, 11.969, 11.972) |
| **Final (`c8_fin`, 160 two-wave workgroups)** | **4.546** (4.546, 4.545, 4.547) |
| FlyDSL best config per run (`t32x32x512_w1x2_nb5_sk1_bd2_nt_xcd_sps` in two runs, `…_nb4_sk1_bd2_nt_sps` in one) | 4.602, 4.617, 4.610 |
| FlyDSL tuned config (production call), `t32x32x512_w1x2_nb5_sk1_bd2_nt` | 4.645 (4.649, 4.645, 4.644) |

Final − FlyDSL best (per run): −0.063 µs (−0.072 to −0.056). Final − FlyDSL tuned: −0.100 µs (−0.103 to −0.097). Final − hipbmm default: −7.426 µs. Δ values are medians (ranges) of the per-run paired differences ([final-r4](results/runs/final-r4.json), [final-r5](results/runs/final-r5.json), [final-r6](results/runs/final-r6.json); [patches/chainsum.py](patches/chainsum.py)). Against each FlyDSL config timed in every run: `_xcd_sps` −0.063 (−0.077 to −0.056), `_nb4_sps` −0.070 (−0.072 to −0.069), `_sps` −0.077 (−0.077 to −0.073), `_xcd` −0.087 (−0.088 to −0.083).

All kernels after the generated rows are hand-patched assembly produced by one emitter, [patches/fast.py](patches/fast.py) (round8/s4096b's emitter made size-parametric), from the generated 2-wave kernel `k/w2n4.s`; [patches/chain.sh](patches/chain.sh) builds every row, ablation, control and diagnostic (hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)).

Timer: asmlab graph replay through the m32b/s4096b paired harness ([patches/paired.py](patches/paired.py)): 40 rotating weight slots (400 MiB), two traversals, five warm-ups, 30 samples × 5 replays, forward and reverse passes, median of pass medians (max forward/reverse spread 0.77%). Every hand-patched row replays the `hipb_mm` capture of `w2n4` (grid 160) and shares one X/SX allocation and the same weight slots; rows marked `pc` bind the preshuffled weights and the compact SW slots FlyDSL reads, `p` the preshuffled weights with hipBLASLt's expanded weight scales. The generated rows replay their own `hipb_mm` captures (row-major weights). FlyDSL tuned is the real AITER call and the other FlyDSL configs are the same call with `kernel_name`, all on exactly the same X, preshuffled W and compact SW buffers.

## Chain

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: MT64x64x256, 8 waves, grid 64 | shipped library | 11.972 | |
| [`tuned-kernels`](#tuned-kernels): MT32x32x512, 1 wave (`MIWaveTile` [2,2]), PGR2, NTA4, grid 160 (best of a 7-kernel sweep) | TensileLite, existing parameters | 7.551 | −4.421 (−4.422 to −4.418) |
| Chain base: FlyDSL's 2-wave tile (`w1x2`): MT32x32x256, `MIWaveTile` [1,2], `MIWaveGroup` [2,1], NTA4, grid 160 (`w2n4`) | TensileLite + even-`MIWaveTile` rule lifted (round 7) | 8.232 | +0.683 (+0.681 to +0.684) |
| + [fast path](#fast-path): [`preshuffle-to-registers`](#fast-path) 3 K tiles ahead, [`lds-ring`](#fast-path) with all 8 activation/scale K tiles in LDS, [`lean-epilogue`](#fast-path), [`specialized-prologue`](#fast-path), [`lds-read-prefetch`](#fast-path), [`prologue-trim`](#fast-path) (`c1_fp`) | hand-patched assembly | 4.995 | −3.238 (−3.245 to −3.233) |
| + [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): 3 weight K tiles issued before the kernel-argument wait | hand-patched assembly | 4.858 | −0.137 (−0.138 to −0.137) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor, one 64-byte LDS panel per wave | hand-patched assembly | 4.763 | −0.092 (−0.096 to −0.087) |
| + [`scale-preload`](#scale-preload): whole-K token-scale panel (2 KB) in two LDS-DMA loads | hand-patched assembly | 4.726 | −0.041 (−0.043 to −0.037) |
| + [`cached-output-stores`](#cached-output-stores): BF16 output stored without `nt` | hand-patched assembly | 4.671 | −0.056 (−0.060 to −0.054) |
| + [`epilogue-trim`](#epilogue-trim): alpha = 1 launch guard, accumulators in VGPRs, fewer wait states | hand-patched assembly | 4.601 | −0.067 (−0.071 to −0.067) |
| + [`mfma-lds-interleave`](#mfma-lds-interleave) (new name): one partial `lgkmcnt` wait per MFMA, scales read first | hand-patched assembly | 4.588 | −0.013 (−0.015 to −0.011) |
| + [`prefetch-lookahead`](#prefetch-lookahead): 2 weight K tiles before the kernel-argument wait, weights 4 K tiles ahead | hand-patched assembly | **4.546** | −0.043 (−0.043 to −0.042) |
| FlyDSL best per run (same buffers) | AITER `78f41670` | 4.610 (4.602, 4.617, 4.610) | |
| FlyDSL tuned `t32x32x512_w1x2_nb5_sk1_bd2_nt` (same buffers) | AITER `78f41670` | 4.645 | |

Every hand-patched row is bitwise equal to the production `hipb_mm` output (`39411445ce65bf22`), as is FlyDSL's.

### Leave-one-out at the final kernel (same three runs)

| Final kernel without | µs | Δ vs final µs |
|---|---:|---:|
| `kernarg-preload-loads` (2 weight tiles right after the kernel-argument wait) | 4.799 | +0.254 (+0.252 to +0.258) |
| `AIHPBLAS-5999-compact-scales` (expanded weight scales, one load per K tile, 20 KB LDS stages) | 4.600 | +0.055 (+0.055 to +0.055) |
| `scale-preload` (one token-scale load per K tile) | 4.605 | +0.059 (+0.056 to +0.067) |
| `cached-output-stores` (output stores `nt`) | 4.578 | +0.032 (+0.031 to +0.035) |
| `epilogue-trim` | 4.621 | +0.076 (+0.072 to +0.080) |
| `mfma-lds-interleave` | 4.596 | +0.050 (+0.047 to +0.058) |
| `prefetch-lookahead` (row `c7_lg`: 3 weight tiles at entry, 3 ahead) | 4.588 | +0.043 (+0.042 to +0.043) |

## FlyDSL configs on MI350X

FlyDSL's tuned row (`dsv41` CSV) for this shape is `t32x32x512_w1x2_nb5_sk1_bd2_nt`: 160 workgroups of 32 tokens × 32 weight rows, 2 waves each owning 16 weight rows, 4 K tiles of 512, weights straight to registers 2 K tiles of 512 ahead (`bd2`, i.e. 1024 K ahead), activations in 5 LDS stages (all of K), no split. Ablation on FlyDSL's own fixture, graph timer, gate PASS ([flyabl1.json](results/runs/flyabl1.json), [patches/fly_abl.py](patches/fly_abl.py)), 27 configs (3 rejected by FlyDSL as invalid for K=2048):

| FlyDSL kernelName (prefix `flydsl_bmm_mxfp8_mfma_`) | µs |
|---|---:|
| `t32x32x512_w1x2_nb5_sk1_bd2_nt_sps` / `…_nt_xcd` | **4.616** / 4.617 |
| tuned `t32x32x512_w1x2_nb5_sk1_bd2_nt` (production call: 4.638) | 4.639 |
| `t32x32x256_w1x2_nb8_sk1_bd4_nt` / `nb4…bd2_nt` (512) / `nb6_bd3_nt` (256) | 4.668 / 4.685 / 4.712 |
| `t32x32x512_…_bd1_nt` / `t32x32x256_nb6_bd3_nt_sps` / `t32x32x256_nb6_bd2_nt` | 4.753 / 4.758 / 4.801 |
| `t32x16x256_w1x1_nb8_sk1_bd4_nt` (320 one-wave WGs), `t32x32x128_w1x2_nb8_sk1_bd3_nt_sps` | 4.954, 4.992 |
| `t32x16x256_w1x1_nb6_bd3_nt` / `…_sps` (the best M=4096 N=32 K=1280 config) | 5.043 / 5.299 |
| `t32x32x512_…_bd3_nt`, `…_nb3_bd2_nt`, `t32x32x512_w2x2_…` | 5.065, 5.074, 5.269 |
| `t32x64x512_w1x4_…`, `t32x64x256_w1x4_…` (80 WGs) | 5.415, 5.454 |
| `t32x16x512_w1x1_nb4_bd3_nt` | 5.702 |
| split K: `t32x32x256_w2x2_nb4_sk2_nt_xcd`, `w1x2_nb4_sk2_nt_xcd`, `w1x2_nb4_sk2_bd2_nt_xcd` | 5.976, 6.085, 6.224 |
| `t32x16x512_w1x1_nb5_sk1_bd2_nt` / `…_sps` | 6.433 / 6.438 |

The four best variants (`_xcd_sps`, `_nb4_sps`, `_sps`, `_xcd`) were then timed in every chain run on the paired buffers; their spread is 0.03 µs and the fastest differs between runs, so "FlyDSL best" is the fastest of the four in each run.

## Steps

### `tuned-kernels`

TensileLite sweep with existing parameters ([cfg/sweep.yaml](cfg/sweep.yaml): MT32x32, `MIWaveTile` [2,2] one wave, DepthU 256/512, PGR 1/2, NTA 0/4; plus the 2-wave [cfg/w2.yaml](cfg/w2.yaml) NTA 0/4), Equality entries on (5120, 32, 1, 2048) through a private library, each captured from `hipb_mm` and replayed paired ([tune1](results/runs/tune1.json)): MT32x32x512 PGR2 NTA4 7.549, PGR2 NTA0 7.985, PGR1 NTA0 8.066, MT32x32x256 PGR2 NTA4 8.262, NTA0 8.633; 2-wave `w2n4` 8.225, `w2n0` 8.603. As at M=4096 N=32 K=1280, the 2-wave FlyDSL tile is slower than the tuned 1-wave tile as generated (+0.68 µs) and is the base of the hand-patched chain because it is FlyDSL's decomposition.

### Fast path

The emitter inserts a launch-guarded fast path at the kernel-argument-preload entry (code offset 0x100) of `w2n4` that bundles the round-7 chain steps, as s4096b's `c1_reemit` row did: [`specialized-prologue`](../../docs/mxfp8-gemm-gap/REPORT.md) (guards on the preloaded and loaded kernel arguments, closed-form tile and lane offsets, no generic prologue), [`preshuffle-to-registers`](../../docs/mxfp8-gemm-gap/REPORT.md) (preshuffled COL16_4R16 weights loaded straight to VGPRs `v[128:255]`, one 16-register buffer per K tile, 3 K tiles ahead; FlyDSL `bd`), [`lds-ring`](../../docs/mxfp8-gemm-gap/REPORT.md) (all 8 activation/scale K tiles in 8 LDS stages of 20 KB, 160 KB; FlyDSL `nb5` of 512-K stages also holds all of K), [`lds-read-prefetch`](../../docs/mxfp8-gemm-gap/REPORT.md), [`prologue-trim`](../../docs/mxfp8-gemm-gap/REPORT.md) (first weight tiles right after the kernel-argument wait) and [`lean-epilogue`](../../docs/mxfp8-gemm-gap/REPORT.md) (two 8-byte BF16 stores per lane from the accumulators). The per-step values of these at a short K were measured in the M=4096 N=32 K=1280 chain and were not re-separated here. Every guard failure traps (strict build): round 7's preshuffled generic schedule exists only for K=1280, so no generic path can consume preshuffled weights at K=2048; a passing run proves the fast path ran for all workgroups.

### `kernarg-preload-loads`

Beyond FlyDSL (m32b, s4096b). FlyDSL starts with `s_load_dwordx8 …; s_waitcnt lgkmcnt(0)` ([FlyDSL ISA](results/flyasm/t32x32x512_bd2_nt.s) lines 8–19) and issues its weights after it (lines 46–75). The fast path checks the 11 preloaded dwords (one GEMM, M=5120, N=32, batch 1, K=2048, WGM word, workgroup count 160), builds the bounded weight descriptor from the preloaded weight address and issues the first weight K tiles before the kernel-argument wait. −0.137 µs in the chain; +0.254 µs when removed from the final.

### `AIHPBLAS-5999-compact-scales`

As s4096b: the compact `SW[M/32, K/32]` tensor (64 bytes per 32-row group) in one dword LDS-DMA load per wave into a 64-byte panel, and per K tile one unaligned `ds_read_b64` at `8t + lane/16` (bytes 0 and 4 = the two K halves). FlyDSL reads the same tensor (`ds_read_u8`, ISA lines 304–306). −0.092 µs; it also removes one expanded-scale load per K tile and wave from the in-order `vmcnt` queue.

### `scale-preload`

The token scales of the whole K (2 KB for 32 tokens) go to LDS in two `dwordx4` LDS-DMA loads at the start; each K tile reads `ds_read_b32` at `256t + 4·lane`. With both panels the activation stages shrink to the 8 KB activation tile (72 KB LDS in total). FlyDSL's default (`_sps` = per-stage scales is its opposite; on MI350X its `_sps` and default variants are within 0.03 µs here). −0.041 µs.

### `cached-output-stores`

FlyDSL stores its output without `nt` (ISA line 626, `buffer_store_dwordx4 … offen` after LDS staging). The generated kernel's `NonTemporalD` 4 stores cost +0.032 µs at the final, consistent with s4096b and with round8/ntstores (shape-dependent).

### `epilogue-trim`

As s4096b: alpha = 1.0 joins the launch guards (the store skips the multiply and the `+0.0`), accumulators in VGPRs with C = 0 on the first MFMAs, one `s_nop 7` + `s_nop 3` before the conversion. −0.067 µs.

### `mfma-lds-interleave`

New name. Goal: start each MFMA as soon as its LDS operands have landed instead of after all LDS reads of the K tile. Each K tile's LDS reads are issued scales first, then the four activation quarters in MFMA order, and each of the 4 MFMAs is preceded by the `lgkmcnt` wait that covers only its quarter (in-order LDS returns). FlyDSL does the same with single `ds_read`s between MFMAs under partial waits (ISA lines 296–347: `lgkmcnt(3)`, `lgkmcnt(6)`, `lgkmcnt(3)`, `lgkmcnt(2)` before its MFMAs). −0.013 µs in the chain, +0.050 when removed from the final. With no memory traffic the compute loop is 180 ns per K tile; with this interleave and the next tile's LDS reads before the current tile's MFMAs (`lrp=1`) it drops to 110 ns (no-load diagnostic 3.198 → 2.739 µs), but in the real kernel the data arrives slower than that, and waiting for tile t+1 before tile t's MFMAs costs +0.074 ([t13](results/runs/t13.json)).

### `prefetch-lookahead`

Two weight K tiles before the kernel-argument wait and weights 4 K tiles ahead (instead of 3 and 3); all activation tiles and both panels are issued right after the kernel-argument wait. FlyDSL's `bd2` with 512-K tiles also keeps 1024 K (4 of our tiles) of weights ahead, issued after its kernel-argument wait. Unlike M=4096 N=32 K=1280 (where issuing everything in the prologue won 0.10 µs), more weight data in flight early is slower here. Sweep at the `mfma-lds-interleave` kernel with activation tiles 4 ahead, paired, two runs ([t18a/b](results/runs/t18a.json), [t19a/b](results/runs/t19a.json)), Δ vs (2 at entry, 3 ahead):

| weight tiles at entry / ahead | Δ µs |
|---|---:|
| **2 / 4** | −0.013, −0.008 |
| 2 / 3 | 0 |
| 3 / 3 | +0.017 |
| 3 / 4, 4 / 4 | +0.075, +0.045 |
| 2 / 2 | +0.067 |
| 1 / 3, 1 / 2 | +0.13, +0.16 |
| 2 / 3, weight tile 2 after activation tile 0 or 1 | +0.09 |
| all 8 weight tiles in the prologue (at the `epilogue-trim` kernel, 3 at entry) | +0.51 |

## What is left

In-kernel timestamps (`s_memrealtime` at the first instruction, at phase points and after the output stores are acknowledged; [patches/tstamp_asm.py](patches/tstamp_asm.py), `paired.py --mode tstamp --graph`, 84 launches captured in one CUDA graph, per-wave records; [tsf.json](results/ts/tsf.json)), medians over 80 launches, ns after the wave's start:

| | Final | weights only (no activation/scale loads) | activations/scales only (no weight loads) | no loads |
|---|---:|---:|---:|---:|
| kernel arguments in | 320 | 320 | 240 | 240 |
| K tile 0 data (weights, panels, activations) | 1480 | 640 | 760 | 360 |
| K tile 4 data | 2200 | 1560 | 1400 | 960 |
| last MFMA | 2880 | 2240 | 2080 | 1640 |
| median wave lifetime | 3160 | 2520 | 2320 | 1880 |
| first wave start → last wave end | 3550 | 2990 | 2470 | 2030 |
| last wave end → next kernel's first wave start | 1080 | 1080 | 1130 | 1110 |

In the final kernel each wave finishes issuing its prologue loads (4 weight K tiles, 2 scale panels, 8 activation K tiles: 51 loads) only at ~1440 ns, and by then weight tile 0, the panels and activation tile 0 have landed; see [Start-up interplay](#start-up-interplay) for how this splits ([ts22](results/ts/ts22.json)). Load-removal diagnostics at the final (wrong output, paired in the final runs): no weight or activation/scale loads 3.023 µs (−1.524), no weight loads 3.437 (−1.109), no activation/scale loads 3.959 (−0.588).

So of 4.546 µs, ~3.0 µs remains without any data movement (1.08 µs between kernels, 0.32 µs kernel-argument wait, a 180 ns/K-tile compute loop, store acknowledgement ~280 ns). The weight stream alone runs at ~200 ns per K tile (1.31 MB per K tile over all waves: ~6.5 TB/s) and would end the MFMAs at ~2.24 µs. What remains is the interaction of the two streams in the first ~1.4 µs: with the 64 KB of activations per workgroup (10 MB of L2→LDS traffic per call, X itself re-read from DRAM by every XCD each launch, [pmc/d6A](results/pmc/d6A/summary.txt)) in flight, K tile 0 is complete at ~1.48 µs instead of 0.64 µs, and the stream then proceeds at ~180–210 ns per K tile; the [start-up follow-up](#start-up-interplay) shows that weight tile 0 itself lands at 680 ns when the activations are held back, but the panels and activation tile 0 then land at 1440 ns. With only one or two activation tiles in flight, weight tile 0 lands at 680 ns but the panels and activation tile 0 still land at ~1120–1200 ns whenever they are issued behind the early weight tiles (before the kernel-argument wait with preload=12, after it, or after an L2 warm-up); issued ahead of the early weight tiles they land at ~960 ns, but the weights then arrive later and the kernel is 0.17–0.34 µs slower. FlyDSL has the same structure: its thread trace ([att/flyb](results/att/flyb/summary.txt)) spends 2026 cycles per wave issuing activation LDS-DMA loads (ours 1889) and its first data phase is 1359 ns (ours 1116 ns in the thread trace, which staggers wave starts over ~12k cycles and so under-states contention). Counters at the `epilogue-trim` kernel match FlyDSL's tuned kernel ([pmc](results/pmc)): 86.9k vs 87.0k DRAM read requests, TCP→L2 read latency 599 vs 633 cycles on average.

The structural lever is per-CU traffic: with 160 workgroups 96 CUs are idle and each active CU moves 128 KB. A diagnostic that spreads the same work over all 256 CUs as 256 workgroups of 5 K tiles (80 KB per CU, wrong output, no reduction) measures 4.170 µs (−0.375 vs the final). But each 32-row tile is then split over 2–3 workgroups, and the exchange chain (partial store and release wait, arrival atomic with return, reload of a partial) added to that diagnostic costs +1.365 µs ([t17](results/runs/t17.json); +1.239 on the 160-workgroup diagnostic), so Stream-K or split-K cannot pay here; FlyDSL's own split-K configs are 1.3–1.6 µs slower than its best. Using the idle CUs without an exchange, as L2 prefetch helpers, is slower (below).

## Start-up interplay

Coordinator follow-up: attack the ~0.8 µs between the weights-only kernel's K tile 0 (640 ns) and the final kernel's (1480 ns) directly. Every variant below is bitwise equal to the production output and passes the strict probe, 20-launch determinism and the wrong-scale control ([dev21](results/checks/dev21.json), [dev23](results/checks/dev23.json), [dev24](results/checks/dev24.json), [dev25](results/checks/dev25.json)). Δ is paired vs the final kernel in the same run; two values are two repeated paired runs ([t21a/b](results/runs/t21a.json), [t23](results/runs/t23.json), [t24a/b](results/runs/t24a.json), [t25a/b](results/runs/t25a.json)).

Timestamps first separate issue from arrival ([ts22](results/ts/ts22.json), [ts21](results/ts/ts21.json), [ts23](results/ts/ts23.json), [ts24](results/ts/ts24.json), ns after wave start, medians over 80 graph launches):

| Kernel | prologue loads all issued | weight tile 0 landed | scale panels landed | activation tile 0 landed | all of K tile 0 | K tile 4 |
|---|---:|---:|---:|---:|---:|---:|
| final | 1440 | ≤ 1440 | ≤ 1440 | ≤ 1440 | 1480 | 2200 |
| final, weights strictly first (activation/panel issue held until weight tile 0 landed) | | **680** | 1440 | 1440 | 1480 | |
| final, 2 activation tiles at entry, ramp 2 + 4 | 680 | | 1280 | 1360 | 1360 | |
| final, activation tiles 4 ahead | 1040 | | 1280 | 1360 | 1360 | |
| activation-loader waves (4-wave WG, below) | | | | | **920** | 2360 |
| weights only (diagnostic) | | 640 | – | – | 640 | 1560 |
| FlyDSL tuned (`t32x32x512_w1x2_nb5_bd2_nt`, same timestamps in its ISA) | | 1680 | | | 1720 (first 512-K tile) | |

So the final kernel's 1.44 µs is when the wave can finish issuing its prologue: the CU's vector-memory path accepts the 51 loads only as earlier ones return. Weight tile 0 itself lands at 680 ns, as in the weights-only kernel, when the activation issue waits for it. The scale panels and activation tile 0 then take ~760 ns: 1280–1440 ns in every ordering we tried, whether they are issued before the kernel-argument wait (preload=12), right after the early weight tiles, ahead of them, or after an L2 warm-up of X. FlyDSL issues its weights only after its kernel-argument wait, and its weight tile 0 lands later, at 1680 ns ([tsfly](results/ts/tsfly.json); FlyDSL with timestamps 4.77 µs period vs ours 4.62–4.64).

| Variant (at the final kernel) | Δ µs |
|---|---:|
| Weights strictly first: panel/activation issue held until weight tile 0 / tiles 0–1 landed | +0.052, +0.056 / +0.091, +0.097 |
| Same, held in wave 1 only (activation fill split across the two waves in time), tile 0 / tiles 0–1 | +0.109, +0.114 / +0.196, +0.195 |
| Same, held in odd workgroups only (fill split across workgroups in time), tile 0 / tiles 0–1 | +0.053, +0.055 / +0.085, +0.087 |
| Held until weight tile 0 landed + weights 3 ahead / + 3 weight tiles at entry, held until tiles 0–1 landed | +0.226, +0.224 / +0.129, +0.136 |
| Activation-ramp (new): 1 + 3 + 4 / 2 + 2 + 4 / 3 + 5 / 4 + 4 activation tiles at entry, at tile 0's wait, at tile 1's wait | +0.293, +0.287 / +0.240, +0.249 / +0.141, +0.136 / +0.136, +0.140 |
| Ramp 2 + 2 + 4 issued before instead of after each wait / 2 + 6 with the weights-first hold / 4 + 4 with the hold | +0.207, +0.208 / +0.270, +0.273 / +0.218, +0.219 |
| `s_setprio 3` from entry until the activation issue / + around every in-loop weight issue / with the weights-first hold | +0.007, +0.006 / +0.000, +0.001 / +0.056, +0.061 |
| Early-scale-panels (preload=12, dwords 4–15): both panels issued at entry right after / ahead of the early weight tiles | +0.032 / +0.039 |
| Same + L2 warm-up of X at entry (after / ahead) / + activation tile 0 before the kernel-argument wait (after / ahead) / with 3 weight tiles at entry | +0.095 / +0.087 / +0.136 / +0.131 / +0.092 |
| Activation-loader waves (new, beyond FlyDSL): 4-wave WG, waves 2–3 load all panels and activation tiles and signal each K tile with `s_barrier`, waves 0–1 load only weights; all activation tiles at once / 4 ahead / 2 ahead | +0.139, +0.138 / +0.110, +0.101 / +0.183, +0.182 |
| Loader waves with weights 5 ahead (3 at entry) / all 8 weight tiles early (4 at entry) | +0.299, +0.299 / +0.745, +0.736 |
| Weight tiles 4–7 issued at the end of the prologue, after all activation tiles (8 / 6 / 5 ahead) | +0.172, +0.165 / +0.148, +0.144 / +0.097, +0.097 |
| Weight tiles 4–7 interleaved with the late activation tiles (3 orders) | +0.157 to +0.410 |

The loader waves remove the coupling in the issue queue: the compute waves have K tile 0 complete at 920 ns instead of 1480 ns. But the stream then runs at ~360 ns per K tile (tile 4 at 2360 ns instead of 2200 ns), and the kernel is slower. Holding the activations behind the weights moves weight tile 0 from 1440 to 680 ns but leaves K tile 0 at 1480 ns. Requesting more weight data early, in any position, is slower. None of these changes the total time the data takes to reach each CU: the kernel ends when each active CU has received its 128 KB (64 KB of weights from HBM, 64 KB of activations from L2), and reordering within that only moves which K tile waits. The variant that lowers the bytes per CU (256 workgroups × 5 K tiles, 80 KB per CU, no reduction) is 0.38 µs faster, but it needs the split-K exchange, which costs more (+1.37 µs). The start-up interplay therefore stays in the final kernel. FlyDSL's entry is slower than ours: its weight tile 0 lands 1 µs later.

## Tried, not kept (paired, µs)

Single paired runs unless two values are given; Δ vs the kernel named in "At", same run.

| Idea | At | Δ |
|---|---|---:|
| 1-wave tile (FlyDSL `t32x16 w1x1`, 320 WGs; s4096b's `all-cu-tile`), same schedule | 2-wave, 4 ahead | +0.328 |
| Activation-lookahead (new): activation tiles 4 ahead instead of all in the prologue | `mfma-lds-interleave` / final | −0.018 (−0.020 to −0.018) / −0.003 (−0.007 to +0.000), 3 runs |
| Activation tiles 1 / 2 / 3 / 6 ahead | `epilogue-trim` | +0.727 / +0.325 / +0.105 / −0.003 |
| Activation tiles before the weights (no early weights; 1, 2, 4 or 8 activation tiles first) | `epilogue-trim` | +0.32 to +0.51 |
| preload=12 (dwords 4–15: activation and token-scale addresses at entry) alone / + panels / + activation tile 0 / + tiles 0–1 / + all tiles before the kernel-argument wait | `epilogue-trim` | +0.012 / +0.011 / +0.013 / +0.015 / +0.007 |
| Same, panels and activation tile 0 ahead of the early weight tiles (activation tiles 2, 3, 4 or 8 ahead) | `epilogue-trim` | +0.17 to +0.34 |
| Cooperative L2 warm-up of X (each XCD's 40 waves touch 16 lines each at entry) ± token scales | preload=12 | +0.05 |
| Activation K offset rotated per workgroup within an XCD (L2 channel spread; diagnostic) | `epilogue-trim` / activations 4 ahead | −0.003 / +0.009 |
| Activations loaded into VGPRs instead of LDS-DMA (diagnostic, same bytes) | final | ±0.002 |
| K tile t+1's wait, barrier and LDS reads before tile t's MFMAs (`lrp=1`) / between its MFMA pairs (`lrp=2`) | before `mfma-lds-interleave` | +0.075 / +0.011 |
| L2 prefetch helpers (beyond FlyDSL): 96 extra WGs on the idle CUs load weight tiles 2–7 / 3–7 / 4–7 / 5–7 of their XCD's tiles (grid 256) | `epilogue-trim` | +0.094 / +0.163 / +0.214 / +0.192 (helpers launched without loads: +0.021; `nt` helper loads +0.416) |
| 256 WGs × 5 K tiles (all CUs, diagnostic without reduction) / the split-K exchange chain added to that diagnostic | `epilogue-trim` / the diagnostic | −0.429 / +1.365 |
| 320 WGs × 4 K tiles (diagnostic without reduction) | `epilogue-trim` | +0.285 |
| Output stores `nt` | final | +0.032 (3 runs) |

## Validation

Per round5/README, on GPU 7 ([checks/chk2.json](results/checks/chk2.json)) and again in every timed run on all 40 slots: every chain row, ablation and FlyDSL call passes the strict FP32 probe (relative L2 0.00166, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), is bitwise deterministic over 20 launches and bitwise equal to the production `hipb_mm` output (`39411445ce65bf22`); the wrong-weight-scale control (scales rolled by one byte) fails for every row. Controls on the final kernel: rotated accumulators fail (relative L2 1.41) and a poisoned store fails (NaN). All hand-patched builds trap on any guard failure, so the passing runs took the fast path in every workgroup.

## Timing gate

GPU 6 at 0% GFX activity and 283 MB (297,766,912 B) VRAM before and after every run; `amd-smi process` sampled every 2 s during each run, with foreign VRAM 0 and foreign GFX time growth 0 in every run (idle foreign KFD contexts 0–1; [idle](results/idle)). FlyDSL tuned 4.644–4.649 µs in the final runs (max step between runs 0.1%). Power 600–617 W median in the final runs (1000 W cap), shader clock median 2186–2194 MHz.

## Files

- [patches/fast.py](patches/fast.py): fast-path emitter (all options in its docstring); [patches/chain.sh](patches/chain.sh): chain rows, ablations, controls, diagnostics; `b1.sh`–`b25.sh`: the exploration builds referenced by the runs; input `k/w2n4.s` = the generated [cfg/w2.yaml](cfg/w2.yaml) NTA4 kernel (`128bf49c…`, identical to round 7's M=4096 `w2n4.s`: the generated code is size-generic).
- Generation and capture: [patches/gen.sh](patches/gen.sh), [patches/mkcap.sh](patches/mkcap.sh), [patches/import_lib.py](patches/import_lib.py), [cfg/sweep.yaml](cfg/sweep.yaml), [cfg/w2.yaml](cfg/w2.yaml).
- Harness: [patches/paired.py](patches/paired.py) (s4096b's, tstamp records per 16-row wave), [patches/mk.py](patches/mk.py) (manifests; flags `w1`, `gNNN`, `fly`, `neg`, `diag`; `cap:NAME` generated captures), [patches/launch_bridge.py](patches/launch_bridge.py), [patches/timed.sh](patches/timed.sh), [patches/gate.py](patches/gate.py), [patches/idle.sh](patches/idle.sh), [patches/gated.sh](patches/gated.sh).
- Diagnostics: [patches/tstamp_asm.py](patches/tstamp_asm.py) (modes `ours6`, `ours7`, `ours8`, `flyw2` for FlyDSL's 2-wave kernel), [patches/fly_abl.py](patches/fly_abl.py), [patches/fly_dump.py](patches/fly_dump.py), [patches/att.sh](patches/att.sh), [patches/pmc.sh](patches/pmc.sh), [patches/pmc_all.sh](patches/pmc_all.sh), [patches/chainsum.py](patches/chainsum.py).
- Results: [results/runs](results/runs) (timing JSONs: base1, flyabl1, tune1, t1–t20, final-r1–r3 (an earlier final with activation tiles 4 ahead), final-r4–r6, t21–t25 start-up follow-up), [results/ts](results/ts), [results/checks](results/checks), [results/att](results/att), [results/pmc](results/pmc), [results/flyasm](results/flyasm) (FlyDSL tuned-config ISA dumped with `FLYDSL_DUMP_IR`).
