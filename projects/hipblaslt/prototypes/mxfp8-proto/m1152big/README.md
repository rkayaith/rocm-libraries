# m1152big: M=1152 N=8192 / N=16384 K=5120 — hand-written kernels 11.2 µs and 20.9 µs faster than FlyDSL's best config (MI350X)

PyTorch `Y[T,1152] = X[T,5120] · W[1152,5120]ᵀ` with T=8192 and T=16384 (H1=5120, H2=1152). hipBLASLt problem dimensions: **M=1152** (weight rows, A), **N=8192 / 16384** (tokens, B), **K=5120** (40 K tiles of 128). MXFP8 E4M3 with UE8M0 scales (1x32 activation, 32x32 weight blocks), BF16 output.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 4 (PCI `0000:88:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1152big` (round7/env image `df83b293…`): hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`, asmlab `62827327` with the round-7 shape fixture; runner [rt.py](patches/rt.py) and scripts from round8/coverage.

## Answer

- **M=1152 N=8192 K=5120: 56.38 µs against FlyDSL's best config 67.60 µs: −11.22 µs (−11.49 to −11.18)** in three paired runs; against hipbmm default 64.48 µs: −8.37 (−8.39 to −8.11); against FlyDSL's production call (`8w_256x256x128_1x4`) −11.55.
- **M=1152 N=16384 K=5120: 102.11 µs against FlyDSL's best config 123.31 µs: −20.85 µs (−21.21 to −20.64)**; against hipbmm default 127.38 µs: −24.74 (−25.34 to −24.05); against FlyDSL's production call (`t128x192x128_w1x4_nb3_sk1_bd1_xcd`) −23.47.
- Both kernels are hand-written assembly from new emitters ([emitq.py](patches/emitq.py); the chain rows from [emitm.py](patches/emitm.py) and [emitn.py](patches/emitn.py)), spliced into a generated TensileLite kernel's argument layout. Coverage lost here (+18.4 / +26.4 µs) because big8k's MT256x256 persistent design needs M % 256 == 0; M=1152 = 4.5 × 256.
- The design that wins: a **288-row weight tile** (M = 4 × 288) with **2 × 2 waves of 144 rows × (TT/2) tokens**, both operands shared through LDS by LDS-DMA (each weight row block and each token row is read from L2 once per workgroup and by two waves from LDS). N=8192: 288 × 128 tiles (4 × 64 = 256 workgroups, one per CU), 3 LDS stages of 52 KB. N=16384: 288 × 256 tiles (256 workgroups), 2 stages of 68 KB, 288 accumulators per wave (256 AGPRs + 32 VGPRs).
- Every kernel, including hipbmm and FlyDSL, runs at the 1000 W cap. Under the cap the time is set by energy per call, and the energy follows the bytes moved from L2 and through LDS per MFMA: the 288-row tiles move 32 % fewer L2 bytes per MFMA than the balanced 144 × 256 tile. Sustained, the finals take 89k (N=8192) and 169k (N=16384) cycles per call against FlyDSL's 130k and 190k.
- What is left: per wave ~23 % (N=8192) and ~18 % (N=16384) of the time is LDS-DMA instructions waiting for an issue slot in the memory pipeline (per CU ~24 B/clk from L2 at N=8192, ~17 B/clk at N=16384, where two 68 KB stages limit the data in flight); the rest is MFMA. Ideas tried and their Δ are in the table at the end.

## Method

- **Binding.** asmlab graph replay through [rt.py](patches/rt.py) (round8/coverage runner): every slot has its own activations, activation scales, weights and weight scales (`RT_XROT`), at least 400 MiB rotated per variant (run 1: 9 slots = 424 MiB at N=8192, 5 slots = 442 MiB at N=16384; runs 2 and 3: 12 and 16 slots, up to 1413 MiB); `slot_check` in each JSON lists the distinct X / W / SW pointers. The hand-written kernels and FlyDSL read the same activation bytes and preshuffled weight bytes per slot (asserted), FlyDSL with its own 32x32 weight-scale tensors; hipbmm default replays a fresh production `hipb_mm` capture with the row-major weights.
- **Timer.** 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Three paired runs per shape with different slot counts ([u1](results/u1-8192_5120_1152.json), [u2](results/u2-8192_5120_1152.json), [u3](results/u3-8192_5120_1152.json); [u1](results/u1-16384_5120_1152.json), [u2](results/u2-16384_5120_1152.json), [u3](results/u3-16384_5120_1152.json)); µs = median over runs, Δ = median (range) of the per-run paired Δs ([chainsum.py](patches/chainsum.py)). Relaxed coordinator gate PASS in every run (GPU 4 at 0 % and baseline VRAM before and after, amd-smi sampled every 2 s, no foreign VRAM or GFX activity; records in [idle/](results/idle)). Power median 1000 W in every run, GFX clock median 1.61–1.85 GHz.
- **FlyDSL best.** The production call plus the [flysweep.py](patches/flysweep.py) neighbours and the leaders of a 50-name screen ([specs/flyall.txt](specs/flyall.txt), [fsw8](results/fsw8.json), [fsw16](results/fsw16.json); `mxpsh` names and some `bmm` names are rejected by FlyDSL at M=1152): per run the fastest validated FlyDSL config is the reference.
- **Validation** ([chk-8192](results/chk-8192_5120_1152.json), [chk-16384](results/chk-16384_5120_1152.json), [neg-8192](results/neg-8192_5120_1152.json), [neg-16384](results/neg-16384_5120_1152.json)): strict probe on every slot (relative L2 < 5e-3 and every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equality with the production output, 300 launches cycling over the slots compared bitwise with the production output, negative control (weight scales rolled by one byte), and the strict check again inside every timing run. gfx950 software hazards: every kernel is padded and scanned with round8/hazsweep's [hazscan.py](patches/hazscan.py) (`fix`, then `scan`: 0 sites; per-kernel fix/scan lines in [hazscan-summary.txt](results/hazscan-summary.txt), 113 kernels, 0 sites).

## Chain: M=1152 N=8192 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT128x320x128 (`MIWT4_10`, 2 × 2 waves of 64 rows × 160 tokens), DTL A/B, PGR2, StreamK kernel with grid 234 (= tiles, 22 CUs idle) | shipped library | 64.48 | |
| Hand-written base: [`balanced-tile-m1152`](#balanced-tile-m1152) (144 × 256 tile, one per CU) with tokens loaded straight to VGPRs in the MFMA layout, weights by LDS-DMA, [`weight-sharing-xcd-map`](#weight-sharing-xcd-map), [`whole-line-output-store`](#whole-line-output-store) | hand-written assembly | 69.66 | +5.18 (+5.07 to +6.63) |
| + [`whole-row-activation-copies`](#whole-row-activation-copies): each token load reads 8 whole 128-byte rows, transposed to the MFMA layout through a per-wave LDS scratch | hand-written assembly | 60.10 | −9.55 (−10.93 to −9.45) |
| + [`operand-sharing-2x2`](#operand-sharing-2x2): 288 × 128 tile, 2 × 2 waves of 144 × 64, both operands LDS-DMA, 3-stage [`lds-ring`](#lds-ring) | hand-written assembly | **56.38** | −4.01 (−4.07 to −3.73) |
| FlyDSL production call `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_1x4` | AITER `78f41670` | 67.92 | final − this: −11.55 (−11.55 to −11.29) |
| FlyDSL best per run: `8w_…_3x4` 67.14, `8w_…_2x4` 67.60, `8w_…_3x4` 67.91 | AITER | 67.60 | final − this: **−11.22 (−11.49 to −11.18)** |

Per run (µs): final 55.96 / 56.38 / 56.42; hipbmm 64.35 / 64.48 / 64.79. Every row is bitwise equal to the production output (`43e1f00f44d410bf` on slot 0). Ablations in the same runs: the final with a linear workgroup map +2.34 (+2.28 to +2.51); with 2 LDS stages instead of 3 +11.04 (+10.86 to +11.61).

## Chain: M=1152 N=16384 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT128x320x128 as at N=8192, grid 468 | shipped library | 127.38 | |
| Hand-written 144 × 256 tile (the N=8192 chain's second hand-written row), 512 workgroups | hand-written assembly | 118.54 | −8.34 (−8.84 to −7.96) |
| + [`prefetch-across-persistent`](#prefetch-across-persistent): 256 workgroups × 2 tiles, the K stream continues into the next tile | hand-written assembly | 117.87 | −0.88 (−1.11 to −0.64) |
| + [`operand-sharing-2x2`](#operand-sharing-2x2): 288 × 256 tile (one per CU, so no second tile), 2 × 2 waves of 144 × 128, 2 LDS stages of 68 KB | hand-written assembly | 105.70 | −11.94 (−12.17 to −11.76) |
| + [`late-second-barrier`](#late-second-barrier): weight read-ahead of 1 row block, the barrier that publishes the next K tile's copies at the last block | hand-written assembly | **102.11** | −3.60 (−3.63 to −3.28) |
| FlyDSL production call `flydsl_bmm_mxfp8_mfma_t128x192x128_w1x4_nb3_sk1_bd1_xcd` | AITER | 125.51 | final − this: −23.47 (−23.86 to −23.33) |
| FlyDSL best per run: `t128x192x128_w1x4_nb2_sk1_bd1_xcd` 122.68 / 123.31, `…_nb2_sk1_bd1` 124.42 | AITER | 123.31 | final − this: **−20.85 (−21.21 to −20.64)** |

Per run (µs): final 102.04 / 102.11 / 103.56; hipbmm 127.38 / 126.85 / 127.62. Every row is bitwise equal to the production output. Ablation in the same runs: linear workgroup map +9.46 (+8.53 to +9.57).

## FlyDSL and hipbmm on these shapes

- FlyDSL 8w (`aiter/ops/flydsl/gemm_a8w8_mxfp8_8wave.py` lines 16–25): 256 × 256 block tile, 8 waves, both operands through LDS in 4 buffers each, MFMA_Scale 16x16x128. At M=1152 it needs 5 row tiles (the last half empty): 160 workgroups at N=8192 (96 CUs idle), 320 at N=16384.
- FlyDSL bmm (`aiter/ops/flydsl/batched_gemm_a8w8_gfx950.py` lines 50–51, 67): `t128x192x128_w1x4_nb2_sk1_bd1_xcd` = 128 tokens × 192 weight rows, 4 waves along the weight rows (48 rows each), weights preshuffled straight to registers one K tile ahead (`bd1`), tokens through a 2-buffer LDS ring, XCD order: 768 tiles = 3 per CU.
- hipbmm: MT128x320 with 2 × 2 waves, both operands DirectToLds, 234 / 468 workgroups (11 % more output per busy CU than a balanced split, 22 CUs idle at N=8192).
- The 50-name screen: N=8192 8w 1x4…4x4 67–68 µs, 8w Ax0 73 µs, `t128x192…` 68–81, `t256x128…sps` 76, `t96x128…` 91; N=16384 `t128x192…nb2` 123–125, 8w 2x4…4x4 133–137, 8w Ax0 148.

## Power and clock

Sustained replay ([pf8](results/pf8.json), [pf16](results/pf16.json); each variant's graph for 3 s, medians over the last 2 s, forward and reverse order):

| Kernel | µs | W | GFX MHz | cycles per call |
|---|---:|---:|---:|---:|
| N=8192 hipbmm default | 64.4–64.8 | 1000 | 1753–1784 | ~114k |
| N=8192 base (direct token loads) | 70.8–71.6 | 1000 | 2030–2066 | ~146k |
| N=8192 + whole-row token loads | 59.8–60.2 | 1000 | 1643–1658 | ~99k |
| N=8192 final | 56.0–56.3 | 1000 | 1573–1587 | ~89k |
| N=8192 FlyDSL `8w 2x4` / `3x4` | 67.4–68.1 | 1000 | 1914–1926 | ~130k |
| N=16384 hipbmm default | 127.3–127.4 | 1000 | 1729–1746 | ~221k |
| N=16384 144 × 256 / persistent | 117.9–119.1 | 1000 | 1607–1628 | ~192k |
| N=16384 288 × 256 (first) | 106.0–106.2 | 1000 | 1771–1780 | ~188k |
| N=16384 final | 102.4–102.9 | 1000 | 1646–1648 | ~169k |
| N=16384 FlyDSL `t128x192…nb2…xcd` / `…nb2` | 123.7–125.0 | 1000 | 1540–1552 | ~191k |

At the cap, a kernel is faster either with fewer cycles at a similar clock or with a higher clock at a similar cycle count (lower energy per cycle): the 288 × 256 tile kept the cycle count of the 144 × 256 tile but ran 150 MHz faster (fewer bytes per MFMA); the late second barrier cut 10 % of the cycles.

## Steps

### `balanced-tile-m1152`

New (FlyDSL and hipbmm leave CUs idle or tiles partly empty at M=1152). M=1152 = 8 × 144 and 1152 × 8192 / 256 CUs = 144 × 256 outputs per CU: tile 144 weight rows × 256 tokens, one per CU, 4 waves of 64 tokens × all 144 rows (9 × 4 MFMA 16x16x128 per K tile). 144-row tiles start in the middle of a 32-row scale group for odd row tiles: the five weight-scale dwords per K-tile pair are realigned with `v_perm_b32` and a per-tile selector (`0x06030401` for odd tiles). Output rows of a tile are 288 bytes per token (32-byte aligned), stored as contiguous 288-byte runs per token through a per-wave LDS staging area. Tokens in the base row: straight to VGPRs in the MFMA layout (lane (q,p) = token row p, K chunks q and q+4), which makes every group of four lanes read four different rows: 49 µs for the token loads alone against 30.7 µs for the same bytes in whole-row order (diagnostics `dgtok` / `dgtokfl`, [t6](results/t6.json)).

### `whole-row-activation-copies`

FlyDSL copies whole activation rows into LDS (and big8k does it with LDS-DMA). Here first with VGPR loads: every `buffer_load_dwordx4` reads 8 whole 128-byte rows (lane l: row l>>3, chunk l&7), each wave writes its 64 rows to a private 8 KB LDS scratch (16-byte chunks XOR (row>>1)&7, conflict free) and reads them back in the MFMA layout into AGPRs one K tile ahead. −9.55. A lane-exchange variant without LDS (whole-line loads with quads of four rows, fixed with `v_cndmask` + `row_ror:8` DPP) did not help: the TA cost follows the number of rows a lane quad touches (45 µs tokens alone, [t7](results/t7.json)). In the final kernels the tokens go by LDS-DMA (8 rows × 128 bytes per instruction, swizzled), shared by two waves.

### `operand-sharing-2x2`

New for this shape (hipbmm's MT128x320 uses 2 × 2 waves with both operands in LDS too; FlyDSL bmm loads the weights per wave to registers). A tile of 288 weight rows (M = 4 × 288; 32-row aligned, so only waves with wr = 1 need the scale realignment) and 2 × 2 waves of 144 rows × TT/2 tokens. Each weight row block is copied once per workgroup and read by the two waves with the same wr; each token row once and read by the two waves with the same wc. Per CU the L2 → LDS bytes per MFMA drop by 32 % against the 144 × 256 tile (N=16384: 2.79 MB per CU instead of 2 × 2.05 MB) and the LDS bytes per MFMA by 34 %. Stage = one K tile: weights 36 KB (preshuffled 2 KB row blocks: 9 × 1 KB pieces per wave), tokens 32 KB (N=16384) or 16 KB (N=8192). Two barriers per K tile: at the start (every wave has finished K tile t−1: the copies of t+S−1 go into its stage) and at block B2 (the copies of t+1 have landed: token reads of t+1 into the second register buffer, weight reads cross into t+1). N=8192: 288 × 128, 3 stages (156 KB); with 2 stages it is +11.0 µs. N=16384: 288 × 256 needs 288 accumulators per wave (row blocks 0–7 in `a[0:255]`, row block 8 in VGPRs) and 2 stages (136 KB).

### `lds-ring`

FlyDSL's 2–4 buffer LDS rings. Here the stage count is set by LDS capacity: 3 × 52 KB at N=8192, 2 × 68 KB at N=16384. Copies of K tile t+S−1 are issued one per MFMA slot after the first barrier of K tile t; every M0 write stays next to its LDS-DMA load (one item), since another copy stream interleaved between them used the wrong M0 (the first version of the token-early variant failed this way).

### `lds-read-prefetch`

Weight row blocks are read R blocks ahead into an NS-slot register ring (R=2, NS=4 at N=8192; R=1, NS=3 at N=16384), tokens a whole K tile ahead into a second register buffer.

### `weight-sharing-xcd-map`

big8k's map adapted: XCD x = wg % 8 owns token tiles x · NT/8 …, all 4 row tiles of them on the XCD (row tile fastest), so every activation row is read from HBM by one XCD and the weights (5.9 MB) by every XCD. Linear map: +2.34 µs (N=8192), +9.46 µs (N=16384). The opposite assignment (XCD = row tile, tokens read by every XCD) was +8.9 µs on the 144 × 256 base ([t2](results/t2.json)).

### `whole-line-output-store`

Output BF16 staged per wave in LDS (32 tokens × 288 bytes per round) and stored as contiguous 288-byte runs per token (`buffer_store_dwordx4`, 9 per round). The 288-byte runs start on 32-byte boundaries (144-row tiles); lines shared by two tiles are written by workgroups on the same XCD.

### `prefetch-across-persistent`

big16k's name (FlyDSL launches one workgroup per tile). Only on the 144 × 256 row at N=16384 (2 tiles per workgroup, [emitn.py](patches/emitn.py)): −0.88. The 288-row tiles are one per CU at both shapes.

### `late-second-barrier`

New. With 2 stages the copies of K tile t+1 can only start when K tile t−1 is fully read (first barrier of t) and must land before the second barrier of t. Reading the weights only one row block ahead (R=1) moves the second barrier from block 6 to block 8 of the 9 row blocks, i.e. 2 more row blocks (~500 cycles) for the copies: −3.60 µs, 10 % fewer cycles per call.

## Where the time goes now

Thread trace (rocprofv3 ATT, eager, ~2.0 GHz, one shader engine's waves; [att/](results/att)): per wave, cycles by instruction class (issue to next issue; MFMA pipe busy = MFMAs × 32).

| | N=8192 final | N=16384 final |
|---|---:|---:|
| wave lifetime | 82k | 158k |
| MFMA pipe busy (MFMAs × 32) | 46k (1440) | 92k (2880) |
| MFMA issue + dependency stall | 29.0k | 69.8k |
| LDS-DMA copy issue (stalled) | 24.8k (19.4k) | 36.1k (28.1k) |
| `vmcnt` waits | 0.3k | 8.1k |
| scale loads (stalled) | 4.2k (2.8k) | 8.6k (6.8k) |
| LDS reads / writes | 7.6k | 10.2k |
| SALU / VALU | 6.0k / 2.7k | 7.6k / 5.1k |
| barriers | 4.0k | 4.1k |

Reading: the remaining non-MFMA time is the memory pipeline. LDS-DMA copies wait for issue slots: per CU about 24 B/clk arrive from L2 at N=8192 (2.13 MB per CU in 89k cycles), close to the ~20–24 B/clk that loads alone reach on this machine (round8/big8k: 49 µs for 2.56 MB per CU); at N=16384 2.79 MB per CU in 169k cycles (~17 B/clk), limited by the 68 KB in flight that 2 stages allow (diagnostics on the first 288 × 256 kernel, sustained: data movement alone 85.9 µs; the same with every workgroup reading the same, L2-resident tiles 58.4 µs; [p5](results/p5.json), [p6](results/p6.json)). Under the 1000 W cap every byte also costs clock: N=8192 runs at 1.58 GHz.

Open lead (not built): at N=16384 more data in flight needs LDS stages smaller than a K tile. 160 KB holds 2.35 K tiles of 68 KB; a ring of 2 KB slots with per-K-tile static placement (the unrolled code knows every slot) would let the next-but-one K tile's copies start as each slot frees. The wave-dependent part of the addresses (row half wr, token half wc) then no longer sits in a base register, so every read and copy needs a select (`s_cselect` + `v_add`). The token-early variant (more data in flight within the 2-stage scheme) gained nothing because the copy-issue stalls rose by as much as the waits fell, so the value of this is uncertain.

## Tried, not kept (paired; same runs as the compared kernel)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| Tokens straight to VGPRs, half-line layout (the base row) vs whole-row loads + LDS transpose | N=8192 144 × 256 | +9.55 | chain |
| Whole-line token loads with an in-register lane exchange (`v_cndmask` + DPP `row_ror:8`), quads of four rows | N=8192 144 × 256 | +9.6 vs the LDS transpose | t8 |
| `nt` / `sc1` token loads; `nt` / `sc0` / `sc1` weight copies | N=8192 144 × 256 | +16.0 / +14.0; +3.1 / +1.7 / +0.1 | t5 |
| XCD map by row tile (weights XCD-local, tokens read by every XCD) | N=8192 144 × 256 | +8.9 | t2 |
| Weight copies per K tile (4 + 2 per wave, 4 stages) instead of per K-tile pair (8 stages) | N=8192 144 × 256 | +0.5 | t10 |
| `tail-overlap` (last 1–2 K tiles token half by token half, half-0 store under half-1 MFMAs) | N=8192 / N=16384 144 × 256 | ±0.0 / +0.4 | t10, t11 |
| 2 instead of 3 LDS stages | N=8192 final | +11.04 | chain ablation |
| Two copies per MFMA slot instead of one | N=8192 288 × 128 | +4.5 | t14 |
| Weight read-ahead 2 / 3 / 4 blocks; second barrier at block 8 | N=8192 288 × 128 | ±0.7; +0.8 | t17, t19 |
| Token copies one K tile earlier (into the token half of the stage freed after the token reads) | N=16384 288 × 256 | +5.5 (copy-issue stalls 30k → 53k cycles per wave, `vmcnt` waits 24k → 6k) | t13 |
| Copies 2 / 3 / 17 per MFMA slot; one copy every 2 / 3 slots | N=16384 288 × 256 | −0.4 / +1.0 / +1.7; −1.0 / +2.3 | t15, t16, t20 |
| 8 waves (2 per SIMD, 144 × 64 each, 256 registers per wave, FlyDSL 8w's arrangement; [emitw.py](patches/emitw.py)) | N=16384 final | +2.18 / +2.26 (10 % fewer cycles in the eager trace, but 1.56 GHz instead of 1.70 under the cap: more LDS bytes per MFMA) | w8p1, w8p2 |
| Split K into halves for N=8192 with the 288 × 256 tile | not built | estimated ≤ −2 µs: needs a workspace reduction of 37.7 MB and is not bitwise equal | — |

## Notes and pitfalls

- LDS-DMA (`buffer_load_… lds`) adds the instruction's immediate offset to the LDS address as well as to the global address: a K offset in `offset:` moved the token rows inside LDS (first 288 × 256 kernel: all outputs wrong). K offsets go into the buffer base.
- Two interleaved copy streams must not split an `s_add_u32 m0` from its LDS-DMA load (each copy is one emitter item).
- The scale group of a 144-row tile at an odd row tile starts mid group: realigned with `v_perm_b32` (selector per tile or per wave).
- vmcnt counts the stores too; the emitters simulate the issue order of each wave for every `vmcnt` / `lgkmcnt`.
- Coordinator NOTE: hazsweep's fault window on GPU 7 (10:00–10:45 UTC): every GPU-7 check from that window was re-run (c4…c20 and the final chk/neg logs are after it).

## Artifacts

- [patches/](patches): emitters [emitq.py](patches/emitq.py) (finals: `TT=128 N=8192 R=2 NS=4` and `R=1 NS=3`), [emitn.py](patches/emitn.py), [emitm.py](patches/emitm.py), [emitw.py](patches/emitw.py); [build_final.sh](patches/build_final.sh) (chain rows, finals, ablations), [mk.sh](patches/mk.sh) (emit + hazscan), [q.sh](patches/q.sh), [runs.sh](patches/runs.sh), [shape.sh](patches/shape.sh), [timed.sh](patches/timed.sh), [att.sh](patches/att.sh), [pmc.sh](patches/pmc.sh), [dump.sh](patches/dump.sh), [cmpm.py](patches/cmpm.py), [cmpq.py](patches/cmpq.py), [chainsum.py](patches/chainsum.py), harness files from round8/coverage.
- [specs/](specs): chain and FlyDSL lists per shape; [results/](results): timing, check, ptime, gate records, thread-trace and counter summaries. Kernels (`.s`) are not committed; `build_final.sh` regenerates them from big8k's template (`ext/big8k-tmpl.s` = round8/big8k `kernels/tmpl.s`).
- Remote: `round7/m1152big` on the MI350X host (captures, raw traces, kernels).
- Published as [`09ff92fdffa`](https://github.com/rkayaith/rocm-libraries/commit/09ff92fdffa110bb9a17e4037c0efc2dd6a2a6ab) "mxfp8-proto: m1152big" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto` (parent `48764217543`), under `projects/hipblaslt/prototypes/mxfp8-proto/m1152big/` (this file as README.md, emitters, scripts, specs, results; no `.s`).
