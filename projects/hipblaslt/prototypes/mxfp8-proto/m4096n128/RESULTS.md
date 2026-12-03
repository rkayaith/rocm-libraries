# m4096n128: M=4096 N=128 K=1280 beats FlyDSL's best MI350X config by 0.76 µs

PyTorch `Y[128,4096] = X[128,1280] @ W[4096,1280].T` (T=128, H1=1280, H2=4096), MXFP8 (E4M3, UE8M0 1×32 activation scales, 32×32 weight scales), BF16 out. hipBLASLt descriptor dimensions: M = H2 = 4096 (A = weights), N = T = 128, K = H1 = 1280: 5 K tiles of 256. Tile names give weight rows × tokens (hipBLASLt `MT<M>x<N>x<DepthU>`); FlyDSL names give tokens × weight rows.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs), timing on physical GPU 6 (PCI `0000:e8:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-m4096n128` (round7 env image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, asmlab `62827327` with the round-6 shape-configurable fixture. TensileLite generator: round 7's develop `e20e1a01` copy (round7/s4096b tlsrc, n2048 client).

Prototype commit: [`d60860a2`](https://github.com/rkayaith/rocm-libraries/commit/d60860a2fa4422f5a78beff0522371ba31eae4a1) "mxfp8-proto: m4096n128" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/m4096n128/`: emitter, harness, configs, diagnostics, results; no `.s` of ours).

## Result

| Kernel | µs, median of 3 repeated paired runs (per run) |
|---|---:|
| hipbmm default (MT64x64x256, 4 waves, PGR1, NTA4, grid 128) | 10.037 (10.041, 10.033, 10.037) |
| **Final (`c12_fin`, 256 two-wave workgroups)** | **4.240** (4.240, 4.241, 4.240) |
| FlyDSL best config on MI350X, `t64x32x128_w2x2_nb6_sk1` (best in every run) | 5.003 (5.008, 5.003, 4.992) |
| FlyDSL tuned config (production call), `t64x32x128_w2x2_nb6_sk1_xcd` | 5.028 (5.039, 5.028, 5.020) |

Final − FlyDSL best: −0.761 µs (−0.768 to −0.752). Final − FlyDSL tuned: −0.786 µs (−0.799 to −0.779). Final − hipbmm default: −5.80 µs. Δ values are medians (ranges) of the per-run paired differences ([final-r1](results/runs/final-r1.json), [final-r2](results/runs/final-r2.json), [final-r3](results/runs/final-r3.json); [patches/chainsum.py](patches/chainsum.py)).

All rows after the generated ones are hand-patched assembly produced by one emitter, [patches/fast128.py](patches/fast128.py) (new for this shape, derived from round8/s5120's `fast.py`), inserted at the kernel-argument-preload entry of the generated 2-wave kernel `k/w2t64.s` ([cfg/ga2d256n4.yaml](cfg/ga2d256n4.yaml)); [patches/chain.sh](patches/chain.sh) builds every row, ablation, control and diagnostic (hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)).

Timer: asmlab graph replay through the m32b/s4096b/s5120 paired harness ([patches/paired.py](patches/paired.py)): 80 rotating weight slots (400 MiB), two traversals, five warm-ups, 30 samples × 5 replays, forward and reverse passes, median of pass medians (max forward/reverse spread 0.86%). Every hand-patched row replays the `hipb_mm` capture of `ga2d256n4` (grid 256, block 128; block 256 for the 4-wave variants) and shares one X/SX allocation and the same weight slots; `pc` rows bind the preshuffled weights and the compact SW slots FlyDSL reads, `p` rows the preshuffled weights with hipBLASLt's expanded weight scales. Generated rows replay their own `hipb_mm` captures (row-major weights). FlyDSL tuned is the real AITER call and the other FlyDSL configs are the same call with `kernel_name`, all on exactly the same X, preshuffled W and compact SW buffers.

## Chain

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: MT64x64x256, 4 waves, PGR1, NTA4, grid 128 | shipped library | 10.037 | |
| [`tuned-kernels`](#tuned-kernels): MT32x64x256, 2 waves along tokens (`MIWaveTile` [2,2], `MIWaveGroup` [1,2]), PGR2, NTA4, grid 256 (best of a 32-kernel sweep) | TensileLite, existing parameters | 7.286 | −2.752 (−2.754 to −2.747) |
| Chain base: FlyDSL's 2-wave tile with weights to registers (`t64x32x256_w1x2_bd3`): MT32x64x256, `MIWaveTile` [1,4], `MIWaveGroup` [2,1], each wave 16 weight rows × 64 tokens, NTA4, grid 256 | TensileLite + even-`MIWaveTile` rule lifted (round 7) | 7.451 | +0.165 (+0.163 to +0.170) |
| + [fast path](#fast-path): `specialized-prologue`, `preshuffle-to-registers` 3 K tiles ahead, `lds-ring` with all 5 activation/scale K tiles in LDS, `lds-read-prefetch`, `prologue-trim`, `lean-epilogue` (`c3_fp`) | hand-patched assembly | 5.604 | −1.851 (−1.851 to −1.844) |
| + [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): 3 weight K tiles issued before the kernel-argument wait | hand-patched assembly | 5.287 | −0.314 (−0.320 to −0.312) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor, one 40-byte LDS panel per wave | hand-patched assembly | 5.251 | −0.036 (−0.036 to −0.035) |
| + [`scale-preload`](#scale-preload): whole-K token-scale panels (2 × 1280 B) in LDS | hand-patched assembly | 5.247 | −0.004 (−0.012 to −0.002) |
| + [`output-store-hint`](#output-store-hint): plain BF16 output stores | hand-patched assembly | 5.128 | −0.119 (−0.121 to −0.115) |
| + [`epilogue-trim`](#epilogue-trim): alpha = 1 launch guard, accumulators in VGPRs, fewer wait states | hand-patched assembly | 5.012 | −0.116 (−0.118 to −0.114) |
| + [`mfma-lds-interleave`](#mfma-lds-interleave): one partial `lgkmcnt` wait per MFMA, scales read first | hand-patched assembly | 4.951 | −0.062 (−0.063 to −0.056) |
| + [`weight-sharing-xcd-map`](#weight-sharing-xcd-map): both token tiles of a 32-row weight block on one XCD (FlyDSL's best config does the opposite) | hand-patched assembly | 4.378 | −0.574 (−0.577 to −0.571) |
| + [`wide-output-store`](#wide-output-store): lanes l and l ^ 16 swap halves (`v_permlane16_swap_b32`), 2 × 16-byte stores instead of 4 × 8-byte | hand-patched assembly | 4.274 | −0.104 (−0.106 to −0.101) |
| + [`lds-read-interleave`](#lds-read-interleave) (new name; FlyDSL's form of `lds-read-prefetch`): K tile t+1's LDS reads spread one pair after each of tile t's MFMAs | hand-patched assembly | **4.240** | −0.032 (−0.039 to −0.031) |
| FlyDSL best `t64x32x128_w2x2_nb6_sk1` (same buffers) | AITER `78f41670` | 5.003 | |
| FlyDSL tuned `t64x32x128_w2x2_nb6_sk1_xcd` (same buffers) | AITER `78f41670` | 5.028 | |

Every hand-patched row and both FlyDSL calls are bitwise equal to the production `hipb_mm` output (`7ae5394190f6cca4`).

### Leave-one-out at the final kernel (same three runs)

| Final kernel without | µs | Δ vs final µs |
|---|---:|---:|
| `weight-sharing-xcd-map` (FlyDSL's 2-D grid order: the two token tiles of a weight block on adjacent XCDs) | 4.838 | +0.598 (+0.594 to +0.599) |
| `kernarg-preload-loads` (3 weight tiles right after the kernel-argument wait) | 4.594 | +0.354 (+0.352 to +0.356) |
| `epilogue-trim` | 4.343 | +0.103 (+0.102 to +0.103) |
| `wide-output-store` (4 × 8-byte stores per lane) | 4.341 | +0.101 (+0.100 to +0.104) |
| `scale-preload` (one token-scale load per K tile) | 4.258 | +0.018 (+0.006 to +0.022) |
| `output-store-hint` (16-byte stores `nt`) | 4.255 | +0.014 (+0.014 to +0.015) |
| `AIHPBLAS-5999-compact-scales` (expanded weight scales, one load per K tile) | 4.242 | +0.002 (−0.002 to +0.005) |
| `lds-read-interleave` with tile t+1's barrier after MFMA 0 instead of MFMA 5 (`a_fil1`) | 4.242 | +0.002 (−0.004 to +0.002) |

`mfma-lds-interleave` is a prerequisite of `lds-read-interleave` (the interleave needs per-MFMA waits) and has no leave-one-out row; removing `lds-read-interleave` gives the previous chain row (+0.034).

## FlyDSL configs on MI350X

FlyDSL's tuned row (`dsv41` CSV) for this shape is `t64x32x128_w2x2_nb6_sk1_xcd`: 256 workgroups of 64 tokens × 32 weight rows, 4 waves (2 along tokens × 2 along weight rows, each 32 tokens × 16 rows), weights and activations both through a 6-stage LDS ring of 128-K stages (5 stages ahead), scale preload, `xcd_order`. Ablation on FlyDSL's own fixture, graph timer, gate PASS ([flyabl1.json](results/runs/flyabl1.json), [patches/fly_abl.py](patches/fly_abl.py), names in [patches/flynames.txt](patches/flynames.txt)), 48 configs (9 rejected by FlyDSL for LDS overflow or tile constraints):

| FlyDSL kernelName (prefix `flydsl_bmm_mxfp8_mfma_`) | µs |
|---|---:|
| `t64x32x128_w2x2_nb6_sk1` (no `xcd`) | **5.026** |
| tuned `t64x32x128_w2x2_nb6_sk1_xcd` (production call 5.074) | 5.085 |
| `…_xcd_sps` / `t64x32x256_w2x2_nb4_sk1_xcd` / `t64x32x256_w1x2_nb6_sk1_bd3_nt_xcd_sps` (2 waves, weights to registers: our chain base's decomposition) | 5.117 / 5.174 / 5.201 |
| other `t64x32` variants (`nb4`–`nb10`, 256-K stages, `bd2`–`bd6`, `nt`, `w4x1`, `w4x2`) | 5.22–5.75 |
| `t32x64` (64 weight rows × 32 tokens), `t32x32` (512 WGs) | 5.54–7.09 |
| split K: `t64x64x128_w2x2_nb6_sk2_bd2`, `…_nb4_sk2`, `…_nb6_sk2`, `t128x64x128_…_sk2`, `t64x64x128_…_nb3_sk5` | 6.61, 6.62, 6.73, 7.98, 9.42 |
| `t64x16` (512 WGs), `t32x16x256_w1x1` (1024 WGs) | 7.81–8.27 |

`t64x32x128_w2x2_nb6_sk1`, the tuned config and two others were then timed in every chain run on the paired buffers; the no-`xcd` config was the fastest in every run.

## Steps

FlyDSL references: source [bmm_a8w8_mxscale_gfx950.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) at AITER `78f41670`; ISA of the best config dumped with `FLYDSL_DUMP_IR` ([results/flyasm/t64x32x128_w2x2_nb6.s](results/flyasm/t64x32x128_w2x2_nb6.s), line numbers below).

### `tuned-kernels`

TensileLite sweep with existing parameters ([patches/mkcfg.py](patches/mkcfg.py), `cfg/g*.yaml`, [patches/gen_all.sh](patches/gen_all.sh), [patches/cap_all.sh](patches/cap_all.sh)): `MIWaveTile` × `MIWaveGroup` for MT32x64, MT64x32, MT32x128 and MT64x64 with 1, 2 or 4 waves, DepthU 128/256, NTA 0/4, PGR2, each captured from `hipb_mm` through a private library with an Equality entry on (4096, 128, 1, 1280) and replayed paired ([tune1](results/runs/tune1.json); DepthU 128 with 4 waves or 2 waves along tokens is rejected by the generator: `prefetchNextPartition requires more than one partition`). Best: MT32x64x256 2 waves along tokens NTA4 7.295; MT32x64x256 2 waves along rows (chain base) 7.457; MT64x32x256 1 wave 7.955; MT32x64x256 4 waves 7.693; MT64x64x256 4 waves PGR2 8.159; 1- and 2-wave MT64x64 and MT32x128 tiles (128 workgroups) 8.5–11.1; NTA0 is +0.3 to +0.6 on every tile.

### Fast path

The emitter inserts a launch-guarded fast path at the kernel-argument-preload entry of `w2t64` that bundles the round-7 chain steps, as the s4096b/s5120 `c1` rows did: [`specialized-prologue`](../../docs/mxfp8-gemm-gap/REPORT.md#specialized-prologue) (guards on the preloaded and loaded kernel arguments, closed-form tile and lane offsets, no generic prologue; FlyDSL: compile-time tile map, source L413–L431, ISA lines 8–30), [`preshuffle-to-registers`](../../docs/mxfp8-gemm-gap/REPORT.md#preshuffle-to-registers) (preshuffled COL16_4R16 weights loaded straight to VGPRs `v[176:255]`, one 16-register buffer per K tile, 3 K tiles ahead; FlyDSL `bd`; its best config instead stages the weights in LDS), [`lds-ring`](../../docs/mxfp8-gemm-gap/REPORT.md#lds-ring) (all 5 activation K tiles in 5 LDS stages of 16 KB; FlyDSL `nb6` of 128-K stages keeps 640 K ahead), [`lds-read-prefetch`](../../docs/mxfp8-gemm-gap/REPORT.md#lds-read-prefetch) (double-buffered activation registers, tile t+1's reads after tile t's MFMAs), [`prologue-trim`](../../docs/mxfp8-gemm-gap/REPORT.md#prologue-trim) and [`lean-epilogue`](../../docs/mxfp8-gemm-gap/REPORT.md#lean-epilogue) (four 8-byte BF16 stores per lane from the accumulators). The activation LDS layout is the generated kernel's DTL swizzle generalized from 32 to 64 tokens (stage = [K half][64 tokens][128 B], token-block stride 2048, K-half stride 8192); the token scales use `hipb_mm`'s shuffled layout, verified against FlyDSL's row-major SX by [patches/sx_map.py](patches/sx_map.py) (byte g·K + 256t + 64kl + 4rl + 2kh + rh holds token 32g + 16rh + rl, 32-K block 8t + 4kh + kl). Every guard failure traps (`s_trap 2`): no generic path consumes preshuffled weights, so a passing run proves the fast path ran in every workgroup (a forced-guard build aborts with a trap).

### `kernarg-preload-loads`

Beyond FlyDSL (m32b, s4096b, s5120). FlyDSL loads its kernel arguments and waits (`s_load_dwordx8 …`, `s_waitcnt lgkmcnt(0)`, ISA lines 8–21) before any data load. The fast path checks the 11 preloaded dwords (one GEMM, M=4096, N=128, batch 1, K=1280, WGM word, 256 workgroups), builds the bounded weight descriptor from the preloaded weight address and issues weight K tiles 0–2 before the kernel-argument wait. −0.314 in the chain; +0.354 when removed from the final. 2 or 4 tiles before the wait: +0.02 / +0.09 ([t9](results/runs/t9.json)).

### `AIHPBLAS-5999-compact-scales`

As s4096b/s5120: the compact `SW[M/32, K/32]` row of the workgroup's 32-row block (40 bytes) in one dword LDS-DMA load per wave, and per K tile one unaligned `ds_read_b64` at `8t + lane/16` (bytes 0 and 4 = the two K halves). FlyDSL reads the same tensor (`ds_read_u8`, ISA lines 229–231). −0.036 in the chain, +0.002 when removed from the final.

### `scale-preload`

The token scales of the whole K for the workgroup's two 32-token groups (2 × 1280 B) go to LDS at the start (wave w loads group w, two `dwordx4` LDS-DMA loads); each K tile reads one `ds_read_b32` per group. FlyDSL's default (its best config has no `_sps`; source L951–L953). −0.004 in the chain, +0.018 when removed from the final.

### `output-store-hint`

The generated kernel stores with `NonTemporalD` 4; FlyDSL stores plain (ISA line 582, `buffer_store_dwordx4 … offen`). Plain: −0.119 in the chain; `nt` on the final 16-byte stores +0.014.

### `epilogue-trim`

As s4096b/s5120: alpha = 1.0 joins the launch guards (no multiply, no `+0.0`), accumulators in VGPRs `v[24:39]` with C = 0 on the first MFMAs (FlyDSL: `v_mfma … 0`), `s_nop 7` + `s_nop 3` before the conversion. −0.116; +0.103 when removed from the final.

### `mfma-lds-interleave`

s5120's step: each K tile's LDS reads are issued scales first, then the 8 activation operand pairs in MFMA order, and each MFMA waits only for its own pair (partial `lgkmcnt`). FlyDSL waits with partial counts too (ISA lines 434, 483: `lgkmcnt(2)`, `lgkmcnt(3)`). −0.062.

### `weight-sharing-xcd-map`

Each 32-row weight block is used by the two 64-token tiles. With FlyDSL's 2-D grid order (token tile fastest, which its best config uses), workgroups 2r and 2r + 1 share block r and are dispatched to adjacent XCDs, so every weight block is read past L2 on two XCDs, and each XCD sees only one token tile. With `xcd_order` (FlyDSL's tuned config, source L424–L431) workgroup w computes tile 32·(w mod 8) + w / 8: the two token tiles of a block run on the same XCD, eight dispatch slots apart. Here the same map: −0.574 in the chain, +0.598 when removed from the final; a map that puts the token tiles 128 workgroups apart on the same XCD is ±0.00 ([t9](results/runs/t9.json)). FlyDSL itself gains nothing from its `xcd_order` (tuned 5.03 vs 5.00 without, same runs).

Counters ([pmc](results/pmc), eager launches, per dispatch):

| | Final | Final with FlyDSL's 2-D order | FlyDSL best (2-D order) |
|---|---:|---:|---:|
| DRAM read requests (128 B) | 52,176 (6.7 MB) | 88,136 (11.3 MB) | 88,144 (11.3 MB) |
| L2 → DRAM read latency, cycles (average) | 672 | 1130 | 958 |
| CU → L2 read requests | 251,200 | 251,200 | 251,200 |
| CU → L2 read latency, cycles (average) | 434 | 581 | 508 |
| L2 hit rate | 0.80 | 0.65 | 0.63 |

6.7 MB is the minimum for this decomposition (5.24 MB of weights once, the 160 KB of X once per XCD); FlyDSL's best config reads 4.6 MB more from DRAM. Every kernel moves the same 120 KB per CU from L2 (40 KB of weights + 80 KB of activations), so the 0.6 µs comes from latency: each CU has a bounded number of reads in flight, and weight lines that miss twice as far away hold those slots longer.

### `wide-output-store`

Each lane holds 4 rows (8 bytes) of each of its 4 token blocks. Lanes l and l ^ 16 swap halves with `v_permlane16_swap_b32` between token blocks 2p and 2p + 1, so each lane holds 8 consecutive rows (16 bytes) of one token: 2 `buffer_store_dwordx4` per lane instead of 4 `buffer_store_dwordx2`. Differs from FlyDSL, which stages its 64×32 tile in LDS with `ds_write_b16` and stores whole 64-byte token rows with one 16-byte store per lane (ISA lines 550–582, source `store_tile` L970–L1009); the LDS-staged whole-row store (`st=lds`, `ds_write_b64` + barrier + `ds_read_b128`) measured +0.100 (+0.099 to +0.107) vs the lane swap at the final. −0.104 in the chain, +0.101 when removed from the final.

### `lds-read-interleave`

New name; FlyDSL's form of `lds-read-prefetch` (the report notes "FlyDSL's finer interleave was not tried"). Goal: keep each wave's MFMAs back to back while the next K tile's operands come from LDS. Thread trace of the no-load diagnostic before this step ([att/dAB](results/att/dAB/summary.txt), [patches/att_loop.py](patches/att_loop.py)): per K tile the wave issued 19 LDS reads as one burst (issue stalls of 56–64 cycles once ~6 are outstanding), then its 8 MFMAs 32 cycles apart, ~500 cycles per K tile with no overlap. With this step, K tile t+1's `vmcnt` wait and barrier follow MFMA 5 of tile t (MFMA 0 measures the same), and its scale reads and 8 operand pairs are issued one group after each remaining MFMA ([patches/fast128.py](patches/fast128.py) `fil`); the double-buffered registers keep tile t's operands intact. FlyDSL interleaves single `ds_read`s with its MFMAs under partial waits (ISA lines 406–444). No-load diagnostic: 3.094 → 2.972 µs, and 2.814 µs with the barrier after MFMA 0 (~330 cycles per K tile, MFMA-bound; [att/f1AB](results/att/f1AB/summary.txt)); in the real kernel −0.032 with either placement, because after K tile 0 the loop is paced by data (below). Issuing all of tile t+1's reads before tile t's MFMAs (`lrp=1`) was +0.12.

## What is left

In-kernel timestamps (`s_memrealtime` at the first instruction, after the kernel-argument wait, when the wave passes the `vmcnt` waits of K tiles 0, 2 and 4, after the last MFMA, and after the output stores are acknowledged; `fast128.py stamp=1`, `paired.py --mode tstamp2`, 84 launches in one CUDA graph, records over each wave's own output; [tsf.json](results/ts/tsf.json)), medians over 80 launches, ns after the wave's start:

| | Final | weights only (no activation/scale loads) | activations/scales only (no weight loads) | no loads |
|---|---:|---:|---:|---:|
| kernel arguments in | 360 | 360 | 240 | 240 |
| K tile 0 data (both waves past the wait) | 1440 | 680 | 920 | 360 |
| K tile 2 | 1920 | 1200 | 1400 | 800 |
| K tile 4 | 2400 | 1640 | 1800 | 1200 |
| last MFMA | 2640 | 1880 | 2080 | 1480 |
| median wave lifetime (stores acknowledged) | 2960 | 2200 | 2400 | 1820 |
| first wave start → last wave end | 3290 | 2640 | 2700 | 2000 |
| last wave end → next kernel's first wave start | 1160 | 1140 | 1180 | 1200 |

Load-removal diagnostics at the final (wrong output, paired in the final runs): no weight loads 3.642 µs (−0.598), no activation/scale loads 3.596 (−0.643), no loads 2.987 (−1.254), empty kernel 1.826 (−2.414). The two streams cost about the same and add up, although the weights come from DRAM (40 KB per CU) and the activations from L2 (80 KB per CU): they share each CU's read path. With 251,200 CU → L2 read requests per call (120 KB per CU) at an average latency of 434 cycles, about 80 requests are in flight per CU on average between the first load and K tile 4's data; the thread trace shows the issue side of this limit (the final wave spends 1348 cycles issuing its 43 LDS-DMA loads, 954 of them stalled; [att/fin](results/att/fin/summary.txt)). After K tile 0 the final advances 240 ns per K tile, the same as the weights-only kernel, while the no-load loop needs 200 ns per tile (150 ns with the barrier after MFMA 0, which measures the same in the real kernel): the loop is paced by data arrival, and the compute after the last data is 240 ns (last tile's MFMAs) + 320 ns (conversion, swap, stores and their acknowledgement).

Thread trace per wave, median ns, one shader engine (rocprofv3 ATT staggers wave starts over ~16k cycles, so it under-states contention; [att/fin](results/att/fin/timeline.txt), [att/flyb](results/att/flyb/timeline.txt)):

| Phase | Final | FlyDSL best `t64x32x128_w2x2_nb6_sk1` |
|---|---:|---:|
| wave start → first load | 135 | 527 |
| prologue (until the first data wait) | 472 | 526 |
| first data (until the first MFMA) | 928 | 1130 |
| first → last MFMA | 889 | 1918 |
| last MFMA → wave end | 299 | 332 |
| wave lifetime | 2591 | 3927 |

So of the final 4.240 µs, 1.83 µs is the launch-to-launch period of an empty kernel, about 1.16 µs of no-load work (kernel-argument wait, five K tiles of MFMAs on 2 SIMDs, the store), and 1.25 µs the two data streams, whose rate is set by per-CU read concurrency and latency: 120 KB per CU is the minimum for an unsplit 256-workgroup decomposition (rows × tokens = 2048 per workgroup gives 32 + 64 or 64 + 32 rows of 1280 bytes), and the DRAM traffic is already at its minimum. Our lead over FlyDSL's best is the DRAM traffic (weight-sharing map, 4.6 MB less), the K loop (MFMA span 0.89 vs 1.92 µs per wave: 2 waves with register weights, 8 MFMAs per K tile per wave, interleaved reads; FlyDSL runs 2 MFMAs per 128-K stage per wave with a `vmcnt` wait and a barrier per stage) and the entry (first load at 135 vs 527 ns).

Remaining candidates and why they are low value:

- Fewer bytes per CU: only a K split (64×64 tiles, 2 splits: 80 KB of loads + 16 KB of partial exchange per CU). FlyDSL's split-K configs are 1.6–4.4 µs slower than its best here, round8/m128c measured the cheapest exchange (data-flag) at ~0.5 µs plus ~0.9 µs of partial stores at M=1152 N=128 K=5120, and round8/s5120 measured the exchange chain at +1.37 µs on a 5-K-tile diagnostic; the at most ~0.25 µs that 24 KB less per CU could buy (the diagnostics above cost ~0.6 µs per 40–80 KB) does not cover it.
- More MFMA throughput (4 waves on 4 SIMDs): the loop is data-paced after K tile 0, and both 4-wave variants are slower (below): with 4 waves the activation LDS reads stall (130–190 cycles per `ds_read_b128` issue right after each barrier, ~53 B/clk vs ~128 B/clk with 2 waves; contiguous conflict-free addresses measured the same, [att/k2AB](results/att/k2AB/summary.txt)).
- Tile 0 earlier: every issue order that moves weight tiles 1–2 behind activation tile 0 (so tile 0's in-order `vmcnt` wait no longer covers them) is +0.16 to +0.39; the weight stream needs its early start.
- Store tail: 320 ns from the last MFMA to the acknowledged stores; LDS-staged whole-row stores +0.10, `nt` +0.014.
- Cache policies: weight loads `nt sc0` / `nt sc1` ±0.000, `sc0 sc1 nt` +0.004, without `nt` +0.08, `sc1` only +0.09; activation loads `sc0` +0.004, `sc1` +0.01.

## Tried, not kept (paired, µs)

Single paired runs unless a range is given (then three runs). Δ vs the kernel named in "At", same run.

| Idea | At | Δ |
|---|---|---:|
| FlyDSL's best decomposition `w2x2`: 4 waves, each 32 tokens × 16 rows, each weight half loaded by two waves (`wt=2`) | final | +0.453 (+0.448 to +0.465) |
| 4-wave K-half split (beyond FlyDSL): waves (row half, K half), each loads half of each weight tile and computes 4 MFMAs per K tile, LDS reduction of the K halves at the end (`kw=2`; not bitwise equal, strict probe passes) | final | +0.816 (+0.814 to +0.818) |
| Same without `lds-read-interleave` / with its barrier after MFMA 1, 2 or 4 / with 2 or 1 weight tiles at entry | before `wide-output-store` / final | +0.93 / +0.83 to +1.02 / +0.72, +0.75 |
| LDS-staged whole-row output store (FlyDSL `store_tile`) | final | +0.100 (+0.099 to +0.107) |
| Output stores `nt` (16-byte) / (8-byte, before `wide-output-store`) | final / `c10_xm` | +0.014 (+0.014 to +0.015) / +0.10 |
| `lds-read-prefetch` placement: tile t+1's wait, barrier and reads before tile t's MFMAs (`lrp=1`) / after 2, 4 or 6 of its 8 MFMAs | `c10_xm` | +0.12 / +0.09, +0.06, +0.04 |
| Weight tiles at entry / lookahead: 2 / 3, 4 / 4, 5 / 5, 3 / 4 | final config | +0.02, +0.09, +0.28, +0.10 |
| Issue orders that put weight tiles 1–2 behind activation tile 0 (7 orders, e.g. `A0 \| P B0 A1 B1 A2 B2 B3 B4`) / weight tiles 3–4 in the prologue among or after the activation tiles (3 orders) | final config | +0.16 to +0.39 / +0.07 to +0.31 |
| Weight tile t+3 issued after tile t's wait (`aw=post`) | final config | +0.007 |
| Activation tiles 3 or 4 ahead instead of all in the prologue | final | +0.12, +0.09 |
| Weight-load policies `nt sc0`, `nt sc1`, `sc0 sc1 nt`, `sc1` / none | final / `c10_xm` | ±0.000, ±0.000, +0.004, +0.09 / +0.08 |
| Activation-load policy `sc0` / `sc1` | final | +0.004 / +0.01 |
| Token tiles of a weight block 128 workgroups apart on the same XCD | final | +0.003 |
| Conflict-free contiguous LDS read addresses (diagnostic, wrong output) | `c11_ws` / 4-wave no-load | +0.02 / +0.005 |

## Validation

Per round5/README, on GPU 7 ([checks/chk_all.json](results/checks/chk_all.json)) and again in every timed run on all 80 slots: every chain row, ablation, tried kernel and FlyDSL call passes the strict FP32 probe (relative L2 0.001656, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), is bitwise deterministic over 20 launches, and fails the wrong-weight-scale control (scales rolled by one byte: relative L2 0.83 expanded, 1.17 compact). Every hand-patched row except the K-half split is bitwise equal to the production `hipb_mm` output (`7ae5394190f6cca4`); the K-half split sums the two K halves separately (`749c83db…`, strict probe passes). Controls on the final kernel: rotated accumulators fail (relative L2 1.41), a poisoned store fails (NaN), and a forced guard failure traps ([checks/force.log](results/checks/force.log)), so passing builds took the fast path in every workgroup.

## Timing gate

GPU 6 at 0% GFX activity and 297,766,912 B VRAM before and after every run; `amd-smi process` sampled every 2 s during each run: foreign VRAM 0 and foreign GFX time growth 0 in every run ([idle](results/idle)). The gate script was corrected during this study: our own process, sampled while exiting (`/proc` already gone, owner unknown), was counted as foreign; PIDs seen with our uid in the same run are now ours, and the remaining unknown PIDs have 0 VRAM and 0 GFX time. FlyDSL tuned 5.020–5.039 µs in the final runs (max step 0.4%). Power 648–655 W median in the final runs (1000 W cap), shader clock median 2192–2194 MHz.

## Files

- [patches/fast128.py](patches/fast128.py): fast-path emitter (options in its docstring: `wr`, `wt`, `kw`, `map`, `pre`, `la`, `aw`, `ord`, `lb`, `cs`, `sp`, `st` = `nt`/`plain`/`wide`/`wident`/`lds`, `a1`, `vacc`, `nops`, `lgp`, `lrp`, `fil`, `wpol`, `bpol`, controls and diagnostics `neg`, `force`, `dno`, `dmf`, `dlr`, `dlc`, `empty`, `stamp`); [patches/chain.sh](patches/chain.sh): chain rows, ablations, tried kernels, controls, diagnostics; [patches/specs.sh](patches/specs.sh), [patches/chk.sh](patches/chk.sh): manifests of the final runs and the validation run; input `k/w2t64.s` = the generated [cfg/ga2d256n4.yaml](cfg/ga2d256n4.yaml) kernel (`3569554a…`).
- Generation and capture: [patches/mkcfg.py](patches/mkcfg.py), [patches/gen.sh](patches/gen.sh), [patches/gen_all.sh](patches/gen_all.sh), [patches/mkcap.sh](patches/mkcap.sh), [patches/cap_all.sh](patches/cap_all.sh), [patches/import_lib.py](patches/import_lib.py), `cfg/`.
- Harness: [patches/paired.py](patches/paired.py) (s5120's, plus `tstamp2` mode for `stamp=1` records), [patches/mk.py](patches/mk.py) (flags `diag`, `neg`, `w4`; `cap:NAME`; `fly:NAME`), [patches/launch_bridge.py](patches/launch_bridge.py), [patches/timed.sh](patches/timed.sh), [patches/gate.py](patches/gate.py), [patches/idle.sh](patches/idle.sh), [patches/gated.sh](patches/gated.sh).
- Diagnostics: [patches/sx_map.py](patches/sx_map.py), [patches/fly_abl.py](patches/fly_abl.py) + [patches/fly_run.sh](patches/fly_run.sh), [patches/fly_dump.py](patches/fly_dump.py), [patches/att.sh](patches/att.sh), [patches/att_loop.py](patches/att_loop.py), [patches/pmc.sh](patches/pmc.sh), [patches/chainsum.py](patches/chainsum.py).
- Results: [results/runs](results/runs) (base1, flyabl1, tune1, t1–t12, final-r1–r3), [results/ts](results/ts) (ts1–ts4, tsf), [results/checks](results/checks), [results/att](results/att), [results/pmc](results/pmc), [results/flyasm](results/flyasm) (FlyDSL best-config ISA), [results/idle](results/idle).
