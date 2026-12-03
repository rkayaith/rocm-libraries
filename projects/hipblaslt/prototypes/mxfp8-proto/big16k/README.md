# big16k: M=5120 N=16384 K=2048 — hand-written persistent kernel 33 µs faster than FlyDSL's best config (MI350X)

PyTorch `Y[16384,5120] = X[16384,2048] · W[5120,2048]ᵀ` (T=16384, H1=2048, H2=5120). hipBLASLt problem dimensions: M=5120 (weight rows, A), N=16384 (tokens, B), K=2048 (16 K tiles of 128). MXFP8 E4M3 with UE8M0 scales, BF16 output (168 MB written per call); 1280 output tiles of 256×256.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 5 (PCI `0000:98:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-big16k` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture; runner [rt.py](patches/rt.py) (from round8/l512).

## Answer

- Final kernel (hand-written assembly, [emitq.py](patches/emitq.py), spliced into a generated kernel's argument layout): **163.96 µs against FlyDSL's best config 197.15 µs**: **−32.95 µs (−33.61 to −32.02)** in three repeated paired runs (one in reversed variant order). Against FlyDSL's tuned config (the production AITER call) the same. hipbmm default: 208.49 µs.
- hipbmm default (Origami on MI350X, solution 45066): `MT256x256x128`, 4 waves `MIWaveGroup` [2,2] (`MIWaveTile` [8,8]), PGR2, PLR0, both operands through LDS (DTL), StreamK StaticGrid on 256 workgroups (5 tiles each). FlyDSL's tuned config is the 8-wave GEMM `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x4` (one workgroup per tile, 1280 workgroups, 8 waves 2×4, both operands through a 2-stage LDS ring, waves_per_eu 2, XCD swizzle with group 4). Its `_x4` configs are all within 0.3 µs; the `_x8` swizzle is +7.5 µs, `_x0` +1.4, the `mxpsh` 128×256 kernels +2.5 to +3.
- The decisive steps: the l512 hand-written structure (weights straight to registers, tokens by whole-row LDS-DMA copies into a ring, one barrier per K tile) with whole-line output stores (−26.7 µs on its own: the 8-byte output stores of the base kernel cost more than the whole FlyDSL gap), then a persistent grid that prefetches the next tile across the tile boundary (−6.7), then spreading the output stores over the following tile's K loop (−2.2). With 1280 short tiles (16 K tiles each) the per-tile start and end matter: in the one-workgroup-per-tile kernels every wave waits ~4.6 µs for its first data, because all workgroups of an XCD restart together after each tile.
- Power: every kernel runs at the 1000 W cap. The final kernel runs at a **lower** clock than FlyDSL (1351–1365 vs 1526–1530 MHz sustained) and needs ~220k instead of ~299k cycles per call; the lead is cycles, not clock. Counters: same bytes beyond L2 as the default kernel (260 MB read, 167.8 MB written), FlyDSL 277 / 173 MB; half of FlyDSL's LDS instructions (3.11M vs 5.90M), a third of its bank conflicts (1.31M vs 3.93M), 57 % of its VALU instructions.
- What is left (thread trace, eager, per wave of the final kernel): MFMA pipe busy 163.8k of 225k cycles. Inside the MFMA span 65k idle cycles, spread over VMEM issue back-pressure (weights and token scales 17k, token copies 7k), LDS reads 11k, LDS waits 8k, VALU 7k (epilogue conversion), SALU/s_nop 6k, stores 3k, barriers 3k; plus ~5.8k cycles to the first MFMA (start burst of all 256 workgroups) and ~4k after the last one. No single item is above ~8 % of the wave time; the measured ideas against them (tried table) are within ±0.4 µs or worse. Upper bound for the largest identifiable one: removing all token-scale loads (wrong output) is −1.1 µs.

## Chain (MI350X, paired)

asmlab graph replay through `rt.py`: **16 rotating slots, each with its own weights, weight scales, activations and activation scales** (`RT_XROT=1`, 693 MiB rotation, more than the 256 MB MALL; every slot's W, SW and X pointers distinct, every graph traverses all slots twice), 30 samples × 5 replays, 4 forward/reverse passes. All hipBLASLt-side rows and the FlyDSL calls (production `_aiter_gemm` call and `run_gemm_a8w8_mxfp8_gfx950` with an explicit 8-wave kernelName) read the same activation bytes and the same preshuffled weight bytes per slot, FlyDSL with its own 32×32 weight-scale tensors. Three repeated paired runs ([ch4](results/ch4.json), [ch5](results/ch5.json) in reversed variant order, [ch6](results/ch6.json)); µs is the median over runs, Δ the median (range) of the per-run paired Δs ([chainsum.txt](results/chainsum.txt), [chainsum.py](patches/chainsum.py)). Gate PASS in every run (GPU 5 at 0 % and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run); power median 1000 W, GFX clock median 1501–1524 MHz.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT256x256x128, 4 waves [2,2], PGR2, DTL A/B, StreamK grid 256 (solution 45066) | shipped library | 208.49 | |
| [`tuned-kernels`](#tuned-kernels): best non-StreamK TensileLite kernel, MT256x256 [2,2] grid 1280, WGM 8 / WGMXCC 8 | TensileLite, existing parameters + host parameter | 209.52 | +1.80 (+1.03 to +1.85): not kept, the default is the best TensileLite kernel |
| Hand-written kernel on FlyDSL's tile, 1280 workgroups: [`preshuffle-to-registers`](#hand-written-base) + [`whole-row-activation-copies`](#hand-written-base) into a 4-stage [`lds-ring`](#hand-written-base) + [`lds-read-prefetch`](#hand-written-base) + FlyDSL's [`xcd-grouping`](#hand-written-base) (`_x4` tile map); 8-byte output stores, K loop unrolled | hand-written assembly | 201.61 | vs hipbmm default: −6.85 (−6.89 to −6.25) |
| + [`whole-line-output-store`](#whole-line-output-store) | hand-written assembly | 174.91 | −26.72 (−26.78 to −22.38) |
| + [`instruction-cache-fit`](#instruction-cache-fit): K loop as a 4-K-tile body | hand-written assembly | 175.01 | +0.09 (+0.06 to +0.23) |
| + [`output-store-hint`](#output-store-hint): non-temporal output stores | hand-written assembly | 175.33 | +0.21 (+0.00 to +0.32) |
| + [`tail-overlap`](#tail-overlap): last 2 K tiles per token half, half-0 store under the half-1 MFMAs | hand-written assembly | 174.50 | −1.18 (−1.34 to −0.84) |
| + [`prefetch-across-persistent`](#prefetch-across-persistent) (new name): 256 persistent workgroups × 5 tiles, the next tile's first weight tiles, token stages and scales loaded during the current tile's last K tiles | hand-written assembly | 168.01 | −6.68 (−9.75 to −5.75) |
| + [`xcd-grouping`](#xcd-grouping) group size 4 → 8 token tiles | hand-written assembly | 167.42 | −0.70 (−1.79 to −0.40) |
| + [`epilogue-overlap`](#epilogue-overlap) (new name): half-1 store issued under the next tile's first 8 blocks | hand-written assembly | 166.83 | −0.37 (−0.59 to +0.07) |
| + [`store-spread`](#store-spread) (new name): 3-stage token ring + 16 KB staging per wave; the half-1 stores spread over the next tile's first ~175 blocks | hand-written assembly | 164.16 | −2.24 (−2.67 to −1.95) |
| + [`last-tile-quarters`](#last-tile-quarters) (new name): the last tile's tail per token quarter, 3 of 4 quarter stores under MFMAs | hand-written assembly | **163.96** | −0.20 (−0.22 to −0.19) |
| FlyDSL tuned `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x4` (production AITER call) | AITER `78f41670` | 197.29 | final − this: −32.95 (−33.61 to −32.16) |
| FlyDSL best on MI350X: best of `…_2x4`, `…_1x4`, `…_3x4`, `…_4x4` in each run | AITER | 197.15 | final − this: −32.95 (−33.61 to −32.02) |

Per run (µs): final 163.86 / 165.12 / 163.96; FlyDSL best 196.81 (tuned) / 197.15 (`1x4`) / 197.58 (tuned). The 1280-workgroup rows (whole-line stores through tail overlap) have bimodal pass medians in two of the three runs (one or two of the four passes at 182–184 µs instead of 174–175; [ch5](results/ch5.json), [ch6](results/ch6.json)), which moves their run medians to 178–179 in ch5; the persistent rows are stable within 1.2 µs per run. Every row is bitwise equal to the production `hipb_mm` output (`f8bbfce1…`; no K split, same K order).

## FlyDSL configs on MI350X (same buffers)

[t0](results/t0.json) (shared activations, 8 weight slots), [v1](results/v1.json)/[v2](results/v2.json)/[v4](results/v4.json) (rotating activations) and the chain runs; every config passes the strict check.

| FlyDSL kernelName | µs |
|---|---|
| tuned `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x4` | 193.49 (t0), 196.11 (v1), 196.81–197.58 (chain) |
| `…_1x4` / `…_3x4` / `…_4x4` | 193.38 / 193.30 / 193.28 (t0); 196.68–197.83 (chain) |
| `…_1x0` / `…_2x0` / `…_3x0` / `…_4x0` | 194.83 / 194.60 / 194.73 / 194.90 (t0) |
| `…_1x8` / `…_2x8` / `…_3x8` / `…_4x8` | 200.85 / 201.04 / 200.80 / 200.79 (t0) |
| `flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1` / `_w2_` | 196.16 / 195.78 (t0) |

The four `_x4` configs are within 0.3 µs of each other in every run; the chain compares against the best of four per run.

## Measurement checks

- **Rotation beyond MALL.** The first runs (t0–t3) used asmlab's default binding: one shared activation tensor and 8 weight slots (115 MiB in total, inside the 256 MB MALL). Four runs of different composition compared the two bindings: shared activations, 8 weight slots ([v3](results/v3.json)): hand-written persistent kernel (no store spread yet) 159.55 vs FlyDSL best 194.12 (−34.57); 16 slots with their own activations, 693 MiB ([v1](results/v1.json), [v2](results/v2.json)): 165.82 vs 196.05 (−30.23) and 166.98 vs 197.06 (−30.09); 24 slots, 1040 MiB ([v4](results/v4.json)): 166.93 vs 197.35 (−30.42). Rotating activations make every kernel slower (ours +7, FlyDSL +3, hipbmm default +5); every number in this document from the chain on uses 16 rotating slots with their own activations.
- **Bytes beyond L2 per call** (rocprofv3 `TCC_EA0_RDREQ*` / `TCC_EA0_WRREQ*`, 24 eager calls over 16 rotating slots, [pmc/x-*](results/pmc), [pmc/f-*](results/pmc)): read / write hipbmm default 259.8 / 167.8 MB, ours 260.0 / 167.8 MB, FlyDSL tuned and `4x4` 277.2 / 173.0 MB. The output (167.8 MB) is written once by all kernels (FlyDSL 5 MB more in partial lines). Unique inputs are 44 MB; each XCD re-reads its 8 token tiles once per round of tiles (5 rounds × 4 MB) plus all weights once: ~245 MB for this tile order.
- **Power and clock per kernel** (sustained replay of each kernel for 3 s, medians of the last 2 s; [p1](results/p1.json), [p2](results/p2.json)): final 161.0–163.0 µs at 1351–1365 MHz; FlyDSL tuned 195.3–195.9 at 1526–1530; `4x4` 195.5–195.6 at 1526–1529; hipbmm default 204.9–206.1 at 1623–1629; all at 1000 W. Under the cap the kernel that keeps the MFMA pipe busier runs at a lower clock; ours needs ~220k cycles per call, FlyDSL ~299k, the default ~334k.

## Steps

All hand-written rows come from three emitters that share the K loop: [emit16.py](patches/emit16.py) (one tile per workgroup; l512's `emit_l.py` with M, N, K and the tile map generalized), [emitp.py](patches/emitp.py) (persistent) and [emitq.py](patches/emitq.py) (persistent with the spread store). [build_chain.sh](patches/build_chain.sh) builds every row from the generated template `kernels/tmpl.s` (the MT256x256 4-wave kernel of round8/l512's cfg/sweep.yaml; only its header and argument metadata are used, so the launch bridge maps the production kernel arguments by name); hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS). Every `vmcnt` and `lgkmcnt` comes from simulating each wave's VMEM (loads and stores) and LDS issue order. Launch-specific: M=5120, N=16384, K=2048, alpha 1, beta 0, no bias, activation or scale vector, no argument guards.

### `tuned-kernels`

TensileLite sweeps around the production solution ([cfg/sweep.yaml](cfg/sweep.yaml), [cfg/sweep2.yaml](cfg/sweep2.yaml); client on GPU 7 for ranking): StreamK MT256x256 [2,2] (production) 173.6 µs client, [1,4] 180.4, [4,1] 183.7, MT224x256 199.8, MT256x128 208.1; non-StreamK (needs WGMXCC set explicitly) MT256x256 [2,2] WGM 8 175.9, [1,4] 181.6. Paired, the best non-StreamK kernel is 1.03–1.85 µs slower than the default (WGM 4: same). The default is the best TensileLite kernel at this shape, so the hand-written base is compared with it.

### Hand-written base

l512's kernel on FlyDSL's 256×256 tile, one tile per workgroup (1280 workgroups): 4 waves, wave w owns weight rows 64w..64w+63 and all 256 tokens (64 `v_mfma_scale_f32_16x16x128_f8f6f4` per K tile, accumulators `a[0:255]`); weights straight from the preshuffled layout to VGPRs 2 K tiles ahead (`preshuffle-to-registers`); tokens by whole-row LDS-DMA copies into a 4-stage XOR-swizzled ring (`whole-row-activation-copies`, `lds-ring`), read 3 blocks ahead with one barrier per K tile (`lds-read-prefetch`); scales straight to VGPRs one K-tile pair ahead. Tile map: FlyDSL's `_xcd_swizzle_any` with group 4 (XCD-contiguous logical tiles, groups of 4 token tiles × 20 weight tiles, token tile fastest), as its tuned `_x4` config ([gemm_a8w8_8wave.py#L287-L308](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/gemm_a8w8_8wave.py#L287-L308)). FlyDSL's waves own 128 tokens × 64 weight rows, 2 waves per SIMD, both operands through LDS.

### `whole-line-output-store`

As in l512: each wave's 64 weight rows of one token are one 128-byte line of D; the BF16 tile goes through wave-private LDS staging so that every `buffer_store_dwordx4` writes 8 whole lines. −26.7 µs here: with 168 MB of output the base's 8-byte stores (32 bytes of a line per instruction) dominate. FlyDSL stores 2-byte elements and writes 5 MB more than the output size.

### `instruction-cache-fit`

The 4-K-tile loop body (3540 → 2327 instructions): +0.09 (+0.06 to +0.23), no gain at 16 K tiles per tile; kept in the 1280-workgroup rows for continuity with l512, not used by the persistent rows (their loop is one tile, 16 K tiles unrolled, ~26 KB).

### `output-store-hint`

Non-temporal output stores: +0.21 (+0.00 to +0.32) on the 1280-workgroup kernel, but −1.50 / −1.73 on the final kernel (plain stores measured +1.73 and +1.50, [tr1](results/tr1.json), [tr2](results/tr2.json); +1.52 on the persistent kernel, [t4](results/t4.json)). Kept.

### `tail-overlap`

As in l512: the last 2 K tiles computed token half by token half, the half-0 store interleaved with the half-1 MFMAs. −1.18 (−1.34 to −0.84); on the persistent kernel turning it off is +2.4 ([t4](results/t4.json)).

### `prefetch-across-persistent`

New name, beyond FlyDSL (hipBLASLt has the related `PrefetchAcrossPersistent` parameter; the default kernel is persistent but does not use it, PAP0). Goal: the first data of a tile is in flight before the previous tile ends.

- Problem: with one workgroup per tile and one workgroup per CU (160 KB LDS, 512 VGPRs), a CU only starts the next tile after the previous one has ended, and the 32 workgroups of an XCD finish together. In the thread trace of the 1280-workgroup kernel every round of tiles waits 4.7–5.5 µs (~8.9k cycles at 1.9 GHz) for its first weight and token tiles, against a tile of ~36k MFMA cycles ([att/g8](results/att/g8)); FlyDSL waits 2.2–5.9 µs per round.
- Solution ([emitp.py](patches/emitp.py)): 256 workgroups, each runs tiles G = k·256 + wg (k = 0..4) of the same tile map. The K stream is continuous across tiles: during the last K tiles of tile k the weight, token and scale loads of tile k+1's first K tiles are issued (the load descriptors switch to the next tile's bases; past the last tile they get `num_records` 0, so every tile body is identical and the tile loop is a plain loop). The first K tile of a tile uses C = 0 instead of clearing the accumulators; the output staging moves to its own LDS area (128 KB ring + 32 KB staging) so it does not compete with the prefetched stages; the half-1 store does not wait for completion before the next tile starts.
- −6.68 (−9.75 to −5.75). Thread trace: the wait for first data happens once per workgroup instead of once per tile.

### `xcd-grouping`

Group size of the tile map: 8 token tiles × 20 weight tiles per group instead of FlyDSL's 4. Each XCD then reads 8 token tiles and 4 weight tiles per round (the minimum of t + w for t·w = 32 workgroups). −0.70 (−1.79 to −0.40) on the persistent kernel; on the final kernel group 4 / 16 measured +1.20 / +1.15 and +2.70 / +2.47 ([tr1](results/tr1.json), [tr2](results/tr2.json)), group 2 +6.3 ([t4](results/t4.json)). On the 1280-workgroup kernel group 8 is worse (+0.76 to +1.58, [ch1](results/ch1.json)–[ch3](results/ch3.json)). FlyDSL's own `_x8` is 7.5 µs slower than its `_x4`.

### `epilogue-overlap`

New name, beyond FlyDSL (which stores after its last MFMA and ends the workgroup). The half-1 accumulators of tile k are converted and stored during the first 8 blocks of tile k+1, whose step-0 MFMAs only overwrite half-0 accumulators there (the loop body starts at block 8 of K tile 0). −0.37 (−0.59 to +0.07).

### `store-spread`

New name (goal: output stores do not block the loads of the K loop; related to `load-spread` in the report). FlyDSL stores after its last MFMA.

- Problem: after `epilogue-overlap` the 32 stores of a tile (1 KB each) are issued within 24 blocks (16 for half 0, 8 for half 1). Thread trace attribution of MFMA-pipe idle time inside the MFMA span ([att_gap.py](patches/att_gap.py), [att/hov/gap](results/att/hov)): 74.5k idle cycles per wave, of which 12.8k at the stores and 12.6k at the token copies issued right after the store burst (the VMEM queue is full).
- Solution ([emitq.py](patches/emitq.py)): 3 token stages instead of 4 free 64 KB for a 16 KB staging area per wave, so a whole token half is staged at once. The store work is scheduled per MFMA slot: half 0's conversion over 32 slots and its 16 stores over the next 28 (inside the tail); half 1's conversion over the next tile's first 32 slots (before block 8 overwrites those accumulators) and its 16 stores over the next 700 slots (~175 blocks, ~11 K tiles). With 3 stages and 16 K tiles per tile the stage of a K tile changes from tile to tile, so the stage base registers (LDS-DMA M0 bases and `ds_read` bases) are rotated at every loop-body start; the last tile is peeled (no prefetch for a tile that does not exist).
- −2.24 (−2.67 to −1.95). Idle inside the span 74.5k → 63.8k cycles per wave; idle at stores 12.8k → 3.2k ([att/q5](results/att/q5)). Spreading over fewer slots: 96 slots +0.76 / +1.26 ([tr1](results/tr1.json), [tr2](results/tr2.json)); 200/400/470 slots within 0.4 µs of 700 ([t6](results/t6.json), [t7](results/t7.json)).

### `last-tile-quarters`

New name. The last tile has no next tile to hide its half-1 store under, so the wave ends with ~6k cycles of conversion and stores after its last MFMA. The last tile's tail is computed per token quarter (4 blocks of the last 2 K tiles at a time); the stores of quarters 0–2 run under the later quarters' MFMAs, only quarter 3's is serial. −0.20 (−0.22 to −0.19); post-MFMA time 5.9k → 4.1k cycles per wave.

## Where the time goes now

Thread trace (rocprofv3 ATT, eager, ~1.9 GHz, one XCD's waves; [att/](results/att)):

| Kernel | last wave end | waves | per-wave lifetime | MFMA busy per SIMD (163.8k cycles over the dispatch) |
|---|---:|---:|---:|---:|
| hipbmm default (persistent, 5 tiles per wave) | 168.7 µs | 128 | 314.6k cycles | 50 % |
| hand-written, 1280 workgroups (whole-line stores, tail overlap, nt weights) | 146.6 µs | 640 | 51.3k per tile | 59 % |
| final (persistent) | 124.2 µs | 128 | 225.2k cycles for 5 tiles | 70 % |
| FlyDSL `4x4` (2 waves per SIMD) | 151.7 µs | 1280 | 54.1k per tile | 55 % |

Final kernel, per wave ([att/c10](results/att/c10), [gap.txt](results/att/c10/gap.txt)): 5.8k cycles to the first MFMA (start burst of all 256 workgroups: first weight and token copies stall 0.7–0.9k cycles each at issue), MFMA span 213k with 65.2k MFMA-pipe idle cycles inside, 4.1k cycles after the last MFMA. The idle cycles inside the span by the instruction class issued in the gaps:

| class | idle cycles per wave | what it is |
|---|---:|---|
| VMEM loads (weights, scales) | 17.1k | issue back-pressure, ~50–100 cycles per load; 5 of the 21 VMEM loads per K tile per wave are dword scale loads |
| LDS reads | 11.3k | 32 `ds_read_b128` per K tile per wave (every wave reads all 256 tokens) |
| `lgkmcnt` waits | 8.2k | token blocks read 3 ahead; the store's staging reads |
| VALU | 7.4k | accumulator → BF16 conversion of the epilogue (2024 VALU per wave) |
| token LDS-DMA copies | 7.0k | issue back-pressure |
| SALU + `s_nop` | 6.2k | address increments, M0 writes (+hazard `s_nop`) |
| stores | 3.3k | 160 stores per wave |
| barriers | 3.0k | one per K tile |
| `vmcnt` waits | 1.7k | |

FlyDSL (`4x4`, per wave per tile, [att/flyx/gap](results/att/flyx)): MFMA span 37.5k with 22.8k idle per wave, of which barriers 8.5k, LDS 7.5k and LDS-DMA issue 4.2k; with 2 waves per SIMD part of one wave's idle time is filled by the other wave.

Counters (rocprofv3, 24 eager calls over 16 rotating slots, per-dispatch medians; [pmc/f-c10](results/pmc/f-c10), [pmc/f-fly](results/pmc/f-fly)):

| | final | FlyDSL tuned |
|---|---:|---:|
| bytes read beyond L2 | 260.0 MB | 277.2 MB |
| bytes written beyond L2 | 167.8 MB | 173.0 MB |
| L2 hit (`TCC_HIT / (HIT + MISS)`) | 0.754 | 0.787 |
| LDS instructions | 3.11M | 5.90M |
| LDS bank conflicts | 1.31M | 3.93M |
| VALU instructions | 7.32M | 12.74M |
| SALU instructions | 1.60M | 3.75M |

Remaining levers and their measured or bounded value: removing every token-scale load (wrong output, diagnostic `DGNOSB`, [d1](results/d1.json)) is −1.07 µs, so sharing the token scales between the 4 waves (they load the same bytes) is worth less than that, and there is no free LDS for it. One M0 write per 4 token copies instead of one per copy (`IOFF`) and reading tokens 4 blocks ahead measured −0.10 to −0.38 (noise). The start burst (5.8k cycles) is the same for FlyDSL (all workgroups start together); the 4.1k cycles after the last MFMA are the last quarter's store. Under the power cap the clock drops as the MFMA pipe gets busier (final 1358 MHz vs FlyDSL 1528), so removing idle cycles gains less than their share of the cycle count.

## Tried, not kept (paired, rotating activations, final kernel unless stated)

| Idea | Δ µs | Source |
|---|---:|---|
| `nontemporal-weights` (`nt` weight loads, kept in l512): weights are re-read by 64 token tiles from L2 here | +6.14 / +5.52 | tr1, tr2 |
| Plain output stores instead of `nt` | +1.73 / +1.50 | tr1, tr2 |
| Tile-map group 4 / 16 token tiles | +1.20 / +1.15, +2.70 / +2.47 | tr1, tr2 |
| Half-1 stores spread over 96 slots instead of 700 | +0.76 / +1.26 | tr1, tr2 |
| One M0 write per 4 token copies (LDS-DMA instruction offset) | −0.28 / −0.10 | tr1, tr2 |
| Token blocks read 4 ahead instead of 3 | −0.38 / −0.14 | tr1, tr2 |
| No tail overlap on the persistent kernel | +2.44 | t4 |
| Tile-map group 8 on the 1280-workgroup kernel | +1.58 / +0.76 / +0.96 | ch1–ch3 |

## Validation

- Every chain row and every tried variant: strict probe on all slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equal to the production capture (`out f8bbfce1f6bda3c0`), and a 300-launch bitwise stress over the rotating slots with 0 mismatches for every chain row (100 launches for the tried variants) ([chain-check.json](results/chain-check.json), `chk-*.json`).
- Negative control (weight scales rolled by one byte) fails for every row tested (rel L2 0.828) and for FlyDSL (1.168) ([chain-neg.json](results/chain-neg.json), [neg-fly.json](results/neg-fly.json)).
- Hazards: an M0 write directly followed by an LDS-DMA copy violates the gfx9 1-wait-state hazard (found by big8k). Every kernel timed before the chain runs ch1–ch3 had 128–152 such sites; the emitters now insert `s_nop 0`, and [hazchk.py](patches/hazchk.py) checks every emitted kernel for M0 → LDS-DMA, VALU SGPR write → VMEM read, store data → VALU write, MFMA → `v_accvgpr_read` (11 wait states) and VALU → MFMA srcC: all rows clean. All numbers in the chain, tried and attribution sections come from the fixed kernels.
- Timing gate: relaxed coordinator gate, PASS in every run (`results/idle/*-gate.txt`).

## Notes and pitfalls

- The generated template carries kernel-argument preload (user SGPR count 13); a hand-written body that reads the workgroup id from `s2` must reset the user SGPR count to 2 (first persistent build faulted).
- A persistent loop body must be identical for every tile: ring periods (token register ring, weight buffers, scale buffers, LDS stages) must divide the blocks per tile, or their registers rotate per tile (3 stages with 16 K tiles).
- Activation rotation matters at this shape: with one shared activation tensor the inputs stay in MALL and every kernel is 3–7 µs faster.
- The 1280-workgroup kernels' graph-replay pass medians are bimodal (some passes +8 to +9 µs) in some runs; persistent kernels are stable.

## Artifacts

- [patches/](patches): `emit16.py`, `emitp.py` (options GRID, GM, TAILH, HOVL, WPOL, STNT, S, D, R, NS, QRB), `emitq.py` (+ HA0, HB0, HA1, HB1, BS, LASTQ, IOFF; diagnostic DGNOSB), `build_chain.sh`, `hazchk.py`, `rt.py` (`RT_XROT` rotating activations, `RT_STRESS` bitwise stress, `RT_NOSK`/`RT_INFO0` for non-StreamK generated kernels), `chainsum.py`, `att_gap.py` (MFMA-pipe idle attribution), `att.sh`, `pmc.sh`, `pmc_sum.py`, `gate.py`, `timed.sh`, `gated.sh`, `idle.sh`, `gen.sh`, `pick.py`.
- [cfg/](cfg): TensileLite sweep configs. Kernels: hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS); the template is round8/l512's generated `sweep-MT256x256x128_MI16x16x1_MIWT4_16_PGR2_PLR0_WG64_4_1.s`.
- Remote: `round7/big16k` on the MI350X host (captures, kernels, raw ATT and counter output).
- Published as [`1cb3af6d16`](https://github.com/rkayaith/rocm-libraries/commit/1cb3af6d16) "mxfp8-proto: big16k" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto`, under `projects/hipblaslt/prototypes/mxfp8-proto/big16k/` (this file as README.md, emitters, scripts, configs, results; no `.s`).
