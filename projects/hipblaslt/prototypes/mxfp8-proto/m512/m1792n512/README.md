# m1792n512: M=1792 N=512 K=5120 — hand-written kernel 3.65 µs faster than FlyDSL's best config (MI350X)

PyTorch `Y[512,1792] = X[512,5120] · W[1792,5120]ᵀ` (T=512, H1=5120, H2=1792), MXFP8 E4M3 with UE8M0 scales (32x32 weight blocks, 1x32 activation blocks), BF16 output. hipBLASLt problem dimensions: M=1792 (weight rows, A, preshuffled `shuffle_weight(16,16)` straight to registers), N=512 (tokens, B), K=5120.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 4 (PCI `0000:88:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n512` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture; runner [rt.py](patches/rt.py) (l128/n512c runner).

## Answer

- Final kernel (hand-written assembly, one launch-specialized kernel emitted whole by [gen64.py](patches/gen64.py)): **11.91 µs against FlyDSL's best config 15.56–15.59 µs** on the same activation and preshuffled weight buffers: **−3.65 µs** (−3.58 to −3.74) vs FlyDSL tuned `t64x64x256_w1x4_nb6_sk1_bd2` (the production AITER call, which is also FlyDSL's best on MI350X: `nb5` / `nb7` are within 0.04 µs), in four repeated paired runs. hipbmm default: 24.70 µs (−12.79).
- The FlyDSL structure reproduced on hipBLASLt's side (same 64x64 tile, `nb6` / `bd2` depth, FlyDSL's grid order) runs 15.84 µs, 0.28 µs from FlyDSL. Everything below FlyDSL comes from four steps, three of them beyond FlyDSL: a per-XCD 2-D tile grouping (−2.36; FlyDSL's grid order streams every weight tile on every XCD), LDS reads of the next tile under the current MFMAs (−0.33), spreading the LDS reads, copies and weight refill between the MFMAs (−0.60), plus epilogue and scale-read details (−0.29 whole-line stores, −0.14 `nt` stores, −0.13 aligned scale reads).
- What is left (graph-replay timeline): ~2.0 µs fill to the first MFMA (W(0)/W(1) of all 224 workgroups from HBM, 6-stage activation fill), 8.3 µs K loop (0.41 µs per K tile), 0.5 µs epilogue plus 0.4 µs workgroup end spread, 1.24 µs between one kernel's last wave and the next kernel's first wave (same for every kernel). In the loop the waves wait at the per-tile barrier (3.5k cycles per wave) and for data (2.7k), the rest is LDS read and memory issue; removing the barrier is slower (+0.25), deeper rings and earlier weights are flat or slower. The one remaining structural lever is the 32 idle CUs (224 tiles on 256 CUs): diagnostics bound a Stream-K split at about −0.7 µs before its fix-up cost, at the power cap (details below); not built.

## What had to change versus M=1152 N=512 K=5120 (round8/n512c)

| | M=1152 (n512c) | M=1792 (this study) |
|---|---|---|
| Tile | MT64x48 (FlyDSL `t48x64`), 198 workgroups | 64x64 (FlyDSL `t64x64`), 224 workgroups. MT64x48 would be 308 workgroups on 256 CUs with one workgroup per CU (FlyDSL's own `t48x64` here: 19.09–21.52 µs) |
| Builders | route512 patches on the generated MT64x48 kernel + `emit512.py` loop; launch hard-coded (198 WGs, 18x11 tiles, WGM 6 / WGMXCC 8, line asserts) | do not carry over; new whole-kernel generator `gen64.py` (l128 approach: descriptor and kernel-argument layout from the TensileLite UserArgs kernel, identical argument layout to this shape's production kernel) with n512c's loop design |
| XCD map | WGM 6 / WGMXCC 8 kernel arguments (−1.13 at the time) | 2-D blocks per XCD, 7 weight tiles x 4 token tiles: −2.36. 3.5 x 8 (every weight tile on one XCD) is 0.35 µs slower: activation reuse matters as much as weight reuse |
| Ring depth | 10 stages, weights 3 ahead (−0.88) | 6 stages, weights 2 ahead (FlyDSL's `nb6` / `bd2`); with the load spread S3–S7 are within 0.07 µs, weights 3 ahead +0.39 |
| `load-spread` | no gain (+0.08 to +0.29) | −0.60: LDS reads of tile t+1 interleaved from the first MFMA, then the copies, the weight refill last |
| `copy-issue-order` | copies first (−0.08) | subsumed in the spread order; without the spread all orders within ±0.1 |
| `nontemporal-weights` | not used | hurts with the 7x4 map (+0.73): each weight tile is read by 2 XCDs and the second read hits MALL only without `nt` |
| Scale reads | byte+1 LDS read for odd waves (route512) | aligned read + shift (−0.13): the byte+1 read costs `SQ_LDS_UNALIGNED_STALL` (555k per call → 0) |

## Chain (MI350X, paired)

asmlab graph replay through `rt.py`: 48 rotating weight slots (433 MiB, 48 distinct W/SW pointers per variant), 30 samples × 5 replays, 4 forward/reverse passes. All hipBLASLt-side rows read one shared X/SX and the same rotating W/SW slots (preshuffled copies for the hand-written rows); FlyDSL calls (`run_bmm_a8w8_mxfp8` with an explicit kernelName, and the production `_aiter_gemm` call) read the same X bytes and the same preshuffled W slot tensors (byte equality asserted), with their own 32x32 weight-scale tensors. Four repeated paired runs ([chain1..4.json](results/); runs 2 and 4 in reversed row order). µs = median over runs; Δ = median of the per-run paired Δs vs the previous row (per-run values in parentheses). Gate PASS in every run (GPU 4 at 0 % and baseline VRAM before and after, no foreign VRAM or GFX activity during; [idle/](results/idle)); power median 939–945 W (max 1005 W, 1000 W cap), shader clock median 2193–2194 MHz.

| Row | Change | Kind | µs | Δ µs |
|---|---|---|---:|---:|
| hipbmm default | Origami pick MT64x64x256, `MIWaveTile` [2,2], WG 32x8, grid 224, no K split | shipped library | 24.70 | |
| `c1-hw` | Hand-written base: [`preshuffle-to-registers`](#preshuffle-to-registers-specialized-prologue-whole-row-activation-copies) + [`specialized-prologue`](#preshuffle-to-registers-specialized-prologue-whole-row-activation-copies) (with `kernarg-preload-loads`) + `whole-row-activation-copies`; FlyDSL's 64x64 tile and grid order; 2 activation stages, weights 1 ahead, per-tile scale loads to registers, LDS reads after the barrier, 8-byte output stores | hand-written assembly | 20.06 | −4.64 (−4.60, −4.63, −4.65, −4.64) |
| `c2-pla` | [`prefetch-lookahead`](#prefetch-lookahead-c2): 6 activation stages, weights 2 ahead (FlyDSL `nb6` / `bd2`) | hand-written | 15.84 | −4.23 (−4.25, −4.22, −4.20, −4.24) |
| `c3-xcd` | [`xcd-grouping`](#xcd-grouping-c3): XCD x runs weight tiles 7(x mod 4)..+6 x token tiles 4(x div 4)..+3 | hand-written | 13.49 | −2.36 (−2.35, −2.36, −2.37, −2.31) |
| `c4-lrp` | [`lds-read-prefetch`](#lds-read-prefetch-c4): LDS reads of tile t+1 during tile t into a second register set | hand-written | 13.15 | −0.33 (−0.33, −0.34, −0.33, −0.35) |
| `c5-sp` | [`scale-preload`](#scale-preload-c5): both whole-K scale panels (2 x 10 KB) into LDS once | hand-written | 13.12 | −0.03 (−0.06, −0.02, −0.04, −0.02) |
| `c6-wl` | [`whole-line-output-store`](#whole-line-output-store-c6): tile staged in LDS, 16-byte chunks of whole 128-byte token rows | hand-written | 12.83 | −0.29 (−0.28, −0.29, −0.29, −0.29) |
| `c7-ls` | [`load-spread`](#load-spread-c7): LDS reads of t+1, then the activation copies, then the weight refill spread evenly between the tile's 8 MFMAs | hand-written | 12.22 | −0.60 (−0.61, −0.60, −0.59, −0.62) |
| `c8-nt` | [`output-store-hint`](#output-store-hint-c8): `nt` output stores | hand-written | 12.08 | −0.14 (−0.13, −0.16, −0.14, −0.14) |
| `c9-et` | [`epilogue-trim`](#epilogue-trim-c9): store addresses under the last MFMAs, one `s_nop 15` instead of two | hand-written | 12.04 | −0.03 (−0.05, −0.02, −0.05, −0.01) |
| `c10-asr` | [`aligned-scale-reads`](#aligned-scale-reads-c10) (new): aligned weight-scale `ds_read_b32`, odd waves shift by 8 bits | hand-written | **11.91** | −0.13 (−0.12, −0.14, −0.13, −0.13) |
| FlyDSL tuned `t64x64x256_w1x4_nb6_sk1_bd2` (production AITER call; FlyDSL's best on MI350X) | | AITER `78f41670` | 15.56 | final − this: −3.65 (−3.64, −3.66, −3.74, −3.58) |
| FlyDSL `…_nb5_sk1_bd2` | | AITER | 15.59 | −3.68 (−3.68, −3.71, −3.67, −3.62) |
| FlyDSL `…_nb7_sk1_bd2` | | AITER | 15.57 | −3.66 (−3.65, −3.67, −3.69, −3.60) |

Every row is bitwise equal to the production `hipb_mm` output (`out_sha256 8c2769fc…`: no K split, same K order) ([chain-check.json](results/chain-check.json)).

`tuned-kernels` has no row: no TensileLite client sweep was run for this shape; the production kernel (MT64x64x256) already has FlyDSL's tile.

Order dependence, leave-one-out from the final kernel (two paired runs, [loo1/2](results/host/), µs added when the step is removed): weights 1 ahead / 2 stages +5.73, FlyDSL grid order +2.83, `whole-line-output-store` +1.32, `lds-read-prefetch` +0.77, `load-spread` +0.67, `scale-preload` +0.38, `output-store-hint` +0.13, `aligned-scale-reads` +0.13, `epilogue-trim` +0.03. `scale-preload` and the whole-line store are worth more at the end than at their chain position (−0.03 / −0.29).

## FlyDSL configurations on MI350X (same buffers, [base1.json](results/base1.json), every config passes the strict check)

| FlyDSL kernelName (`flydsl_bmm_mxfp8_mfma_` +) | µs |
|---|---:|
| production call (tuned `t64x64x256_w1x4_nb6_sk1_bd2`) | 15.59 |
| `t64x64x256_w1x4_nb7_sk1_bd2` | 15.63 |
| `t64x64x256_w1x4_nb5_sk1_bd2` | 15.66 |
| `t64x64x256_w1x4_nb4_sk1_bd2` | 15.70 |
| `t64x64x256_w1x4_nb6_sk1_bd2_xcd` | 15.76 |
| `t64x64x256_w1x4_nb8_sk1_bd2` / `nb9` | 15.79 / 15.79 (`nb10`: LDS overflow) |
| `t64x64x256_w1x4_nb8_sk1_bd2_xcd` | 15.95 |
| `t64x64x256_w1x4_nb6_sk1_bd3` | 16.00 |
| `t64x64x256_w4x2_nb4_sk1_xcd` | 16.04 |
| `t64x64x512_w1x4_nb3_sk1_bd2` | 16.60 |
| `t64x64x256_w1x4_nb6_sk1_bd2_sps` | 16.63 |
| `t64x64x256_w1x4_nb6_sk1_bd1` | 17.47 |
| `t48x64x256_w1x4_nb5_sk1_bd2_xcd` (308 workgroups) | 19.09 |
| `t64x128x256_w1x4_nb4_sk1_bd2` | 19.66 |
| `t32x64x256_w1x4_nb5_sk1_bd2_xcd` | 19.76 |
| `t128x64x256_w1x4_nb4_sk1_bd2` | 20.91 |
| `t48x64x256_w1x4_nb9_sk1_bd2_xcd` | 21.52 |

## Steps

All rows come from [gen64.py](patches/gen64.py) (options in its docstring), built by [build_chain.sh](patches/build_chain.sh); kernel hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS). The kernel is emitted whole: 256-byte compatibility entry, closed-form prologue, fully unrolled 20-tile K loop (every `vmcnt` from an in-order simulation of the wave's VMEM issue sequence), epilogue. Launch-specific: grid 224, M=1792 N=512 K=5120, ArgType 0, beta 0, no bias / scale vector / activation; alpha is read at run time. FlyDSL ISA for comparison: [fly-t64x64-nb6.s](results/flyasm/fly-t64x64-nb6.s) (dumped with `FLYDSL_DEBUG_DUMP_ASM`; loop `.LBB0_1`, 3 K tiles per iteration).

### `preshuffle-to-registers`, `specialized-prologue`, `whole-row-activation-copies` (c1)

- Decomposition as FlyDSL `t64x64x256_w1x4`: workgroup = 64 weight rows x 64 tokens, wave w owns weight rows 16w..16w+15 and all 64 tokens, 8 MFMA 16x16x128 per wave per K tile (2 K halves x 4 token blocks).
- Weights: FlyDSL's `shuffle_weight(16,16)` layout loaded straight to registers, 4 KB per wave per K tile in 4 `dwordx4` loads ([bmm_a8w8_mxscale_gfx950.py#L785-L823](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L785-L823)); FlyDSL's ISA issues the same 4 loads per wave per tile.
- Activations: 4 LDS-DMA `dwordx4` per wave per K tile, each copying 4 whole 256-byte token rows into a row-major stage with 16-byte chunk c of row r at slot c ^ (r mod 16) (conflict-free `ds_read_b128`, SQ_LDS_BANK_CONFLICT 21.5k per call vs FlyDSL 114.7k). FlyDSL also issues 4 copies per wave per tile (ISA `.LBB0_1`). Name from round8/l128.
- Prologue: tile from the workgroup id in closed form; W(0) (and W(1) from c2) issued from the preloaded kernel arguments before the kernel-argument wait (`kernarg-preload-loads`). First VMEM issue ~150 cycles after wave start (FlyDSL ~800, thread trace).
- Base settings that later rows change: 2 stages, weights 1 ahead, scales loaded per K tile straight to registers (1 weight + 2 token dwords per wave, with the weights), LDS reads of tile t after its barrier, 8-byte stores from the accumulators, FlyDSL's grid order (token tile fastest).

### `prefetch-lookahead` (c2)

FlyDSL's tuned depth: 6 activation stages (`nb6`), weights 2 K tiles ahead in 3 register buffers (`bd2`) ([#L950-L963](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L950-L963)). With it the kernel is FlyDSL's structure and order: 15.84 µs against FlyDSL 15.56. Other depths ([sw1](results/sw1.json), [sw9](results/sw9.json)): before the load spread S3–S8 13.28 → 12.88 (deeper was better, as at M=1152); after it S3 11.99, S4 11.99, S5 11.93, S6 11.93, S7 12.00, S8 11.97; weights 1 ahead +0.6, 3 ahead +0.39 (S6) / +0.05 (S8, no spread), 4 ahead +0.25.

### `xcd-grouping` (c3)

Workgroups are dispatched round-robin over the 8 XCDs. FlyDSL's grid (8 token tiles fastest, no `_xcd`) puts the 8 token tiles of a weight tile on 8 different XCDs, so every XCD streams all 9.2 MB of weights; its `_xcd` order (consecutive tiles per XCD, token tile fastest within the 28) is +0.17 µs for FlyDSL here ([#L413-L423](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L413-L423)). Ours: XCD x = wg mod 8 runs the 2-D block of weight tiles 7(x mod 4)..+6 and token tiles 4(x div 4)..+3 (28 tiles, all resident at once). Each weight tile is read by 2 XCDs (the second read mostly hits MALL) and each token tile by 4. Other blocks on the S8 kernel ([sw2](results/sw2.json), [sw3](results/sw3.json)): 28 x 1 (FlyDSL-like, all weights per XCD) 19.20, 14 x 2 14.87, 3.5 x 8 (each weight tile on one XCD) 12.74, 7 x 4 12.39–12.40. Beyond-L2 reads per call: 29.8 MB (FlyDSL 76.3 MB, with 62.6k DRAM credit stalls; ours 0) ([pmc/](results/pmc)). Beyond FlyDSL: a 2-D per-XCD block instead of a 1-D tile order.

### `lds-read-prefetch` (c4)

One barrier per K tile; iteration t waits for its own copies of B(t+1) and its reads of tile t, passes the barrier, reads tile t+1 into the second register set (AGPRs) and multiplies tile t. FlyDSL reads the next tile's LDS after its MFMAs (ISA `.LBB0_1`: 16 `ds_read_b128` + 10 `ds_read_u8` per tile after the MFMA group; [#L928-L948](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L928-L948)).

### `scale-preload` (c5)

Both whole-K scale panels (64 weight rows = 2 groups x 5120 B, 64 tokens = 2 groups x 5120 B) are copied into LDS once per workgroup (6 LDS-DMA per wave) ([#L308-L309](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L308-L309)); per tile each wave reads 3 `ds_read_b32` (FlyDSL: 10 `ds_read_u8` plus VALU packing, 1258 VALU per wave against our 118). Only −0.03 at this position because the base's per-tile scale loads are 3 direct dword loads issued with the weights (route512's −0.58 at M=1152 replaced per-tile LDS-DMA scale loads); +0.38 when removed from the final kernel.

### `whole-line-output-store` (c6)

FlyDSL's epilogue ([#L970-L1009](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L970-L1009)): the 64x64 BF16 tile is staged in LDS (row pitch 144 B, in a ring stage every wave has finished reading) and written as 16-byte chunks of whole 128-byte token rows, 2 stores per lane. +1.32 when removed from the final kernel.

### `load-spread` (c7)

After the barrier the tile's work is: 19 LDS reads of tile t+1 (16 `ds_read_b128`, 3 `ds_read_b32`), 4 activation copies of tile t+6, 4 weight loads of tile t+2, and 8 MFMAs. Before, the reads, copies and loads were issued first and the MFMAs after; a wave issues in order, so the MFMA pipe idled while the wave stalled issuing memory instructions (thread trace of the 8-stage kernel before the spread, per wave in the loop: MFMA issue 4624 cycles, whole-kernel MFMA issue stall 3905, LDS read issue 3742, weight-load issue 2204). Now the 27 instructions are spread evenly after the MFMAs in the order reads → copies → weights (reads after MFMAs 0–5, copies after 5–6, weight loads after 6–7). Thread trace of the final kernel: MFMA issue 2250 cycles per wave in the loop (stall 750). In graph replay the loop shortens from 9.00 to 8.29 µs (first to last MFMA, `c6` vs final, in-kernel timeline below). Order matters (S8, against reads → copies → weights): reads → weights → copies +0.77, copies → reads → weights +0.44, weights → copies → reads +0.51, copies → weights → reads +0.11, reads and VMEM as two even interleaved streams +0.17; spreading only the reads (copies and weights before the first MFMA) is +0.13 against copies → weights → reads ([sw6](results/sw6.json)–[sw8](results/sw8.json)). FlyDSL also places loads between its MFMAs, but differently: barrier after the first MFMA, weight loads 2 + 2 between MFMAs, then the next tile's LDS reads and the copies after the MFMA group (ISA `.LBB0_1`); FlyDSL's barrier position (after the first 1, 2 or 4 MFMAs) measured +0.94 to +1.14 on ours ([sw10](results/sw10.json)). The n512c study found no gain from its weight-refill split at M=1152.

### `output-store-hint` (c8)

`nt` on the two output stores: −0.14. FlyDSL's stores are plain.

### `epilogue-trim` (c9)

Store addresses computed under the last MFMAs (one `s_nop 15` for the MFMA → accumulator-read wait instead of two): −0.03.

### `aligned-scale-reads` (c10)

New name. The hipBLASLt-shuffled weight-scale dword of a lane holds 4 bytes (2 K halves x 2 16-row halves of the 32-row group); the MFMA selects K half and row half with `op_sel`/`op_sel_hi`, which must be immediates, so the row half (= wave parity) cannot be selected per wave. route512's prologue (and c1–c9 here) read the dword at byte offset 1 for odd waves; on gfx950 that costs `SQ_LDS_UNALIGNED_STALL` (555k per call). Now every wave reads aligned and odd waves shift right by 8 (`v_lshrrev_b32` by 8·(w mod 2), one VALU per tile): stall 0, −0.13. FlyDSL reads single scale bytes (`ds_read_u8`) and packs them with VALU. The same change probably applies to the M=1152 N=512 chain B (NOTE sent).

## Where the time goes now

In-kernel timeline (graph replay of 100 back-to-back launches over the slots; every wave records `s_memrealtime` at entry, before its first MFMA, after its last MFMA and after its stores; diagnostic build `TS=1` adds ~0.5 µs; [ts2.json](results/ts2.json)):

| ns from the first wave start (medians over 96 launches) | final (`c10`, TS build) | `c6` (no spread, TS build) |
|---|---:|---:|
| last workgroup start | 180 | 170 |
| first MFMA (wave median) | 1970 | 2040 |
| last MFMA (wave median) | 10260 | 11040 |
| wave end p50 / max | 10740 / 11155 | 11570 / 12000 |
| last wave end → next kernel's first wave | 1240 | 1280 |
| period | 12400 | 13280 |

- Fill (~2.0 µs): W(0) and W(1) of all 224 workgroups (7.3 MB) come from HBM in the start burst together with 6 stages of activation copies and the scale panels. Every reordering of the fill measured worse: W(1) after the first copies +0.23 ([sw5](results/sw5.json)), panels or copies before the weights +0.34 / +0.45 ([sw2](results/sw2.json)).
- K loop (8.3 µs, 0.41 µs per K tile; removing 2 / 3 K tiles saves 0.93 / 1.43 µs, [diag1](results/diag1.json)). Per CU and K tile the loop moves 32 KB through the texture path (16 KB weights, 16 KB activation copies) and 64 KB of LDS reads (every wave reads all 64 tokens). Thread trace (eager, warm dispatches 10 and 14, per wave in the loop, [att/](results/att)): span 15.7k cycles; barrier 3.5k, `vmcnt` waits 2.7k, LDS read issue 2.4k, MFMA issue 2.2k, weight-load issue 1.8k, copy issue 1.4k, SALU 1.0k. Removing the barrier (diagnostic, races) is slower: +0.25 ([diag2](results/diag2.json)), so a data-flag handshake instead of the barrier is not promising. Ring depth is flat after the spread, earlier weights are slower (above).
- End: 0.5 µs from the last MFMA to the stores' completion; the workgroups end within 0.4 µs of each other. The last ones are consistently the workgroups on hardware XCCs 0 and 4, which in our map run weight tiles 7–13: over 96 launches the 8 latest tiles are all weight tile 11 (final) or weight tiles 9, 10, 13 (`c6`, and the S8 / S10 kernels of [ts1](results/ts1.json)); in one launch's records XCCs 0 / 4 end 0.15–0.6 µs after XCCs 3 / 7. A uniform tile map cannot remove a per-XCD difference; not pursued.
- Between kernels: 1.24 µs from the last wave's end to the next kernel's first wave (n512c: identical for FlyDSL and ours).

Thread trace, final kernel vs FlyDSL tuned (eager, per-wave medians, ~2.15 GHz; [att/](results/att)):

| | start → first VMEM | first VMEM → first MFMA | MFMA span | last MFMA → end | wave lifetime |
|---|---:|---:|---:|---:|---:|
| `c2-pla` (FlyDSL structure) | 120 cyc | 1612 ns | 10070 ns | 556 ns | 27.6k cyc |
| final `c10-asr` (dispatches 10 / 14) | 150 cyc | 1492 / 1523 ns | 7282 / 7292 ns | 432 / 437 ns | 20.9k / 20.8k cyc |
| FlyDSL tuned (dispatches 10 / 14) | 800 cyc | 2084 / 2102 ns | 9416 / 9344 ns | 450 / 451 ns | 26.9k / 27.0k cyc |

Per wave: ours 160 MFMA, 386 LDS, 334 SALU, 118 VALU, 166 VMEM; FlyDSL 160 MFMA, 538 LDS, 512 SALU, 1258 VALU, 171 VMEM.

Counters (rocprofv3, 24 eager calls, per-dispatch medians; [pmc/](results/pmc)): beyond-L2 reads 29.8 MB (FlyDSL 76.3 MB), L2 hit rate 0.80 (0.50), mean EA read latency 761 cycles (1058), DRAM credit stalls 0 (62.6k), LDS bank conflicts 21.5k (114.7k), unaligned LDS stalls 0 (c9: 555k).

Power: the shape runs near the 1000 W cap under back-to-back replay (power median 939–989 W in the timing runs, shader clock median 2185–2195 MHz).

### Remaining idea: the 32 idle CUs

224 tiles leave 32 of 256 CUs idle. A Stream-K split (each of 256 workgroups takes 17.5 K tiles; per XCD 32 workgroups on its 28 tiles, so partial exchanges stay in one L2) would cut the loop by 2.5 tiles per CU. Diagnostics (wrong output, [diag1](results/diag1.json)): 224 workgroups with 18 K tiles 10.99 µs; 256 workgroups (32 duplicates) with all 20 K tiles 12.60 (+0.68 over 224: the extra active CUs cost bandwidth and power, power median 989 W), with 18 K tiles 11.22. Upper bound for 17.5 tiles ≈ 10.9–11.0 µs (−0.9 to −1.0) before the fix-up: each tile's two parts exchange a 16 KB FP32 partial through L2 with a flag, and of every 8 workgroups one exchange necessarily completes at the end of both workgroups (7 tiles split into 2 parts over 8 workgroups), which puts a flag poll and a 16 KB read on the critical path. Estimated net −0.3 to −0.6 µs, not bitwise equal to production (different K summation order), at the power cap. Not built.

## Tried, not kept (paired, same runs as the compared kernels)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| `nontemporal-weights` (`nt` weight loads) | 7 x 4 map / 3.5 x 8 map | +0.73 / −0.08 | sw2, sw3 |
| Tile maps 3.5 x 8 / 14 x 2 / 28 x 1 per XCD instead of 7 x 4 | S8 kernel | +0.35 / +2.47 / +6.80 | sw2, sw3 |
| Weights 3 ahead (D3) | final structure (S6) / S5 | +0.39 / +0.50 | sw9 |
| Ring depth S3 / S4 / S5 / S7 instead of S6; S8 | final structure | +0.05 / +0.05 / 0.00 / +0.07; +0.07 | sw9; sw8 |
| 9 / 10 stages: all scale dwords read into VGPRs once, panels under the last stages (copies for them issued after the first barrier) | S8 no spread / final structure | −0.06 (S10) / +0.29 (S10) | sw4, sw8 |
| Scales in VGPRs at S8 (no deeper ring) | S8 no spread | +0.22 | sw4 |
| W(1) issued after the fill's B(0) / B(1) / B(3) | S8 no spread | +0.24 / +0.23 / +0.22 | sw5 |
| Prologue order panels → weights → copies / weights → copies → panels | S8 | +0.34 / +0.45 | sw2 |
| Per-iteration orders without spread (W weights, L LDS reads, B copies): WLB / WBL / BLW / LWB vs BWL | S8 | +0.11 / +0.12 / +0.10 / +0.31 | sw2, sw5 |
| Spread orders vs reads → copies → weights: copies → weights → reads / copies → reads → weights / weights → copies → reads / reads → weights → copies / two interleaved streams / start after MFMA 1 | S8 | +0.11 / +0.44 / +0.51 / +0.77 / +0.17 / 0.00 | sw7, sw8 |
| Barrier after the first 1 / 2 / 4 MFMAs (FlyDSL places it after 1) | final structure | +0.94 / +1.04 / +1.14 | sw10 |
| No barrier (diagnostic, races; output happened to pass) | final | +0.25 | diag2 |

## Validation

- Every chain row and every tried variant: strict probe on all slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equal to the production capture (`8c2769fc…`) ([chain-check.json](results/chain-check.json), `chk-*.json`, and the `check` section of every timing JSON).
- Negative controls fail: weight scale bytes of the wrong K half built into the kernel (`n1-neg`, `n5-neg`, `n10-neg`: rel L2 1.17, [chain-neg.json](results/chain-neg.json)); weight scales rolled by one byte for every row (rel L2 0.83) and FlyDSL (1.17) ([chain-neg2.json](results/chain-neg2.json)).
- Slot check: 48 distinct W and SW pointers in the kernel arguments of every variant, FlyDSL 48 distinct W/SW tensors (`slot_check` in every timing JSON).
- Timing gate (relaxed coordinator gate) PASS in every run used here. `amd-smi process -g 4` intermittently listed processes of the l512 container, which has no GPU 4 device node; [gate.py](patches/gate.py) now records each process's cgroup and excludes containers without GPU 4's device nodes (listed in each `*-gate.txt`).

## Notes

- Kernel-argument layout: the descriptor, metadata and argument layout come from l128's regenerated TensileLite UserArgs kernel (`base/l128-prod.s`); its argument names, offsets and sizes are identical to this shape's production MT64x64x256 kernel (checked against the captured code object). The kernel symbol is renamed `m1792n512_mxfp8_t64x64x256`. Launch by `rt.py`'s bridge (arguments copied by name from a fresh production capture).
- Registers: activation operands in AGPRs a[0:127] (two sets), accumulators v[32:47], weight buffers v[48:95]; LDS 116 KB (6 stages x 16 KB + 20 KB panels), one workgroup per CU.
- LDS-DMA writes need `s_nop 0` after the `m0` write; GFX9 VOP3 takes no literal (`v_add3_u32` with a constant is split).
- Eager thread traces vary by dispatch (one `c10` trace at dispatch 6 had a 19.6k-cycle loop); the table uses dispatches 10 and 14, which agree.

## Artifacts

- [patches/](patches): `gen64.py` (generator), `build_chain.sh` (chain rows and negative controls), `b1.sh`–`b13.sh` (sweeps), `rt.py` (runner; `tstamp` mode for this tile layout), `timed.sh` / `gated.sh` / `idle.sh` / `gate.py` (GPU 4 gate), `att.sh`, `att_loop.py` (loop stall classes), `att_*.py`, `pmc.sh` / `pmc_sum.py`, `fly_dump.py`, `fly_list.txt`, `dx.sh`, `sync.sh`.
- Kernels: [kernels/SHA256SUMS](kernels/SHA256SUMS) (final `c10-asr.s`); no `.s` here: `build_chain.sh` regenerates every row with `gen64.py` from the header of l128's regenerated TensileLite kernel (`s25600/l128/base/prod.yaml` on this branch, saved as `base/l128-prod.s`).
- Results: [results/](results): timing JSONs (base1, sw1–sw11, chain1–4, diag1–2), host logs and gate records, thread-trace summaries, counter summaries, FlyDSL ISA.
- Remote: `round7/m1792n512` on the MI350X host (captures, raw thread traces, counter output).
