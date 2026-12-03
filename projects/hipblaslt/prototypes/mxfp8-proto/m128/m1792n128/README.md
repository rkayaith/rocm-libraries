# m1792n128: M=1792 N=128 K=5120, 6.18 µs vs FlyDSL best 8.19 µs (−2.01)

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs), timing and profiling on physical GPU 6 (PCI `0000:e8:00.0`), checks on shared dev GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128` (round7 env image `df83b293…`): hipBLASLt develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0. Dimensions are hipBLASLt problem dimensions: M = H2 = 1792 (weight rows), N = T = 128 (tokens), K = H1 = 5120. PyTorch `Y[128, 1792] = X[128, 5120] @ W[1792, 5120].T`.

## Result

| Kernel | µs (median of 12 runs) | Final − kernel µs, median (range) |
|---|---:|---:|
| hipbmm default (production StreamK MT64x64x256, grid 112) | 19.08 | −12.90 (6 runs) |
| coverage's best of ours before this study (m1792n512 `gen64.py`, 56 workgroups of 64x64, whole K) | 13.40 | −7.22 (6 runs) |
| **Final `pq`** (hand-patched assembly) | **6.18** | |
| FlyDSL best: `t64x64x256_w1x4_nb4_sk4_bd1_nt` (best of 79 names in three sweeps) | 8.19 | **−2.008 (−2.039 to −1.992)** |
| FlyDSL `…_bd1_nt_xcd` | 8.18 | −1.999 (−2.036 to −1.993, 6 runs) |
| FlyDSL `t64x64x256_w2x2_nb4_sk4_nt` (coverage's FlyDSL best) | 8.53 | −2.351 (−2.389 to −2.322, 9 runs) |
| FlyDSL tuned (production call, `t64x64x256_w2x2_nb4_sk4`) | 8.97 | −2.787 (−2.856 to −2.718) |

Δ = median (range) of the per-run paired differences. Twelve gated paired runs in four compositions (`full`: all chain rows, LOO rows, FlyDSL; `rev`: same set in reverse order; `sub`: final, 3 chain rows, 2 FlyDSL; `loo`: final, pair-map chain, LOO, diagnostics), three each ([patches/chainsum.py](patches/chainsum.py) over `results/{full,rev,sub,loo}-r*.json`). The final's output (sha `f913cf24…`) is bitwise equal to FlyDSL's `nb4_sk4` outputs (`bd1_nt`, `bd2_nt`, w2x2 `nt`, 128-K-stage `nt`); it differs from hipbmm default (2-way StreamK, different summation).

## What the kernel is

The round-8 m128c design (M=1152 N=128 K=5120, 5.52 vs FlyDSL 7.75) did not run at M=1792 because its builder hard-coded M=1152 (36 tiles, guards, grid, slot count). [patches/spec1792.py](patches/spec1792.py) is m128c's `spec128.py` with M a parameter (`--m`): tile count 2·M/64, numWG/skGrid guards 4·tiles, skTiles guard, linear XCD map with ceil(tiles/8) tiles per XCD, pair-map block bound M/64; with `--m 1152` and the m128c final options it reproduces m128c `pq.s` byte for byte (sha `3847caee…`, checked by every build). Like m128c it is a launch-guarded fast path inserted at the kernel-argument-preload entry of the round-7 `c128-x.s` kernel (generated TensileLite MT64x64x256 4-wave kernel, round-7 chain); the generated code stays as the fallback.

At M=1792: 56 output tiles of 64 weight rows × 64 tokens (28 weight blocks × 2 token tiles), each split 4 ways in K (5 K tiles of 256 per split, FlyDSL's `sk4` decomposition), 224 workgroups (one per CU, 140 KB LDS), 7 tiles = 28 workgroups per XCD. The m128b loop (preshuffled weights through a 4-stage LDS ring filled at entry, 2 weight tiles before the kernel-argument wait, whole-split scale panels, FlyDSL's read-then-refill order) and the m128c split-K epilogue (data-flag split exchange through the zero-invariant StreamK flags buffer) are unchanged.

## Chain at M=1792 N=128 K=5120

| Kernel | µs | Δ vs previous row µs |
|---|---:|---:|
| hipbmm default | 19.08 | |
| m1792n512 `gen64.py` (coverage, previous best of ours) | 13.40 | −5.69 (−5.74 to −5.61) |
| m128b final design (last-arrival split-K, pair map: both token tiles of a weight block on one XCD, grid 256) | 7.06 | −6.38 (−6.43 to −6.28) |
| + [`data-flag-split-exchange`](../m128c/README.md#data-flag-split-exchange) (beyond FlyDSL; 4 splits, pair map) | 6.50 | −0.59 (−0.64 to −0.59) |
| + `plain-output-stores` | 6.30 | −0.19 (−0.20 to −0.18) |
| + `epilogue-addresses-in-prologue` | 6.32 | +0.00 (−0.03 to +0.01) |
| + `pipelined-polls` (`s_sleep 3`) | 6.36 | +0.05 (+0.04 to +0.11) |
| + [`balanced-xcd-map`](#balanced-xcd-map) (new): 7 consecutive tiles per XCD, grid 224 (**final**) | **6.18** | −0.17 (−0.23 to −0.12) |

The two small tail steps are ±0 / +0.05 on top of the pair map but help with the balanced map (leave-one-out below); the leave-one-out at the final is the per-step value.

### Leave-one-out at the final (same runs)

| Final without | µs | Δ vs final µs |
|---|---:|---:|
| `data-flag-split-exchange` (m128b last-arrival reduction, plain output, balanced map) | 7.14 | +0.96 (+0.91 to +1.02) |
| `plain-output-stores` (`nt` BF16 stores) | 6.39 | +0.21 (+0.20 to +0.22) |
| `balanced-xcd-map` (m128c's pair map, grid 256) | 6.36 | +0.17 (+0.12 to +0.23) |
| `pipelined-polls` (one poll batch) | 6.22 | +0.04 (+0.03 to +0.05) |
| `s_sleep 3` between the two poll batches | 6.22 | +0.04 (+0.03 to +0.04) |
| `epilogue-addresses-in-prologue` | 6.21 | +0.03 (+0.03 to +0.03) |

m128c's `split-k-5` does not apply: 5 splits need 56 × 5 = 280 co-resident workgroups (one per CU) but the GPU has 256 CUs, and per XCD 7 × 5 = 35 > 32 CUs; the data-flag exchange requires all splits of a tile resident on one XCD.

### `balanced-xcd-map`

New step. m128c places both token tiles of a weight block on one XCD (pair map, from m128b's `weight-sharing-xcd-map`). At M=1152 that is 18 blocks: 2-3 blocks = 20-30 workgroups per XCD. At M=1792 the 28 blocks give 4 blocks (32 workgroups, every CU) on XCDs 0-3 and 3 blocks (24) on XCDs 4-7. The balanced map gives every XCD 7 consecutive tiles (28 workgroups); 24 of the 28 blocks still have both token tiles on one XCD, 4 blocks are shared by two XCDs. With the last-arrival reduction the pair map was slightly better (wd 7.13 vs wdpm 7.06); with the data-flag exchange the balanced map wins by 0.17, consistent with the loop being bound per XCD (below). FlyDSL launches 224 workgroups in its 2-D order (no XCD placement); its `xcd` variant is ±0.

## Where the 6.18 µs go

Diagnostics on the final (wrong results by construction, timed in the three `loo` runs, paired against the final):

| Variant | µs | Δ vs final µs |
|---|---:|---:|
| final | 6.18 | |
| end after the last MFMA (no split-K epilogue) | 4.87 | −1.31 |
| encoded partial stores, then end | 5.67 | −0.51 |
| same with write-through (`sc1`) partial stores (no dirty lines at kernel end) | 5.41 | −0.77 |
| partial stores + own-group output, no exchange | 5.86 | −0.33 |
| no slot reset (stale data accepted) | 6.13 | −0.06 |
| no weight loads | 5.25 | −0.94 |
| no activation loads | 5.43 | −0.75 |

So the 6.18 µs split into:

- **Loop and launch, 4.87 µs.** Thread trace of the final ([results/att/pq](results/att/pq)): last wave end 5.53 µs after the first wave start, so ≈0.65 µs of the kernel time is outside the waves (dispatch, end-of-kernel write-back, inter-kernel gap). Per wave (median): start → first load 127 ns, first load → first MFMA 2853 ns, MFMA span 1265 ns (5 K tiles), last MFMA → end 1004 ns. In the loop every `vmcnt` wait is ~4 cycles: the waves spend 40% of their time stalled *issuing* LDS-DMA loads (4274 stall cycles per wave), i.e. the loop is bound by the rate at which a CU can take in its 160 KB (80 KB weights + 80 KB activations per split), not by a dependency. Counters (eager, `results/pmc/lin`): TCP → L2 read latency 613 cycles on average, TCP pending-request stalls during most of the loop, L2 hit rate 67%, 19.1 MB read from memory per launch (weights 9.2 MB, activations once per XCD 5.2 MB, weight scales, the boundary blocks read by two XCDs, and the first poll of each slot). Removing all weight loads saves 0.94, all activation loads 0.75; making every weight load an L2 hit (each XCD reading one weight block, `samewx`, one run) saves only 0.26: the limit is L2 → CU ingest per XCD, not HBM.
- **Split-K epilogue, 1.31 µs.** Encoded partial stores 0.80 (of which ≈0.26 is the end-of-kernel write-back of the 2.75 MB of dirty slot lines: write-through stores remove it in the store-only diagnostic but make readers see the data later, +1.16 in the full kernel), own-group output 0.19, exchange 0.33 (waiting for the slowest peer and one reload round trip; the slot reset 0.06 of it). Reducer tail from the thread trace (cycles after the last MFMA, median of 92 reducer waves, [fpoll.txt](results/att/pq/fpoll.txt)): first partial store 398, first poll 604, first poll returns 1250, success 1426 (median 2 batches, max 4), output store 1756, wave end 2202.

FlyDSL best (`bd1_nt`, [results/att/fbest](results/att/fbest)): last wave end 6807 ns (ours 5528); per wave prologue 662 ns (kernel-argument wait before any load), first data 1526, MFMA span 2262, post-MFMA 680.

## Tried without gain (paired Δ vs the same kernel without the change, one or two gated runs each, full rotation)

| Idea | Δ µs | Reason / note |
|---|---:|---|
| 32 idle CUs as L2-prefetch workgroups (grid 256; 4 per XCD load the XCD's weight K tiles 4,3,2 into L2 ahead of the compute workgroups; beyond FlyDSL) | +0.15 to +0.61 (6 variants: tile orders, `nt`/plain, with activations) | more L2 requests per XCD slow the compute workgroups' loads |
| Pair map (32 workgroups on XCDs 0-3, every CU of those XCDs) | +0.17 (LOO) | same: more ingest on one XCD's L2 |
| Weights straight to VGPRs instead of the LDS ring (diagnostic: same loads to registers, `areg`) | +0.12 | not the LDS-DMA path: register loads hit the same ingest limit (FlyDSL's `bd` gains 0.33 over its own w2x2, from 8.53 to 8.19, but its w2x2 is 2.35 slower than ours) |
| Activations to VGPRs (diagnostic) | +0.04 | |
| Weight loads without `nt` / activation loads `nt` | +0.36 / +2.39 | `nt` on the streamed weights matters; `nt` on the shared activations defeats L2 sharing |
| `sc0`, `sc1`, `sc0 sc1` on weight or activation loads | ±0.01 | |
| Issue orders: A/B interleaved, one weight tile before the kernel-argument wait, scale panel after B, 3 weight tiles before the wait | +0.06 to +0.37 | B0-B3 right after the panel, then A2, A3 is best |
| Slot "touch" (load the reduced group's slots into L2 at K tile 0/2/3/4 or after the loop) | +0.02 to +0.26 | the first poll's L2 miss is not on the critical path |
| `nt` partial stores, `nt` slot reset | ±0.01 | |
| Write-through partial stores (`sc1`, also with `sc0`/`sc1` reloads, `sc0 sc1` stores) | +1.16 | |
| Reloads with `sc0` only (L1 allowed) | fails | stale L1 data (strict probe and determinism fail): the TCP-bypassing polls are required |
| `s_sleep` 1 or 6 between poll batches | ±0.01 | |

### The 32 idle CUs (4 per XCD)

- 5 splits for every tile: 280 workgroups > 256 co-resident (35 > 32 per XCD); not possible with a spin-waiting exchange.
- Tile-aligned mixed splits that fill 32 CUs per XCD (4 tiles × 5 splits + 3 tiles × 4 splits): the 4-split tiles still run 5 K tiles each, so the critical path is unchanged, and per-XCD exchange traffic grows. Not built.
- An uneven 4.57-way split (Stream-K over 128-K units: 280 units per XCD over 32 CUs, 9 or 8 units each instead of 10): per-CU loop bytes −10% (144 KB instead of 160 KB), but per-XCD loop traffic is unchanged (every tile's 64 rows and 64 tokens × K are read once per contributing CU regardless of the split count: tiles × (64 + 64) × K = 4.59 MB per XCD), and the per-XCD exchange traffic grows from 0.69 MB to ≈0.82 MB (2 × (contributors − 1) × 16 KB per tile, plus two partials for every workgroup that straddles two tiles). The measurements say the loop is limited per XCD (pair map with 32 workgroups on an XCD +0.17, prefetch workgroups on the idle CUs +0.15 to +0.61, HBM-free weights only −0.26), so the expected gain is at most the per-CU part (≈0.2 µs optimistic) and probably none. Not built: it needs a DepthU-128 loop and a variable-contributor exchange (new kernel).
- Larger tiles to cut per-XCD loop traffic (64 rows × 128 tokens or 128 × 64 with 8 splits): loop traffic per XCD 3.44 MB instead of 4.59 MB, but exchange traffic 1.6-1.9 MB instead of 0.69 MB (the 32 KB tile partials, 7 of 8 splits store and reload); total per-XCD L2 traffic about equal. Not built.

## Validation (final `pq` and every chain/LOO row)

- Strict FP32 probe on all slots (relative L2 1.66e-3, no element beyond the bound), 20-run determinism, 300-launch bitwise stress cycling over the slots (0 mismatches vs the kernel's own first output; the output is bitwise equal to FlyDSL's, not to hipbmm default) — [results/chk-chain.json](results/chk-chain.json). Every timing run repeats the strict and determinism check (`check` in each JSON).
- Negative controls: rolled weight scales fail for every row and FlyDSL (relative L2 0.83 / 1.17, [results/neg-chain.json](results/neg-chain.json)); the wrong-token-tile build `pq-neg` fails (relative L2 1.45, [results/chk-pqneg.json](results/chk-pqneg.json)).
- Fast path taken by every workgroup: `pq-trap` / `wd-trap` (`s_trap` on the generic fallback) pass.
- m128c's exchange tests, ported into rt.py ([patches/xtest.py](patches/xtest.py), `RT_XTEST=1`): flags buffer all zero after the launches; alternating-input test (real and rolled weight scales in consecutive launches: each input's outputs identical, real-input outputs strict-pass); NaN-input test (weight-scale bytes 0xFF/0xFE: 4096 NaN outputs, identical over launches and over all 4-split rows); NaN-injection build (`pq-inj`, split 1 stores partial bits 0xFFFFFFFF in lane 5): exactly the expected 672 NaN outputs (56 tiles × 4 waves × 3 groups), all others bitwise equal, 0.04 ms per launch (no spin); the no-reset build fails the alternating test (16 different outputs in 16 launches), so the test detects stale reads.
- Co-residency and placement (`pq-hw`, `--hwid`, 8 launches isolated and back to back): every tile's 4 splits on one XCC, 224 workgroups on 224 distinct CUs, 28 per XCC, all splits of every tile started before any split exited.
- Out-of-bounds reads: guard buffers ending (and starting) exactly at an unmapped range for X, SX, W and SW, full rotation, on GPU 6: no fault, output unchanged ([patches/guard.sh](patches/guard.sh), results/guard).
- gfx950 hazards: `hazfix.py` (M0 → LDS-DMA, 132 sites) and `hazscan.py fix` (all rules, mostly in the generated fallback code) on every kernel; `hazscan.py scan` reports 0 sites for all chain, LOO, diagnostic and validation builds.
- Limitations as m128c (co-residency and same-XCD placement must be checked before selecting the kernel, the 8 MB per-handle flags buffer is shared across streams, 3.5 MB of it used at offset 64 KB; poll limit 200000).

## Method

Harness: round8/hazsweep `rt.py` (coverage runner plus the guard probe), production capture of the shape, every hand-patched kernel launched with the production kernel arguments rewritten by `launch_bridge` (StreamK fields `sk=1792/128/5120/64/64/256/0/224`, numWG 224, grid 224 or 256). `RT_XROT=1`: every one of the 42 slots has its own X, SX, W and SW copy (406 MiB per variant rotation, more than the 256 MB MALL). FlyDSL calls read the same X and preshuffled W bytes (asserted), with FlyDSL's own compact weight scales. Graph timer: 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Gate per run ([patches/timed.sh](patches/timed.sh)): GPU 6 at 0% and baseline VRAM before and after, `amd-smi process` sampled every 2 s (foreign idle KFD contexts allowed per the relaxed gate, no foreign VRAM or GFX time); every run reported here PASS, FlyDSL tuned within 2% of the median (8.90-9.04). Power 695 W median (1000 W cap), sclk 2.19 GHz.

FlyDSL sweeps (`results/fsw1.json`, `fsw2.json`, `fsw3.json`; names in `specs/flynames*.txt`): 79 kernel names around the tuned config (`nb`, `sk`, `bd`, `nt`, `xcd`, `sps`, wave layouts `w2x2`/`w1x4`/`w4x1`, 128- and 256-K stages, 32/64/128 tile sizes); 18 rejected by FlyDSL (bad tile, LDS overflow, `b_ahead`). Best: `t64x64x256_w1x4_nb4_sk4_bd1_nt` 8.19 (weights to registers 1 tile ahead, 4 waves along weight rows), then its `xcd` variant 8.18-8.20, `t64x64x128_w1x4_nb6/7/8_sk4_bd2_nt` 8.28; `sk5`, `sk8`, `sk2` and 128-row tiles 10.3-12.1.

## Files

- patches/spec1792.py (builder; new options here: `--m`, `--abits`, `--bbits`, `--pf*`, `--touch`, diagnostics `areg`, `breg`, `samew`, `samewx`), patches/build_chain.sh (chain, LOO, diagnostics, validation builds, hazard fixing, m128c regression), patches/build.sh and sweep1.sh … sweep7.sh (experiments), patches/rt.py (+ `RT_XTEST`, FlyDSL output hashes), patches/xtest.py, patches/chainsum.py, patches/att.sh + att_*.py (thread trace), patches/pmc.sh + pmc_sum.py (counters), patches/timed.sh, gate.py, idle.sh (GPU 6 gate), patches/guard.sh, hazfix.py, hazscan.py.
- specs/: launch specs of every run; kernels are not committed (built from round-7 `c128-x.s`, hashes in kernels/chain/SHA256SUMS on the host).
- results/: paired runs (`full-r*`, `rev-r*`, `sub-r*`, `loo-r*`), sweeps (`s1a` … `s7a`, `fsw1-3`), checks (`chk-chain`, `neg-chain`, `chk-pqneg`), thread-trace summaries (results/att/{pq,lin,fb,fbest}), counters (results/pmc/{lin,fw}), gate records (results/idle).
