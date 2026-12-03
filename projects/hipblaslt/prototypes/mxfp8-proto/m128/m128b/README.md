# m128b: M=1152 N=128 K=5120 beats FlyDSL by 1.40 µs

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing GPU 4 (PCI 0000:88:00.0), development/validation GPU 7 (PCI 0000:f9:00.0). Software as round7/SETUP.md (rocm-libraries develop `e20e1a01` CI build, AITER `78f41670`, FlyDSL 0.4.0). Dimensions are hipBLASLt problem dimensions: M = H2 = 1152 (weight rows), N = T = 128 (tokens), K = H1 = 5120. PyTorch `Y[128, 1152] = X[128, 5120] @ W[1152, 5120].T`.

## Result

| M | N | K | Round-7 chain final (`xcd-grouping` row) | Round-8 final | FlyDSL tuned | Final Δ vs FlyDSL tuned | FlyDSL best variant | Final Δ vs FlyDSL best |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 128 | 5120 | 7.97 | **6.43** | 7.82 | −1.40 (−1.45 to −1.37) | 7.66 (`t64x64x256_w2x2_nb3_sk5`) | −1.24 (−1.29 to −1.22) |

µs medians of three repeated paired runs (chain-r1..3); Δ is the median (range) of the per-run paired Δs. FlyDSL's tuned config (`t64x64x256_w2x2_nb4_sk4`) is not its best on MI350X: `nb3_sk5` is 0.16 faster and `nb4_sk4_bd1` 0.10 faster, timed in the same runs on the same buffers (see FlyDSL ablation).

All kernels are hand-patched assembly. One builder, [patches/spec128.py](patches/spec128.py), inserts a launch-specialized fast path into the round-7 chain final `c128-x.s` (sha256 `f1625a15…`); [patches/build_chain.sh](patches/build_chain.sh) builds every row (hashes in [kernel-sha256sums.txt](kernel-sha256sums.txt)). The round-7 kernel stays as the fallback behind the guards.

## Build

Input: `c128-x.s`, the round-7 chain final, built by [../close128](../close128/README.md) (`chain.py <m64-base.s> <out> 3p2i`, then `c128_fastpro.py <out>/ek-p.s <out>/c128-x.s full+xcd`; sha256 in [input-sha256.txt](input-sha256.txt)). In the task container (`/workspace/kernels/m128/c128-x.s`), `patches/build_chain.sh` writes every chain row; `patches/mk.py` writes paired.py manifests (`label=p:<kernel>::<grid>`, `flydsl`, `fk:<label>=<FlyDSL kernelName suffix>`), `patches/paired.py <manifest> --mode check|time`.

## M=1152 N=128 K=5120 chain

Each row is applied on top of the previous one (three repeated paired runs, chain-r1..3; every row is bitwise equal to the round-7 final, sha `3c232e14…`, which FlyDSL's output also matches).

| Kernel | µs | Δ vs previous row µs |
|---|---:|---:|
| Round-7 chain final: `xcd-grouping` row (c128-x, grid 160) | 7.973 | |
| + [`specialized-prologue`, completed](#specialized-prologue-completed): full fast path (the round-7 row only skipped part of the generic prologue) | 7.291 | −0.682 (−0.684 to −0.661) |
| + [`partial-store-scope`](#partial-store-scope): plain partial stores, device-scope arrival atomic | 7.150 | −0.155 (−0.158 to −0.103) |
| + [`kernarg-preload-loads`](#kernarg-preload-loads): 2 weight K tiles before the kernel-argument wait | 7.142 | −0.036 (−0.044 to +0.003) |
| + [`entry-fill`](#entry-fill) (new): the whole 3-stage ring issued at entry, activations before the third weight tile | 6.920 | −0.233 (−0.267 to −0.143) |
| + [`prefetch-lookahead-3`](#prefetch-lookahead-3): FlyDSL's depth, 4 stages, 3 K tiles ahead, all 4 stages filled at entry | 6.782 | −0.137 (−0.173 to −0.072) |
| + [`scale-preload`](#scale-preload): whole-split scale panels loaded once into LDS | 6.780 | −0.021 (−0.023 to −0.001) |
| + [`staged-packed-sum`](#staged-packed-sum): FlyDSL's staged `vmcnt` + `v_pk_add_f32` reduction | 6.796 | +0.017 (+0.015 to +0.021) |
| + [`read-before-issue`](#read-before-issue): LDS reads of tile t before the refill loads (FlyDSL's step order) | 6.690 | −0.106 (−0.107 to −0.099) |
| + [`own-partial-in-registers`](#own-partial-in-registers) (new, beyond FlyDSL) | 6.614 | −0.072 (−0.077 to −0.072) |
| + [`weight-sharing-xcd-map`](#weight-sharing-xcd-map) (new; FlyDSL does the opposite): both token tiles of a weight block on one XCD, grid 192 | 6.529 | −0.089 (−0.090 to −0.073) |
| + [`wide-output-store`](#wide-output-store): 16-byte BF16 stores (lanes l and l^16 swap halves) | **6.426** | −0.115 (−0.143 to −0.084) |
| FlyDSL tuned `t64x64x256_w2x2_nb4_sk4` (production call) | 7.824 | |
| FlyDSL `t64x64x256_w2x2_nb4_sk4_bd1` (kernelName, same buffers) | 7.726 | |
| FlyDSL `t64x64x256_w2x2_nb3_sk5` (kernelName, same buffers) | 7.664 | |

`staged-packed-sum` is +0.02 here (three runs agree in sign); it is kept in the chain because it is FlyDSL's reduction and costs nothing measurable at this level (the final without it: +0.09 and −0.04 in two runs, sw10).

## Steps

### `specialized-prologue`, completed

Review finding: the round-7 `specialized-prologue` row (c128 `full` mode) was partial. Its fast prologue computes the tile and split and issues K tiles 0 and 1, then jumps into the generic ring hack; the loop keeps generic stage arithmetic, the tail runs the generic split-index loops (`label_EK_SIdx`/`label_EK_N`), reloads epilogue kernel arguments and checks guard chains, and the last arrival reaches the lean store through the generic post-loop code (tail-loop checks, `label_GSU` guards, scale loads). Thread trace of c128-x: post-MFMA 1119 ns per wave (median), with two `vmcnt(0)` waits of ~640 cycles each.

Change: a fast path at the kernarg-preload entry, guarded on the preloaded arguments (one GEMM, M = 1152, N = 128, batch 1, K = 5120, numWG 144) and, after the kernel-argument wait, on ItersPerTile 20, SKItersPerWG 5, skGrid 144, skTiles 36, uniform summation order off, beta 0, alpha ≠ 0, strides A/B = K, no scale-alpha vector, bias or activation. The tile and split come from the workgroup id in closed form (the round-7 XCD grouping), buffer descriptors and per-lane offsets are computed directly, the five K tiles run as straight-line code with exact `vmcnt` waits, the per-tile scales are spread over the four waves (16 lanes each; round 7 used 32 lanes of wave 0), and every epilogue address (partial slot, counter, reload base, D offsets) is computed in the prologue. The last MFMA is followed directly by the accumulator reads and the partial store. A failed late guard drains `vmcnt` and takes the untouched round-7 path; trap-on-fallback builds (`sp-trap`, `wd-trap`) pass, so the measured launches take the fast path. FlyDSL equivalent: compile-time tile/split map and no generic prologue ([bmm_a8w8_mxscale_gfx950.py#L413-L423](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L413-L423)); partial store straight after the K loop (#L1035-L1057).

### `partial-store-scope`

Plain partial stores, device-scope (`sc0`) arrival atomic, plain counter reset; reloads keep `sc0 sc1`. Correct because a tile's 4 splits share an XCD (round-7 grid 160). FlyDSL does the same (#L1045-L1072). On the round-7 generic path this row was +0.02 (not kept); on the fast path it is −0.16.

### `kernarg-preload-loads`

From round8/m32b (beyond FlyDSL): weight K tiles 0 and 1 are issued from the preloaded kernel arguments before the kernel-argument wait (the round-7 fast prologue issued tile 0 only). −0.04 here on its own; it is the prerequisite of the entry fill below.

### `entry-fill`

New step. At entry the chain issued tiles 0 and 1 only (tile 2 waited for tile 0's barrier). Here the whole 3-stage ring is issued at entry, in the order `A0,A1 | B0,S0,B1,S1,B2,S2,A2` (A = weights, B = activations, S = scales, `|` = kernel-argument wait). Loads retire in issue order (`vmcnt`), so the order matters: putting the third weight tile ahead of the activations (`A0,A1,A2 | ...`) is +0.1 to +0.2, and filling all stages tile by tile (`A0 | B0,S0,A1,B1,S1,A2,B2,S2`) +0.02 to +0.08 vs not filling (e2-r1, sw1). FlyDSL fills `num_buffers − 1` stages at entry, each stage A then B (#L954-L955).

### `prefetch-lookahead-3`

FlyDSL's prefetch depth: 4 LDS stages, K tiles issued 3 ahead (`nb4`, #L928-L963), with all 4 stages filled at entry (`A0,A1 | B0,S0,B1,S1,B2,S2,B3,S3,A2,A3`). The round-7 chain measured this depth +0.21 vs 2 ahead on the generic kernel; with the entry fill it is −0.14. With only 2 tiles filled at entry the 4-stage ring is +0.17 (e2-r1). A 5-stage ring (whole split in flight, scales straight to registers to fit 160 KB of LDS) is worse (+0.1 to +0.4, sw4: 10 extra scale loads per wave in the in-order queue).

### `scale-preload`

FlyDSL's default (#L952-L953): each split's weight and activation scale panels (2 rows × 1280 B per operand) are loaded once into LDS, 80 16-byte chunks per wave, read with a per-tile offset. −0.02.

### `staged-packed-sum`

Refinement of `parallel-reload` (FlyDSL #L1073-L1094; ISA `s_waitcnt vmcnt(3..0)` + `v_pk_add_f32`): the last arrival adds each partial as it lands with packed adds, in split order. The leading `0 + p0` only normalizes −0, which the final `+ 0.0` also does, so the output stays bitwise equal. +0.02 here.

### `read-before-issue`

FlyDSL's step order (#L939-L948): after the tile barrier, the LDS reads of tile t are issued before the refill loads of tile t + 3. Ours issued the refill first (round-7 ring). −0.11.

### `own-partial-in-registers`

New, beyond FlyDSL. Every split still stores its partial (it does not know it is last), but the last arrival keeps its own partial in registers and reloads only the other 3 splits (12 KB per wave instead of 16 KB); the sum stays in split order (one code path per own split index). FlyDSL reloads all splits (#L1077-L1088). −0.07.

### `weight-sharing-xcd-map`

New. A weight block (64 rows) is used by two token tiles. The round-7 grid put 5 tiles per XCD, so 4 of the 18 weight blocks had their two token tiles on different XCDs; FlyDSL's split-K grid (tile = pid // 32 × 8 + pid % 8, #L415) puts every weight block's two token tiles on different XCDs (tile 2j and 2j + 1 differ in pid % 8), so every weight block is read twice past L2. Here XCD x gets weight blocks x, x + 8 (and x + 16 for x < 2), both token tiles and all 4 splits of each: grid 192 (24 slots per XCD, ≤ 32 CUs per XCD), idle slots exit. −0.09.

### `wide-output-store`

The last arrival stores BF16 output with 16-byte stores: lane groups g = lane / 16 hold rows 4g..4g+3 of two 16-row blocks; lanes l and l ^ 16 swap halves (`ds_bpermute_b32`) so each lane holds 8 consecutive rows, giving 64 contiguous bytes per column per wave (2 `buffer_store_dwordx4` instead of 4 `buffer_store_dwordx2`). −0.12. FlyDSL instead stages the 64×64 tile in LDS and stores whole 128-byte lines (`store_tile`, #L970-L1009), which needs a workgroup-level arrival; that is +0.08 here (below).

## FlyDSL ablation (M=1152 N=128 K=5120, GPU 4, flyabl-r2; three FlyDSL configs repeated in chain-r1..3 on the same buffers)

| FlyDSL kernelName (`flydsl_bmm_mxfp8_mfma_` + ) | µs |
|---|---:|
| production call (tuned `t64x64x256_w2x2_nb4_sk4`) | 7.806 |
| `t64x64x256_w2x2_nb4_sk4_bd1` | 7.641 |
| `t64x64x256_w2x2_nb3_sk5` | 7.660 |
| `t64x64x128_w2x2_nb4_sk4` | 7.738 |
| `t64x64x256_w2x2_nb4_sk4_bd2` | 7.754 |
| `t64x64x256_w2x2_nb4_sk4` | 7.789 |
| `t64x64x256_w2x2_nb4_sk5` | 7.806 |
| `t64x64x256_w2x2_nb4_sk5_bd1_nt` | 7.848 |
| `t64x64x256_w2x2_nb3_sk4` | 7.883 |
| `t64x64x256_w2x2_nb4_sk4_sps` | 7.916 |
| `t64x64x256_w2x2_nb4_sk4_bd1_nt` | 8.227 |
| `t64x32x256_w2x2_nb4_sk2` | 8.227 |
| `t32x64x256_w2x2_nb4_sk2` | 8.240 |
| `t64x64x256_w2x2_nb4_sk4_bd2_nt` | 8.308 |
| `t128x64x128_w2x2_nb4_sk8` | 9.902 |
| `t64x64x256_w2x2_nb4_sk2` | 9.928 |

In the chain runs (same buffers as our kernels): tuned 7.824, `bd1` 7.726, `nb3_sk5` 7.664.

## Remaining time

Thread trace (per wave, median ns, one shader engine; results/att/wd and results/att/fly):

| Phase | Final (wd) | FlyDSL tuned |
|---|---:|---:|
| wave start → first load | 132 | 646 |
| first load → first MFMA (tile 0 data) | 2173 | 2818 |
| first → last MFMA | 1262 | 1842 |
| last MFMA → wave end | 728 | 632 |
| last wave end (from first wave start) | 5462 | 7142 |

Tail detail (cycles per wave): ours partial-store drain `vmcnt(0)` 276, arrival atomic round trip 671; FlyDSL store drain 291, arrival barrier 631 (includes thread 0's atomic), 169.

Diagnostics on the final kernel (wrong results, not validated; two paired runs each, dx-r1/r2 and dx3-r1/r2, final 6.38-6.43):

| Variant | µs | Δ vs final |
|---|---:|---:|
| MFMAs only in the last K tile | 6.28-6.38 | −0.00 to −0.11 |
| no MFMAs | 6.19 | −0.20 |
| no activation loads | 5.87-5.92 | −0.5 |
| no weight loads | 5.48-5.51 | −0.9 |
| no split-K epilogue (end after the last MFMA) | 4.35-4.36 | −2.0 |
| partial stores only, then end | 5.11 | −1.3 |
| partial stores only, write-through (`sc1`) | 4.88-4.90 | |
| every split writes the output directly (no partials, no arrival) | 5.28-5.29 | −1.1 |
| partials + arrival + output, no reload | 6.04-6.06 | −0.37 |

What is left is the split-K epilogue (≈ 2.0 µs: partial stores 0.75, arrival atomic and output 0.93, reload and sum 0.38) and memory latency before tile 0 (≈ 2.2 µs per wave), not compute (no MFMAs: −0.2). Part of the partial-store cost is the end-of-kernel L2 write-back of the 2.3 MB of dirty partials (write-through partials make the store-only kernel 0.23 faster), but write-through partials cost more on the critical path in the full kernel (+0.1, below). FlyDSL has the same epilogue structure (its post-MFMA phase is 632 vs our 728 ns per wave); our lead comes from the prologue, tile-0 latency and loop.

## Tried without gain (paired Δ vs the same kernel without the change)

| Idea | Δ µs | Reason |
|---|---:|---|
| FlyDSL's workgroup arrival (barrier, one atomic per workgroup, LDS flag) with wide stores | +0.02 to +0.03 | two barriers and an LDS round trip on the critical path; per-wave counters need neither |
| FlyDSL's LDS-staged whole-line output (`store_tile`, needs workgroup arrival) | +0.08 | same arrival cost plus an LDS round trip and a barrier; 64-byte wide stores already cover half lines |
| 5-way split K (4 K tiles per split, grid 200, whole split in a 4-stage ring) | +0.02 to +0.14 | more partials and arrivals; per-CU load volume is not the limit (FlyDSL's own `nb4_sk5` is ±0 vs its `sk4`) |
| Designated reducer (beyond FlyDSL): split 3 polls the counter instead of an atomic round trip; others signal without return and exit | +1.4 | polling loads to the counter line; with system-scope polls also stale reads until write-back (+1.6); with L1-cached polls (`sc0`) the kernel hangs |
| Scales straight to registers, 5-stage ring (whole split in flight) | +0.1 to +0.4 | 10 extra dword loads per wave in the in-order queue |
| 4-stage ring with only 2 tiles filled at entry | +0.17 | (FlyDSL depth without the entry fill) |
| Weights first in the entry fill (`A0,A1,A2 \| ...`, 3 weight tiles before the wait) | +0.1 to +0.2 | in-order `vmcnt`: activations of tile 0 wait behind HBM weight loads |
| Weight tile 1 after the kernel-argument wait (`A0 \| P,B0,A1,...`) or weight tile 2 before activation tile 3 on the final | +0.13 to +0.31 | tile 1's weights come from HBM later |
| Partial stores `nt` / `sc1` / `nt sc1` | +0.09 to +0.11 / +0.09 to +0.15 / +0.63 to +0.68 | longer store acknowledgement before the arrival atomic |
| Partial reloads `sc1` | +0.05 to +0.07 | |
| Final BF16 stores plain / `sc1`, `sc0 sc1`, `nt sc0 sc1` | −0.09 to +0.02 / +0.06 to +0.21 | |
| Interleave the last tile's partial stores with its MFMAs | −0.11 to +0.04 | within noise (MFMA tail is ~60 cycles) |
| Refill activations before weights | ±0.01 | |

Not tried, with the reason:

- BF16 or FP16 partial sums would halve partial stores, write-back and reloads (the decomposition bounds this at ~0.4-0.5 µs) but round the partial sums before the reduction: different numerics from FlyDSL and hipBLASLt (FP32 partials), so not an equivalent optimization.
- A 4×1 wave layout with weights straight to registers (FlyDSL's `bd1`, −0.10 for FlyDSL): MFMA work is off the critical path (−0.2 with no MFMAs at all), each wave's output columns would shrink to 32-byte segments, and loads through registers use the same per-CU load path; with the 2×2 layout each weight block would be loaded twice.
- 14-dword kernarg preload (activation address before the kernel-argument wait): round8/m32b measured +0.00 to +0.15; here activation-first fills are worse.

## Validation

Per round5/README: every accepted kernel passes the strict FP32 probe on all 72 (timing) or 4 (check) rotating weight slots, is bitwise deterministic over 20 launches, and fails the rolled-weight-scale negative control (results/check-chain.json and the check-sw*.json files). Every chain row is bitwise equal to the round-7 final c128-x (sha `3c232e14…`). Trap-on-fallback builds (`sp-trap`, `wd-trap`) pass, so the fast path is taken; wrong-token-tile builds (`sp-neg`, `wd-neg`: activations of the other token tile) fail (rel L2 1.45). The FlyDSL kernelName variants pass the same checks on the same buffers.

Paired timing: [patches/paired.py](patches/paired.py) (round7/remeasure harness, m32b extensions, plus FlyDSL kernelName variants) with the unmodified asmlab graph timer: X and SX shared, preshuffled W and compact SW shared with FlyDSL, 72 rotating weight slots (≥ 400 MiB), forward/reverse passes. Power 590 W median (1000 W cap), sclk 2193-2195 MHz.

Timing gate: GPU 4 at 0% busy and baseline 283 MiB VRAM before and after every run; `amd-smi process` sampled every 2 s during each run with owner uid and container cgroup; any foreign VRAM or GFX-time growth discards the run ([patches/gate.py](patches/gate.py), [patches/timed.sh](patches/timed.sh)). Every run reported here has GATE PASS (results/idle/*-gate.txt; foreign contexts 0-1, foreign VRAM 0, foreign GFX ns growth 0), and FlyDSL stayed within 2% of its previous paired median in every run (7.78-7.89).

## Files

- patches/spec128.py: fast-path builder (options in its docstring); patches/build_chain.sh: all chain rows; sweep*.sh: the experiments; patches/mk.py: manifests; patches/paired.py: validation/timing; patches/chain_table.py: chain medians and paired Δs; patches/dbg128.py: sub-block mismatch map; patches/fly_abl.py: FlyDSL kernelName ablation; patches/att.sh, att_*.py: thread-trace tools; patches/gate.py, timed.sh, gated.sh, idle.sh: GPU 4 gate.
- kernel-sha256sums.txt and input-sha256.txt: chain kernels and their input (no `.s` committed).
- results/: timing JSONs (chain-r1..3, sw*-r*, dx-r*, dx3-r*, flyabl-r2), checks, results/att/*/ thread-trace summaries, results/isa/fly128.dis, results/idle/ gate records, results/manifests/.
