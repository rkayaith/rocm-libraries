# l128: M=25600 N=128 K=6144 — hand-written kernel beats FlyDSL's best config by 3.00 µs (MI350X)

PyTorch `Y[128,25600] = X[128,6144] · W[25600,6144]ᵀ` (T=128, H1=6144, H2=25600). hipBLASLt problem dimensions: M=25600 (weight rows, A), N=128 (tokens, B), K=6144. MXFP8 E4M3 with UE8M0 scales, BF16 output; the 157 MB weight stream comes from HBM every call.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 4 (PCI `0000:88:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-l128` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture; runner `patches/rt.py` (from round8/n512c).

## Answer

- Final kernel (hand-written assembly, one launch-specialized kernel emitted whole by [gen.py](patches/gen.py)): **39.60 µs against FlyDSL's best config 42.64 µs** (`t128x128x128_w1x4_nb4_sk1_bd2_nt`) on the same activation and preshuffled weight buffers: **−3.00 µs** (−2.86 to −3.29) in four repeated paired runs. Against FlyDSL's tuned config (the production AITER call, 42.92 µs): −3.36 µs (−3.23 to −3.62). hipbmm default: 46.24 µs.
- hipBLASLt's default already uses FlyDSL's decomposition (MT128x128x128, 4 waves along M = FlyDSL `w1x4`, 200 workgroups), so the gap was all kernel structure. The decisive steps: weights 2 K tiles ahead in registers (`prefetch-lookahead`, −17.6 against the 1-ahead base) and copying activations in whole 128-byte rows with FlyDSL's XOR-swizzled LDS layout (new name `whole-row-activation-copies`, −5.05).
- This shape is **power-bound** under back-to-back replay: every kernel here (ours, FlyDSL, hipBLASLt) runs at the 1000 W cap with the GFX clock at ~1.5–1.65 GHz. Unthrottled (eager thread trace at 2.12 GHz) our final kernel and FlyDSL `nb4` have the same wave lifetime (65.6k vs 65.2k cycles) and both K loops run at the weight-stream rate. Our 3 µs lead comes from spending less energy per call at the cap: per wave 81 VALU / 666 SALU / 912 LDS instructions against FlyDSL's 1998 / 1191 / 1272 (its byte-wise `ds_read_u8` scale reads and their address arithmetic).
- What is left is the energy of moving data: the weight stream alone (all MFMAs, LDS reads and activation copies removed) takes 29.6 µs at 968 W; the activation copies (L2 → LDS, 786 KB per workgroup) cost ~5–7.6 µs at the cap, the MFMAs ~4–5 µs, the LDS reads ~0.9 µs. Every reordering, lookahead, cache-policy and mapping variant tried on the final structure is within ±0.3 µs or worse (tried table). The one structural lever on the activation traffic, 256-row tiles (half the activation copies, 100 workgroups), is +10.6 µs.

## Chain (MI350X, paired)

asmlab graph replay through `rt.py` (n512c runner): 8 rotating weight slots (1.24 GB), 30 samples × 5 replays, 4 forward/reverse passes. All hipBLASLt-side rows read one shared X/SX and the same rotating W/SW slots (preshuffled `shuffle_weight(16,16)` copies for the hand-written rows); FlyDSL calls (`run_bmm_a8w8_mxfp8` with an explicit kernelName, and the production `_aiter_gemm` call) read the same X bytes and the same preshuffled W slot tensors (byte equality asserted), with their own 32×32 weight-scale tensors. Four repeated paired runs of all 11 variants ([chainb-1..4.json](results/)); µs is the median over runs, Δ the median of the per-run paired Δs (per-run values in parentheses). Gate PASS in every run (GPU 4 0 % activity and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run); power 997–999 W median, GFX clock median 1635–1654 MHz, MCLK 1900 MHz.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT128x128x128, `MIWaveTile` [2,8], `MIWaveGroup` [4,1], PGR2, NTA4 (non-temporal weights), StreamK grid 200 (solution 44834) | shipped library | 46.24 | |
| Hand-written kernel, base: [`preshuffle-to-registers`](#preshuffle-to-registers-and-specialized-prologue) + [`specialized-prologue`](#preshuffle-to-registers-and-specialized-prologue) (with `kernarg-preload-loads`); weights 1 K tile ahead, 2 activation stages, per-K256 scale loads, 8-byte output stores | hand-written assembly | 63.81 | +17.64 (+17.61, +17.25, +17.68, +17.71) |
| + [`prefetch-lookahead`](#prefetch-lookahead): FlyDSL's tuned depth, 5 activation stages (`nb5`), weights 2 K tiles ahead in 3 register buffers (`bd2`) | hand-written assembly | 46.14 | −17.58 (−18.10, −17.71, −17.39, −17.45) |
| + [`whole-line-output-store`](#whole-line-output-store): tile staged in LDS, every store instruction writes 4 whole 256-byte token rows | hand-written assembly | 45.99 | −0.24 (+0.39, +0.17, −0.65, −0.66) |
| + [`whole-row-activation-copies`](#whole-row-activation-copies) (new name): each activation LDS-DMA copies 8 whole 128-byte token rows (FlyDSL's A copy) into an XOR-swizzled row-major stage, instead of 16 tokens × 64 bytes | hand-written assembly | 40.88 | −5.05 (−5.11, −5.11, −5.00, −4.98) |
| + [`lds-read-prefetch`](#lds-read-prefetch): LDS reads of tile t+1 interleaved with the MFMAs of tile t (2 register sets), one barrier per K tile | hand-written assembly | 40.09 | −0.88 (−1.02, −0.84, −0.92, −0.67) |
| + [`scale-preload`](#scale-preload): both whole-K scale panels (48 KB) loaded into LDS once per workgroup | hand-written assembly | **39.60** | −0.46 (−0.18, −0.53, −0.38, −0.63) |
| FlyDSL tuned `t128x128x128_w1x4_nb5_sk1_bd2_nt` (production AITER call) | AITER `78f41670` | 42.92 | final − this: −3.36 (−3.23, −3.43, −3.62, −3.30) |
| FlyDSL best on MI350X: `…_nb4_sk1_bd2_nt` (`nb8` within 0.03) | AITER | 42.64 | final − this: −3.00 (−2.86, −3.02, −2.98, −3.29) |
| FlyDSL `…_nb8_sk1_bd2_nt` | AITER | 42.67 | −3.06 (−2.75, −2.97, −3.14, −3.34) |
| FlyDSL `…_nb5_sk1_bd2_nt_xcd` | AITER | 43.14 | −3.52 (−3.40, −3.61, −3.43, −3.64) |

`tuned-kernels` has no row: the TensileLite client run on this problem ([cfg/prod.yaml](base/prod.yaml), MT128x128 × DepthU 128/256 × NTA 4/0) found the production kernel fastest (45.0 µs; DepthU 256 45.4–45.5, NTA0 49.8–50.2, client on the dev GPU), so no existing-parameter kernel improves on the default.

The base row is slower than the shipped kernel because with weights only 1 K tile ahead every K tile waits for its weights (the generated kernel stages weights through a 2-deep LDS ring). Its purpose is to make each later step one change; the hand-written structure is all-or-nothing for `preshuffle-to-registers` and `specialized-prologue` (the kernel has no generic prologue or fallback path).

Order dependence: `scale-preload` measured +0.6 to +1.3 µs at the second position of an earlier chain order ([chain-1..4.json](results/), steps `prefetch-lookahead`, `scale-preload`, `whole-line-output-store`, `whole-row-activation-copies`, `lds-read-prefetch`: −17.9, +0.6, −1.0, −5.8, −0.4), and −0.46 at the end; on the final structure per-tile scales are +0.29 to +0.58 (tried table). The chain therefore places it last. In that order the final was 39.45–39.75 against FlyDSL tuned 43.02–43.47 and `nb4` 42.66–43.07.

## FlyDSL configs on MI350X (same buffers, [fly1.json](results/fly1.json), one paired run, every config passes the strict check)

| FlyDSL kernelName (`flydsl_bmm_mxfp8_mfma_` +) | µs |
|---|---:|
| production call (tuned `t128x128x128_w1x4_nb5_sk1_bd2_nt`) | 42.79 |
| `t128x128x128_w1x4_nb5_sk1_bd2_nt_xcd` | 42.63 |
| `t128x128x128_w1x4_nb8_sk1_bd2_nt` | 42.71 |
| `t128x128x128_w1x4_nb4_sk1_bd2_nt` | 42.91 |
| `t128x128x128_w1x4_nb6_sk1_bd2_nt` | 43.02 |
| `t128x128x128_w1x4_nb5_sk1_bd2_nt` (kernelName) | 43.11 |
| `t128x128x128_w1x4_nb3_sk1_bd2_nt` | 43.26 |
| `t128x128x128_w1x4_nb5_sk1_bd3_nt` | 43.57 |
| `t128x128x128_w1x4_nb7_sk1_bd2_nt` | 43.63 |
| `t128x128x256_w1x4_nb4_sk1_bd2_nt` | 44.23 |
| `t128x128x256_w1x4_nb3_sk1_bd2_nt` | 44.79 |
| `t128x128x256_w1x4_nb3_sk1_bd1_nt` | 45.33 |
| `t128x128x128_w1x4_nb5_sk1_bd2` (no `nt`) | 45.46 |
| `t128x128x128_w2x2_nb4_sk1` | 46.93 |
| `t128x128x128_w1x4_nb5_sk1_bd1_nt` | 47.11 |
| `t128x128x128_w1x4_nb5_sk2_bd2_nt` | 52.66 |
| `t128x64x128_w1x4_nb5_sk1_bd2_nt` | 54.61 |
| `t64x128x128_w1x4_nb5_sk1_bd2_nt` | 63.35 |
| `t64x128x256_w1x4_nb5_sk1_bd2_nt` | 64.58 |

`nb9` exceeds LDS (173 KB). The best configs (`_xcd`, `nb8`, `nb4`, tuned) lie within 0.5 µs and swap order between runs; in the chain runs `nb4` and `nb8` were best (42.64 / 42.67 medians), so the final Δ is given against `nb4`.

## Steps

All rows are emitted by [gen.py](patches/gen.py) from the production TensileLite kernel's descriptor, metadata and kernel-argument layout (base/prod.s (not committed; regenerate with base/prod.yaml), regenerated from develop `e20e1a01` TensileLite with the production parameters); its code is replaced entirely. [build_chain.sh](patches/build_chain.sh) builds every row and control. All `vmcnt` values come from an in-order simulation of each wave's VMEM issue sequence over the fully unrolled 48-tile K loop.

Kernel layout (all rows): workgroup = 128 weight rows × all 128 tokens, wave w owns weight rows 32w..32w+31 (FlyDSL `w1x4`), K tile 128 (48 tiles), 16 `v_mfma_scale_f32_16x16x128_f8f6f4` per wave per tile, first K tile with C = 0 (no accumulator zeroing). Weights come from the preshuffled (16,16) layout as 4 `buffer_load_dwordx4 … nt` per wave per tile (1 KB contiguous each). Activations go through an LDS ring by LDS-DMA (4 × 1 KB per wave per tile). Scales are read in hipBLASLt's shuffled 32×8 layout: one dword per lane per K256 block and 32-row group, byte selected with `op_sel`/`op_sel_hi`.

### `preshuffle-to-registers` and `specialized-prologue`

Weights straight from the preshuffled layout into registers (FlyDSL `bd`, [#L491](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L491)). The prologue is closed-form for this launch: tile = workgroup id (as FlyDSL's 2-D grid), SRDs and per-lane offsets computed directly, and the first weight K tiles issued from the preloaded kernel arguments before the kernel-argument wait (`kernarg-preload-loads`). The epilogue stores straight from the last K tile (`direct-epilogue-entry`). Launch-specific: M=25600, N=128, K=6144, 200 workgroups, ArgType 0, alpha 1, beta 0, no bias, scale vector or activation; no guards and no fallback. Two hazards found while bringing it up: `v_readfirstlane_b32` of a VGPR written by the previous VALU returned stale values (wave id read from `v0` instead, as round8/n2048b found), and an `m0` write directly before an LDS-DMA needs one wait state (`s_nop 0`, FlyDSL's ISA has the same).

### `prefetch-lookahead`

FlyDSL's tuned depth: 5 LDS stages for activations (4 tiles ahead of the reads), weights 2 K tiles ahead in 3 register buffers. −17.6 µs from 1 tile ahead / 2 stages. Deeper weight lookahead (3–6 tiles) is worse on the final structure (+0.2 to +1.0, tried table), as on FlyDSL (`bd3` +0.46).

### `whole-line-output-store`

FlyDSL `store_tile` ([#L970-L1009](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L970-L1009)): accumulators converted to BF16 and written into an LDS copy of the 128 × 128 tile (row = token, 272-byte pitch), one barrier, then every lane stores 8 × 16 bytes so each store instruction writes 4 whole 256-byte token rows. Replaces 16 `buffer_store_dwordx2` per lane (32-byte row segments per 4 lanes). −0.24 µs (two runs +0.39/+0.17, two −0.65/−0.66); at the FlyDSL-structure stage of the first exploration it was −1.14 (e1).

### `whole-row-activation-copies`

New name for FlyDSL's activation copy ([#L536-L545](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L536-L545), read side `load_a` [#L695-L702](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L695-L702)). Our first layout copied, per LDS-DMA instruction, 16 tokens × 64 bytes (lane l: token l%16, K bytes 16·(l/16), i.e. the MFMA operand order, so the LDS reads were 1 KB contiguous). Each instruction touched 16 half-used 128-byte lines and every activation line was fetched by two instructions. Now each instruction copies 8 whole 128-byte rows: lane l loads row l/8, 16-byte chunk (l%8) ⊕ (l/8), into a row-major LDS stage, and the reads address chunk c of token n at 128n + 16(c ⊕ n%8), which keeps them conflict-free. −5.05 µs. Thread trace before this step (f0 vs FlyDSL, eager): LDS-DMA issue stalls 20.9k cycles per wave against FlyDSL's 4.6k, and 25 % of the wave time waiting at barriers. This is the step that made the hand-written kernel faster than FlyDSL.

### `lds-read-prefetch`

LDS reads of tile t+1 (16 `ds_read_b128` into the other of two AGPR sets) interleaved two per MFMA with the 16 MFMAs of tile t, one barrier per K tile; weight loads and activation copies issued right after the barrier. FlyDSL issues all 16 reads (and 9 `ds_read_u8` scale reads) after the barrier and waits `lgkmcnt(0)` before its MFMAs (lines 637–733 of its final ISA, dumped with [fly_dump.py](patches/fly_dump.py)). −0.88 µs.

### `scale-preload`

FlyDSL's default ([#L952-L953](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L952-L953)): each wave copies its 32-row weight-scale group (6 KB) and one 32-token activation-scale group (6 KB) into LDS once (12 × 1 KB LDS-DMA per wave), read with one `ds_read_b32` (weights) and four (tokens) per K256 block. Ours reads dwords and selects bytes with `op_sel`; FlyDSL reads every scale byte with `ds_read_u8`. Replaces 5 global dword loads per wave per K256 block. −0.46 µs at the end of the chain (+0.6 to +1.3 at the second position, see above).

## Where the time goes

### Power cap

Each kernel run alone with its own repeat in a paired run ([p-*.json](results/)), so the telemetry belongs to one kernel. Diagnostics are the final structure with parts removed (wrong output, timed without validation; [gen.py](patches/gen.py) `DBG`):

| Variant (final structure) | µs | power median W | GFX clock median MHz |
|---|---:|---:|---:|
| final (`l52r`, same code as `c6-sp` up to equivalent setup instructions) | 39.43 | 996 | 1500 |
| no weight loads | 19.07 | 924 | 2196 |
| no activation copies | 32.04 | 998 | 1262 |
| no MFMAs (first and last K tile kept) | 35.35 | 997 | 2018 |
| no MFMAs, no LDS reads | 34.70 | 979 | 2191 |
| no MFMAs, no activation copies | 29.81 | 990 | 1898 |
| weights only (no MFMAs, LDS reads or activation copies) | 29.64 | 968 | 2194 |
| weights only, weights 6 tiles ahead | 29.28 | 961 | 2181 |
| weights only, without `nt` | 32.84 | 954 | 2193 |
| MFMAs and LDS reads only (no weight loads or activation copies) | 16.06 | 780 | 2197 |

The kernels that move the weights run at the cap, the weights-only stream already at 968 W. In one paired run with all diagnostics together (e4: final 39.82, no LDS reads 38.88, no activation copies 32.21, no weight loads 22.20, no MFMAs 34.80), each removed part saves time roughly in proportion to its energy. Unthrottled (eager thread trace, 2.12 GHz, [att/a-c6](results/att/a-c6), [att/a-nb4](results/att/a-nb4)) our final and FlyDSL `nb4` take the same time:

| per wave (median), eager, 2.12 GHz | final | FlyDSL `nb4` |
|---|---:|---:|
| start → first load, cycles | 120 | 760 |
| first load → first MFMA, cycles | 7132 | 5520 |
| first → last MFMA, cycles | 55972 | 56664 |
| last MFMA → end, cycles | 2006 | 2262 |
| wave lifetime, cycles | 65574 | 65216 |
| VALU / SALU / LDS instructions | 81 / 666 / 912 | 1998 / 1191 / 1272 |
| LDS-DMA issue stall / VALU / LDS issue cycles | 25957 / 456 / 4785 | 2899 / 11174 / 14042 |

Both K loops take ~1170 cycles per K tile, the rate of the weights-only stream (~530–550 ns per tile, 16 KB per CU, ~6 TB/s for 200 CUs). Our waves spend the tile stalled issuing LDS-DMA copies behind the memory pipeline; FlyDSL's spend it in VALU and LDS instructions (scale bytes, address arithmetic). Under replay at the cap the difference is energy: FlyDSL's extra ~1900 VALU, 500 SALU and 360 LDS instructions per wave (×800 waves) cost power, so its clock (and our lead) follows. In-kernel timestamps under graph replay of 64 back-to-back launches ([ts4.json](results/ts4.json), shorter run, below the steady cap): ours period 34.46 µs, wave lifetime p50 30.76 µs, first MFMA at 2.91 µs, last MFMA p50 29.87 µs, 1.68 µs from the last wave's end to the next kernel's first wave; FlyDSL tuned period 36.08 µs, lifetime 32.62 µs, gap 1.72 µs.

What is left is not closable within this decomposition: the weight stream alone takes 29.6 µs; the activation copies (786 KB from L2 to LDS per workgroup, fixed by the 128-row tile) and the MFMAs add their energy at the cap; the LDS reads cost ~0.9 µs. The reorderings and depths tried (below) change instruction placement, not energy, and measure within ±0.3 µs or worse. The one change that halves the activation traffic per FLOP, 256-row tiles, leaves half the CUs idle and is +10.6 µs.

## Tried, not kept (paired, same runs as the reference)

| Idea | Reference (µs) | Δ µs | Source |
|---|---|---:|---|
| FlyDSL-structure kernel with per-token-block `lgkmcnt` waits instead of one (FlyDSL waits once) | f0 45.88 | +0.09 | e1 |
| `lds-read-prefetch` before `whole-row-activation-copies` (S 4–7, D 2–3) | f0 45.88 | +0.23 to +0.69 | e1 |
| `load-spread`: weight loads and activation copies spread one per 1–2 MFMAs (orders W→B, B→W, W first + B spread, B first + W spread, 1 read per MFMA) | final structure 39.60 | +0.02 to +0.74 | e3 |
| Weights 4 / 5 / 6 K tiles ahead (5 stages); 7 stages with 4 / 6 ahead; 3 stages with 6 ahead | 39.48 | +0.69 / +0.74 / +0.92; +0.50 / +1.00; +0.99 | e5 |
| Weights 3 ahead, 6 stages / 7 stages with 2 ahead | 39.51 | +0.22 / +0.06 | e2 |
| 7 stages (`prefetch-lookahead` used once; FlyDSL `nb7` +0.5 on its side) | c6 39.75 / 39.61 | −0.13 / −0.09 | e11-1/2 |
| Weight loads without `nt` (weights 4 ahead, against the same kernel with `nt`) | 40.17 | +3.21 | e5 |
| Weight cache bits `nt sc0` / `nt sc1` / `nt sc0 sc1` / `sc0` / `sc1` | 39.60 | −0.02 / +0.06 / +0.11 / +3.51 / +3.35 | e9 |
| Activation copies `sc0` / `sc1` / `nt` | 39.70 | +0.04 / +0.29 / +4.83 | e10 |
| Non-temporal output stores (`output-store-hint`) | 39.70 | −0.03 | e10 |
| Per-K256 scale loads instead of `scale-preload` (D 2 / D 3 / 7 stages / 3 stages) | c6 39.75, 39.61 (e10: 39.70, +0.29 for D 2) | +0.52, +0.58 / +0.47, +0.50 / +0.21, +0.31 / +0.59, +0.58 | e10, e11 |
| Prologue order weights → activation stages → scale panels | 39.70 / c6 39.75, 39.61 | +0.27 / +0.24, +0.32 | e10, e11 |
| Weights of two K tiles issued together every other tile (4 KB per 16-row stream) | 39.63 | +0.46 | e7 |
| Tile maps: 25 consecutive tiles per XCD / s25600b's WGMXCC 2 map | 39.63 | −0.16 / +0.02 | e7 |
| 256-row tiles: 4 waves × 64 weight rows, 100 workgroups (half the activation copies and LDS reads per FLOP) | 39.44 | +10.6 to +11.1 (S 4–5, with/without `lds-read-prefetch`) | e8 |

## Validation

- Every chain row: strict probe (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms) on 4 slots, 20-launch bitwise determinism, bitwise equal to the production `hipb_mm` capture (`out bddd895ce942fa9e`) ([chain-check.json](results/chain-check.json)); also every tried variant (c1–c11). FlyDSL calls pass the strict check and are deterministic.
- Negative controls fail: kernel-side weight-scale bytes of the wrong K half (`NEG=1`, final and base row), rel L2 1.17 ([chain-neg.json](results/chain-neg.json)); data-side scales rotated by one byte for every chain row, rel L2 0.83 ([chain-negdata.json](results/chain-negdata.json)).
- Timing gate (relaxed, coordinator 2026-12-03): GPU 4 busy 0 % and VRAM at baseline before and after, `amd-smi` process sampling every 2 s with no foreign VRAM or GFX-time growth ([results/idle](results/idle)). Every timing and profiling run passed; idle foreign KFD contexts (0 VRAM) were present in some.

## Provenance and artifacts

- Base: base/prod.s (not committed; regenerate with base/prod.yaml) = develop `e20e1a01` TensileLite MT128x128x128 NTA4 PGR2 (round7/n2048 `tlsrc`/`tlbuild`, [cfg](base/prod.yaml)); it is the production solution's configuration (solution record [prod-sol.json](results/prod-sol.json)). Kernel hashes: [kernels/SHA256SUMS](kernels/SHA256SUMS) (final `c6-sp.s`).
- Scripts: [gen.py](patches/gen.py) (generator; options documented in its header), [build_chain.sh](patches/build_chain.sh), [rt.py](patches/rt.py) (n512c runner + `prod` spec, `RT_DIAG`, slots/passes, l128 tstamp layout), [timed.sh](patches/timed.sh)/[gated.sh](patches/gated.sh)/[gate.py](patches/gate.py)/[idle.sh](patches/idle.sh) (gate), [att.sh](patches/att.sh) and decoders, [tsfly.py](patches/tsfly.py) (FlyDSL timestamps), [fly_dump.py](patches/fly_dump.py), [chainsum.py](patches/chainsum.py), exploration batches b1–b11.
- Prototype commit: [`dceae011`](https://github.com/rkayaith/rocm-libraries/commit/dceae0111ba) "mxfp8-proto: l128" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/s25600/l128/`: generator, harness, results; no `.s`).
- Remote workspace: `/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/l128` (captures `results/cap/{hipbmm,flydsl}`, raw ATT).
