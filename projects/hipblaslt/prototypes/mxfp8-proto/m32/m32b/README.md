# m32b: M=1152 N=32 K=5120 and M=1792 N=32 K=5120 beat FlyDSL

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing GPU 4 (PCI 0000:88:00.0), development/validation GPU 7 (PCI 0000:f9:00.0). Software as round7/SETUP.md (rocm-libraries develop `e20e1a01` CI build, AITER `78f41670`, FlyDSL 0.4.0). Dimensions are hipBLASLt problem dimensions: M = H2 (weight rows), N = T (tokens), K = H1. PyTorch `Y[32, M] = X[32, 5120] @ W[M, 5120].T`.

## Result

| M | N | K | Round-7 final (preshuffle-to-registers) | Round-8 final | FlyDSL (tuned) | Final Δ vs FlyDSL |
|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 32 | 5120 | 6.02 | **4.51** | 5.59 | −1.08 (−1.08 to −1.08) |
| 1792 | 32 | 5120 | 6.27 | **5.05** | 6.08 | −1.03 (−1.03 to −1.02) |

µs medians of three repeated paired runs; Δ is the median (range) of the per-run paired Δs. FlyDSL's own 5-way split (`t32x32x256_w2x2_nb4_sk5_nt_xcd`) is faster than its tuned config at M=1152 (5.47-5.48 vs 5.58-5.60, see FlyDSL ablation); the final kernel is −0.96 µs against that too.

All kernels are hand-patched assembly: one builder, [patches/spec.py](patches/spec.py), inserts a launch-specialized fast path into the round-7 chain final `kernels/m32/dtv4.s` (sha256 `d61a1e55…`); [patches/build_chain.sh](patches/build_chain.sh) builds every row (hashes in kernels/m32b/SHA256SUMS). The generic kernel stays as the fallback behind the guards.

## M=1152 N=32 K=5120 chain

Each row is applied on top of the previous one (three repeated paired runs, chain1152-r1..3 and s5f-r1..3).

| Kernel | µs | Δ vs previous row µs |
|---|---:|---:|
| Round-7 chain final: `preshuffle-to-registers` (dtv4) | 6.020 | |
| + [`specialized-prologue`](#specialized-prologue) | 5.398 | −0.618 (−0.638 to −0.613) |
| + [`kernarg-preload-loads`](#kernarg-preload-loads) (new, beyond FlyDSL) | 5.113 | −0.274 (−0.290 to −0.273) |
| + [`partial-store-scope`](#partial-store-scope): FlyDSL's split-K grid (all splits of a tile on one XCD, 36 tiles padded to 40, grid 160), plain partial stores, device-scope arrival atomic | 4.791 | −0.322 (−0.349 to −0.311) |
| + [`parallel-reload`](#parallel-reload-staged-packed-sum): FlyDSL's staged packed sum | 4.684 | −0.107 (−0.108 to −0.107) |
| + [`scale-preload`](#scale-preload) | 4.653 | −0.025 (−0.036 to +0.028) |
| + [`five-way-split-k`](#five-way-split-k) (new): K split 5 ways, 4 K tiles per workgroup, grid 200 | **4.513** | −0.142 (−0.170 to −0.135), from the s5f runs (prs 4.655 → s5ds 4.513) |
| FlyDSL `t32x32x256_w2x2_nb5_sk4_nt_xcd` | 5.601 / 5.590 | |

Every row through scale-preload is bitwise equal to the round-7 final (sha `e2b1b24c…`, which FlyDSL's output also matches); the five-way split sums five partials instead of four, so its output differs (deterministic, strict check passes).

## M=1792 N=32 K=5120 chain

Same kernels, launched with grid 224 (56 tiles × 4; 56 is a multiple of 8, so FlyDSL's grid needs no padding). Three repeated paired runs (chain1792-r1..3).

| Kernel | µs | Δ vs previous row µs |
|---|---:|---:|
| Round-7 chain final (dtv4) | 6.266 | |
| + `specialized-prologue` | 5.650 | −0.615 (−0.624 to −0.613) |
| + `kernarg-preload-loads` | 5.460 | −0.196 (−0.203 to −0.177) |
| + `partial-store-scope` (FlyDSL split-K grid, plain partial stores) | 5.185 | −0.275 (−0.277 to −0.264) |
| + `parallel-reload` staged packed sum | 5.078 | −0.105 (−0.110 to −0.097) |
| + `scale-preload` | **5.052** | −0.025 (−0.037 to −0.016) |
| FlyDSL `t32x32x256_w2x2_nb4_sk4_nt_xcd` | 6.080 | |

At M=1792 the round-7 XCD-grouped 224-workgroup mapping already keeps all four splits of a tile on one XCD (28 workgroups per XCD), so plain partial stores also validate on it: pssL 5.200 / prL 5.087 / prsL 5.051, the same as on FlyDSL's grid (l1792-r1..3). The FlyDSL grid without plain stores costs +0.08 here (+0.077 to +0.095) and −0.013 at M=1152. The five-way split does not apply at M=1792: 280 workgroups exceed the 256 CUs (5.73 µs).

## Steps

### `specialized-prologue`

Review finding: the round-7 chain's `early-partial-store` and `lean-epilogue` were under-implemented. Thread trace of dtv4: from the last MFMA to the first partial store took ~700 cycles per wave (FlyDSL: 60), spent in the generic split-index loops (`label_TE_SIdx`/`label_TE_N`, ~400 cycles), acc reads and branches; the last arrival then reloaded epilogue kernel arguments (s_load + 142-cycle wait) and ran guard chains before its store. The prologue took 1840 cycles to the first load (FlyDSL 1466).

Change: a fast path at the kernarg-preload entry (code offset 0x100), guarded on the preloaded arguments (one GEMM, N = 32, batch 1, K = 5120, M % 32 = 0, numWG = M/32 × 4 (or FlyDSL's padded grid), numWG % 8 = 0) and, after the kernel-argument wait, on ItersPerTile 20, SKItersPerWG 5, skGrid, skTiles, uniform summation order off, beta 0, alpha ≠ 0, strides A/B = K, no scale-alpha vector, bias or activation. The tile and split come from the workgroup id in closed form (the round-7 XCD grouping), buffer descriptors and per-lane offsets are computed directly, the five K tiles run as straight-line code with exact `vmcnt` waits, and every epilogue address (partial slot, counter, reload base, D offsets, partner lane for the 16-byte stores) is computed in the prologue. The last MFMA is followed directly by the accumulator reads and the partial store. A failed late guard drains `vmcnt` and takes the untouched generic path; a trap-on-fallback build (`pr-trap`, `s5d-trap`) passes, so the measured launches take the fast path. FlyDSL equivalent: compile-time tile/split map and no generic prologue ([bmm_a8w8_mxscale_gfx950.py#L410-L433](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L410-L433)); partial store straight after the K loop (#L1036-L1057).

### `kernarg-preload-loads`

New, beyond FlyDSL (FlyDSL's kernel waits for its `s_load` kernel arguments first, ~650 cycles). The kernel already has kernarg preloading (11 dwords: sizes and the A = weight address). The first two weight K tiles are issued from the preloaded arguments before the kernel-argument wait (first global load ~250 cycles after wave start vs ~1450 for FlyDSL), then the three activation/scale stages and the third weight tile. Fill-order sweep (pairs at M=1152): 2 weight tiles before the wait is best; 3 +0.06 (chain runs), 4 +0.22 vs 3, 1 or activation-interleaved orders +0.03 to +0.07. The loads queue in issue order at the TA and `vmcnt` retires in order, so extra weight tiles ahead of the activation loads delay tile 0.

### `partial-store-scope`

Round-7 [`partial-store-scope`](https://github.com/rkayaith/rocm-libraries/tree/rkayaith/mxfp8-proto/projects/hipblaslt/prototypes/mxfp8-proto) was not applied at N=32 because the 144-workgroup XCD grouping splits 4 of the 36 tiles across two XCDs (18 workgroups per XCD). Here the split-K grid is FlyDSL's (`pid % 8` = XCD for all splits of a tile; tile = pid // 32 × 8 + pid % 8, split = pid // 8 % 4; tiles padded to a multiple of 8, idle pids exit; [#L413-L423](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L413-L423)), the partial stores are plain and the arrival atomic is device scope (`sc0`), as FlyDSL (#L489, #L1045-L1072); the last split still reloads with `sc0 sc1`. Thread trace: store → `vmcnt(0)` 556 → 280 cycles (FlyDSL 284). Plain stores on the 144-workgroup grid fail validation (rel L2 0.29, nondeterministic), as expected.

### `parallel-reload` (staged packed sum)

The last arrival summed after one `vmcnt(0)` with 64 scalar `v_add_f32`. Now it adds each partial as it lands (`vmcnt(8)`, `vmcnt(4)`, `vmcnt(0)`) with `v_pk_add_f32`, in the same split order, as FlyDSL does (#L1072-L1094, ISA: `s_waitcnt vmcnt(3..0)` + `v_pk_add_f32`). The leading `0 + p0` is dropped: it only normalizes −0, which the final `+ 0.0` also does, so the output stays bitwise equal. Reloading with `sc0` only or storing the BF16 output without `nt`: ±0.02, not kept.

### `scale-preload`

FlyDSL's default: each split's weight and activation scale panels (5 K tiles × 256 B per operand) are loaded once into LDS (4 LDS-DMA loads instead of 10), read with a per-tile offset. Kept in stage 0's unused weight region (weights go to registers) with a compact 8 KB activation ring. −0.03 at both sizes (range crosses zero at M=1152), as in round 7 (±0.05 on the 1-wave kernel).

### `five-way-split-k`

New step (FlyDSL's tuned M=1152 config splits K 4 ways). With 4 K tiles per split, 40 padded tiles × 5 = 200 workgroups use more CUs and shorten each workgroup's serial K stream; fill order W0,W1 | B0,B1,W2,B2,W3. −0.14 at M=1152. FlyDSL ablation: FlyDSL's own sk5 configs are also faster than its tuned sk4 here (below).

## FlyDSL ablation (M=1152 N=32 K=5120, GPU 4, two runs, flyabl-r1/r2)

| FlyDSL kernelName | µs |
|---|---:|
| production call (tuned `t32x32x256_w2x2_nb5_sk4_nt_xcd`) | 5.601 / 5.611 |
| `t32x32x256_w2x2_nb5_sk4_nt_xcd` via kernel_name | 5.579 / 5.579 |
| `t32x32x256_w2x2_nb4_sk5_nt_xcd` | 5.469 / 5.483 |
| `t32x32x256_w2x2_nb5_sk5_nt_xcd` | 5.466 / 5.476 |
| `t32x32x256_w2x2_nb4_sk5_xcd` (no nt) | 5.634 / 5.664 |

## Remaining time (thread trace, final kernels vs FlyDSL, M=1152)

Per wave, median cycles from wave start (2.19 GHz), att/f-s5ds, att/f-prs and att/f-flydsl:

| Event | Final (s5ds) | prs (4 splits) | FlyDSL tuned |
|---|---:|---:|---:|
| first global load | 320 | 304 | 1442 |
| K tile 0 landed | ~3600 | 3188 | 4184 |
| last MFMA | ~5300 | ~5500 | ~6200 |
| partial store drained | +284 | +280 | +280 |
| arrival atomic | 516 | 552 | 1022 (incl. barrier) |
| non-last end | 6488 | 6924 | 8152 |
| last-arrival end | 8508 | 8416 | 9026 |
| last wave end (ns) | 4124 | 3959 | 4629 |

What is left is memory time and fixed latencies:

- Before the first MFMA (~3300 cycles after the first load): weight data from HBM; the waves stall issuing loads (TA backpressure, 814 cycles on one activation LDS-DMA load) and then wait. Diagnostics (wrong results, not validated): weights only with all 5 tiles issued at entry 4.40 µs, weights only with the chain's schedule 4.58, the real kernel 4.76 (q1 run t5d), so with activations free and all weights requested at once the 4-split kernel could at most reach ~4.4.
- K loop (~550 cycles per K tile): paced by data arrival, not compute. Diagnostic: dropping 32 of the 40 MFMAs (only the last tile's) gives 4.80 vs 4.76; dropping the per-tile WAR `s_nop`s ±0.01.
- Tail: partial-store drain and the arrival atomic are at FlyDSL's level or below; the last arrival's reload wait (172-248 cycles) and the final store drain at `s_endpgm` (~450) are memory latencies.

## Tried without gain (paired Δ vs the same kernel without the change)

| Idea | Δ µs | Reason |
|---|---:|---|
| All 5 weight tiles before the kernarg wait (5 register buffers), vs 3 | +0.32 | activation loads queue behind 40 weight loads (in-order `vmcnt`) |
| 4 weight tiles before the kernarg wait, vs 3 | +0.22 | same |
| Loader wave: a second wave loads W3/W4 (and B3/B4) into LDS at entry so the whole split is in flight (2 waves, 2 barriers) | +0.40 to +0.50 | tile 0 lands ~500 cycles later: more early HBM traffic delays it; extra idle waves alone: −0.04 to −0.05 |
| 14-dword kernarg preload (activation address at entry), activation loads before the kernarg wait | +0.00 to +0.15 | the activations are L2 hits; issuing them first delays the weights |
| FlyDSL's padded grid alone (no plain stores) | −0.01 (M=1152), +0.08 (M=1792) | only matters as the prerequisite of plain stores |
| Reload with `sc0` only / BF16 stores without `nt` | ±0.02 | |
| Drop per-tile WAR `s_nop 7` pairs | +0.01 | |

### 4 waves (FlyDSL's w2x2 layout)

Not rebuilt. The evidence says the extra waves would not pay: the MFMA chain is off the critical path (only-last-tile diagnostic +0.04), extra waves themselves are free (idle-wave diagnostic), and the one thing more waves buy, more loads in flight per CU, made the kernel slower when tested directly (loader wave +0.40 to +0.50). FlyDSL's own w2x2 kernel, which has all 4 stages in flight from the start, reaches tile 0's data 600-1000 cycles later than the final kernels. Its weights also go through LDS (w2x2 shares each weight block between two waves), which our register-loaded 1-wave path avoids.

## Validation

Per round5/README: every accepted kernel passes the strict FP32 probe on all 72 (timing) or 4 (check) rotating weight slots, is bitwise deterministic over 20 launches, and fails the rolled-weight-scale negative control (results/check-chain1152.json, check-chain1792.json, check-s5f.json, check-l1792.json). Rows through scale-preload are bitwise equal to the round-7 final (sha `e2b1b24c…`). Trap-on-fallback builds (`pr-trap`, `s5d-trap`) pass at both sizes, so the fast path is taken. Plain partial stores on the straddling 144-workgroup grid fail (rel L2 0.29, nondeterministic), as expected.

Paired timing: [patches/paired.py](patches/paired.py) (round7/remeasure harness + `once` and diagnostic modes) with the unmodified asmlab graph timer: X and SX shared, preshuffled W and compact SW shared with FlyDSL's replayed kernel, 72 rotating weight slots (≥ 400 MiB), forward/reverse passes. Power 510-560 W median (1000 W cap), sclk 2187-2193 MHz.

Timing gate: until 02:41Z GPU 4 was idle (0% busy, 283 MiB VRAM, no KFD processes). From 02:41Z a foreign user's tox tests held idle KFD contexts on GPUs 4-7; timing then followed the coordinator's relaxed gate: GPU 4 busy 0% and VRAM at baseline before and after each run, `amd-smi process` sampled every 2 s during the run with owner uid and container cgroup, and any foreign VRAM or GFX-time growth discards the run ([patches/gate.py](patches/gate.py), [patches/timed.sh](patches/timed.sh)). Every run reported here has GATE PASS (results/idle/*-gate.txt; foreign contexts 0-1, foreign VRAM 0, foreign GFX ns growth 0), and FlyDSL stayed within 2% of its previous paired median in every run (5.585-5.627 at M=1152, 6.077-6.091 at M=1792).

## Files

- patches/spec.py: fast-path builder (options documented in its docstring); patches/build_chain.sh: all chain rows; patches/mk.py: manifests; patches/paired.py: validation/timing/once; patches/att.sh, att_*.py: thread-trace tools; patches/fly_abl.py: FlyDSL kernel_name ablations; patches/gate.py, timed.sh, gated.sh, idle.sh: GPU 4 gate.
- kernels/m32/dtv4.s: input (round-7 chain final); kernels/m32b/*.s with SHA256SUMS.
- results/: timing JSONs (chain1152-r*, chain1792-r*, s5f-r*, l1792-r*, flyabl-r*), checks, results/att/*/ thread-trace summaries, results/idle/ gate records.

## Rebuild

Input: `kernels/m32/dtv4.s`, the round-7 M=1152 N=32 K=5120 chain final, built with `m32/chain.py` (DU256 ladder) and `preshuffle-to-registers/patch_dtv32.py <lean-p.s> dtv4.s r4` from this branch; its sha256 is in input-sha256.txt. `patches/build_chain.sh` (run from a directory with `kernels/m32/dtv4.s` next to `patches/`) writes every row to `kernels/m32b/`; kernel-sha256sums.txt lists the measured kernels. No `.s` files are committed.
