# bigload: what limits per-CU load issue in the large-N persistent kernels, and three epilogue/scale steps (MI350X)

First shape M=8192 N=8192 K=1280 (hipBLASLt problem dimensions; PyTorch `Y[8192,8192] = X[8192,1280] · W[8192,1280]ᵀ`, T=8192, H1=1280, H2=8192), MXFP8 E4M3 with UE8M0 scales, BF16 output. Starting point: round8/bigstore's final `c6` (hand-written persistent MT256x256 kernel from `emit8.py`, 256 workgroups × 4 tiles, `k-order-snake`, `burst-store-writeback`; commit `574c5f1477`). Then the 11 other `emit8` large-N shapes (bigstore's kept kernel per shape) and M=1152 N=8192/16384 K=5120 (round8/m1152big's `emitq.py` finals).

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). All timing, profiling, checks, diagnostics and microbenchmarks on physical GPU 4 (PCI `0000:88:00.0`); shared GPU 7 not used for running kernels. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-bigload` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round-7 shape fixture. Runner [rt.py](patches/rt.py) (bigstore's, plus `RT_ORDER` from round8/retime48: the production variant is wrapped as `sacL, prod, sacR` with sacrificial copies of a validated kernel on both sides, in both pass directions; FlyDSL configs that FlyDSL rejects are dropped from the order). Every timing run: relaxed coordinator gate ([gate.py](patches/gate.py): GPU idle and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run; PASS in every run reported), every slot with its own W, SW, X and SX (`RT_XROT=1`, ≥ 0.6 GB rotation), variant order rotated between runs ([mrun.sh](patches/mrun.sh), [xrun2.sh](patches/xrun2.sh)).

## Answer

- **M=8192 N=8192 K=1280: 92.70 µs against FlyDSL's best config 118.98 µs: −26.28 µs (−26.71 to −24.54)** in five paired runs (slots 32/24/40/32/32, five orders); bigstore's final `c6` measured 94.46 in the same runs (−24.39 vs FlyDSL best). Cycles per call at the cap 136.5–137.1k → 132.7–132.9k ([pt10](results/pt10.json)). Output bitwise equal to `c6` (not to production: the snake reverses K order in odd tiles).
- **What limits per-CU load issue** ([microbenchmarks](#per-cu-load-path-microbenchmarks)): not instruction count or TA rate. A CU streams 64 B/clk from L2 with `buffer_load_dwordx4` to VGPRs, `global_load_dwordx4` or `buffer_load_dwordx4 … lds` alike (58–64 B/clk); the cost is ~2 clk per 128-byte line touched (16 lines per KB instruction: half rate) and 4 lanes/clk for `dwordx2`/`dwordx4` (8 for `dword`), so 1 KB contiguous `dwordx4` per instruction is already the cheapest form, and both of our operands use it (weights 1 KB contiguous, tokens 8 whole 128-byte rows). The per-CU in-flight limit is ~23 KB for VGPR loads and ~30 KB for LDS-DMA (HBM latency ~955 clk at 2.18 GHz), unloaded L2 hit latency ~220 clk, and `ds_read_b128` runs at up to 256 B/clk/CU in parallel with full-rate loads. Our kernel needs ~1.1k TA cycles per K step per CU against ~3.4k cycles per K step at the cap, so the load-issue stalls in the thread trace are queueing behind bursts (stores, tile boundaries), not a throughput limit.
- **At the 1000 W cap the time follows energy and cycles about half each**: an `s_sleep` diagnostic adding 8.5k idle cycles per call cost +2.8 µs (the clock rose 3 %). Changes that removed eager-mode stall cycles but no work (L2 prefetch of the next weight tile, token copies spread into the next K step, precise `lgkmcnt`) measured 0 to +1 µs at the cap. What helped removed instructions or work from the CU's queues: 4 KB store rounds, batched conversion, token scales loaded once per workgroup, no `v_accvgpr_read` in the half-1 burst.
- **FlyDSL issues more memory instructions per MAC**: `flydsl_mxpsh_128x256x128_…_w0_x4` per wave per K tile: 8 `buffer_load_dwordx4` (weights, preshuffled to VGPRs), 4 `buffer_load_dwordx4 … lds` (tokens), 2 `buffer_load_dword … lds` (scales), 16 `ds_read_b128`, 6 `ds_read2st64_b32`, 32 MFMAs; per 256×256×128 of work 112 VMEM instructions and 100 KB. Ours: 64 `dwordx4` and 8 scale `dword` (was 20 before `shared-token-scales`) for 64 KB + scales (the snake drops 4 of 10 token K tiles per tile). FlyDSL stores BF16 with 128 `buffer_store_short` per wave per tile ([disassembly](results/fly/mxpsh_w0x4.dis)).
- **Other large-N shapes** (same emitter, same three steps; [table](#other-shapes)): faster on 10 of 11, e.g. M=8192 N=16384 K=1280 −3.69, M=25600 N=16384 K=6144 −8.32, M=25600 N=8192 K=6144 −6.65, M=4096 N=16384 K=1280 −1.73, M=1792 N=16384 K=5120 −2.05; M=1792 N=8192 K=5120 +0.37 (keep bigstore's kernel there). M=1152 N=8192/16384 K=5120 (`emitq.py`, one tile per workgroup): a lean final epilogue measured +0.04 / −0.06 (not kept).
- **Main remaining lead (not built): per-XCD clock imbalance at the cap.** amd-smi per-XCD clocks during sustained runs on GPU 4: XCD3 is the slowest for every kernel (ours 1336–1360 MHz vs XCD6 1475–1500; prod 1712–1727 vs 1851–1865; FlyDSL `8w_1x0` 1457–1475 vs 1622–1642); uncapped all XCDs run within 1 %. Static round-robin workgroup placement (every kernel, FlyDSL included) makes the slowest XCD bound the kernel. Diagnostic: XCD3's workgroups doing half their tiles −4.0 µs vs the same for XCD6 −2.9 µs, so the XCD3 bottleneck share is ~1.1 µs. A dynamic whole-tile queue cannot rebalance this (simulation below); K-split stealing breaks bitwise determinism; the deterministic form (slow-XCD workgroups hand whole 16-token blocks of their last tile to fast-XCD workgroups, decided from in-kernel clock measurement) is bounded at ~1.5–2 µs before its extra weight loads.

## Chain (M=8192 N=8192 K=1280, paired)

asmlab graph replay through `rt.py`, 30 samples × 5 replays, 4 forward/reverse passes; five runs [chain1](results/chain1.json)…[chain5](results/chain5.json) (slots 32/24/40/32/32, order rotations 0/4/8/11/2; [chainsum.txt](results/chainsum.txt), [csum.py](patches/csum.py)). µs = median over runs, Δ = median (range) of per-run paired Δs. Power median 1000 W and GFX clock median 1514–1537 MHz in every run. FlyDSL calls read the same activation and preshuffled weight bytes per slot (FlyDSL's own scale formats).

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (Origami MT256x256x128, StreamK grid 256) | shipped library | 123.43 | |
| round8/bigstore final `c6`: hand-written persistent MT256x256 (big8k chain + `k-order-snake` + `burst-store-writeback`) | hand-written assembly | 94.46 | −28.61 (−28.98 to −28.16) |
| + [`short-store-rounds`](#short-store-rounds) and [`pipelined-output-conversion`](#pipelined-output-conversion) (new) | hand-written assembly | 93.45 | −1.11 (−1.32 to −0.85) |
| + [`shared-token-scales`](#shared-token-scales) (FlyDSL-style) | hand-written assembly | 93.05 | −0.26 (−0.40 to −0.12) |
| + [`vgpr-half-accumulators`](#vgpr-half-accumulators) (new) | hand-written assembly | **92.70** | −0.36 (−0.58 to −0.09) |
| FlyDSL default call (`flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1`, production AITER path) | AITER `78f41670` | 118.98 | final − this: −26.28 (−26.72 to −24.56) |
| FlyDSL best per run: best of the default call, `8w_…_1x0` / `_2x0` / `_4x0`, `mxpsh 128x256x128 w2_x4` / `w0_x4` | AITER | 118.98 | final − this: **−26.28 (−26.71 to −24.54)** |

Per run (µs): final 93.52 / 92.70 / 92.69 / 93.11 / 92.60; FlyDSL best 118.06 (`w0_x4`) / 118.98 (default call) / 119.40 (`w2_x4`) / 119.41 (`w0_x4`) / 117.78 (default call). Split of the first step (two further paired runs [chain6](results/chain6.json), [chain7](results/chain7.json)): 4 KB staging rounds alone on `c6` −0.73 / −0.87, then the batched conversion with precise waits −0.13 / −0.35.

Leave-one-out on the final (same five runs): without `shared-token-scales` +0.31 (+0.25 to +0.55); without precise `lgkmcnt` −0.01 (−0.38 to +0.21, neutral: kept in the final kernel only because it was measured that way); pipelined but unbatched conversion and no `vgpr-half-accumulators` +0.35 (0.00 to +0.61); 8 KB staging rounds (bigstore's) with the batched conversion +1.50 (+1.10 to +2.07).

Sustained replay ([pt10](results/pt10.json), 4 s per variant, forward and reverse): `c6` 94.0–94.3 µs at 1447–1459 MHz (136.5–137.1k cycles), final 92.2–92.4 at 1436–1441 MHz (132.7–132.9k), FlyDSL `mxpsh w0_x4` 118.4–118.5 at 1567–1568 MHz (185.6k), prod 225k; all at 1000 W.

## Steps

All from [emit8.py](patches/emit8.py) options on bigstore's `c6` (`GRID=256 TAILH=2 WPOL= STNT=sc1 SNAKE=1 H1POL=0`); [build_bigload.sh](patches/build_bigload.sh) rebuilds every row and leave-one-out kernel ([kernels/SHA256SUMS](kernels/SHA256SUMS)). Every row's output is bitwise equal to `c6` (`0ccd2b116ea0a14f`); 0 hazscan sites.

### `short-store-rounds`

New. The output epilogue stages each wave's BF16 tile in LDS in rounds and stores whole 128-byte token lines. bigstore's rounds are 8 KB per wave (64 tokens: 16 groups converted, then 8 staging reads and 8 stores); `QRB=4096` makes them 4 KB (32 tokens: 4 reads, 4 stores), twice as many rounds. The stores of a round leave the CU's queue before the next round's conversion, instead of 8 at a time. −0.73 / −0.87 µs alone on `c6`; leave-one-out on the final +1.50. It also frees 16 KB of LDS (used by `shared-token-scales`). FlyDSL stores BF16 straight from its VGPR accumulators with 2-byte stores (no staging); 2 KB rounds (`QRB=2048`) were not better than 4 KB ([t7](results/t7.json)).

### `pipelined-output-conversion`

New (FlyDSL leaves the scheduling of its conversion to LLVM). bigstore's conversion did, per 4 accumulators, 4 `v_accvgpr_read_b32`, `s_nop 1`, 2 `v_cvt_pk_bf16_f32`, `ds_write_b64` — ~52 cycles per group in the capped thread trace (the `s_nop` 8, a 12-cycle VALU→DS turnaround on each side of the write). `CVP=3`: reads of group k, conversion of group k−1 into one of three output pairs, and the three groups' `ds_write_b64` back to back (two input register sets, no `s_nop`: GCNHazardRecognizer has no accvgpr-read→VALU rule; hazscan clean). `LGP=1`: the waits before the stores wait only for the round's staging reads (they are also behind the token reads issued later), and no wait between the staging write and read (a wave's DS operations execute in order; the staging area is wave-private). Batched conversion alone (8 KB rounds) −0.20 / −0.35 in single runs; neutral in the five-run leave-one-out for `LGP`.

### `shared-token-scales`

FlyDSL-equivalent: FlyDSL mxpsh loads its scales per K tile with `buffer_load_dword … lds` and reads them with `ds_read2st64_b32` ([disassembly](results/fly/mxpsh_w0x4.dis)). Ours loaded per K-tile pair and wave 2 weight-scale and 8 token-scale dwords (256 B each) straight to VGPRs; the 8 token-scale groups (the workgroup's 256 tokens) are the same for the 4 waves. `SBL=1`: wave w copies token-scale groups 2w and 2w+1 of the pair into a 2 × 2 KB LDS buffer (2 LDS-DMA `dword` per wave per pair); after the barrier one K step before the pair is used, every wave reads all 8 groups with 4 `ds_read2st64_b32` into the same VGPRs (the barrier's `vmcnt` also covers the scale copies). Scale VMEM instructions per CU per K step 20 → 8. −0.26 (−0.40 to −0.12); leave-one-out +0.31. Diagnostic bound ([pt5](results/pt5.json)): no scale loads at all (wrong output) −0.85 at the cap.

### `vgpr-half-accumulators`

New for this kernel (FlyDSL keeps all accumulators in VGPRs: its mxpsh MFMAs write `v[…]`). The half-1 epilogue (token blocks 8–15, the burst after the tile's last MFMA) spent 128 `v_accvgpr_read_b32` per wave per tile. `AW=1`: the weight register buffers move to AGPRs `a[128:255]` (`buffer_load_dwordx4 a[…]`, MFMA srcA from AGPRs, legal on gfx950) and the token-half-1 accumulators to VGPRs `v[16:143]` (MFMA C/D in VGPRs); the half-1 conversion reads them directly, and its staging reads and stores use the weight buffer of K step 8 in AGPRs. VALU time in the end-of-tile burst 3.1k → 1.2k cycles per wave (capped thread trace [awcap](results/att/awcap/region.txt) vs [sblcap](results/att/sblcap/region.txt)); the burst is then bound by store issue. −0.36 (−0.58 to −0.09).

## Per-CU load path (microbenchmarks)

Hand-written gfx950 kernels ([lbgen.py](patches/lbgen.py), host [lb.cpp](patches/lb.cpp), [lb.sh](patches/lb.sh)), one workgroup per CU (160 KB LDS), each wave streams loads keeping Q in flight (`s_waitcnt vmcnt(Q)` after each), cycles from `s_memtime`, clock from `s_memrealtime` ([lb-256wg.txt](results/lb/lb-256wg.txt), [lb-8wg-hbm.txt](results/lb/lb-8wg-hbm.txt)). L2 footprint: the 32 CUs of an XCD stream the same 2 MB, phase-shifted; no L1 reuse between waves. ~2.1 GHz (uncapped).

| Instruction, lane pattern (4 waves, Q=16, L2) | B/clk/CU |
|---|---:|
| `buffer_load_dwordx4` to VGPRs, 1 KB contiguous | 58.3 |
| `global_load_dwordx4` (saddr), 1 KB contiguous | 58.4 |
| `buffer_load_dwordx4 … lds`, 1 KB contiguous | 64.0 |
| `buffer_load_dwordx4` VGPRs / LDS-DMA, 8 rows × 128 B (our token copy) | 54.8 / 63.9 |
| `dwordx4`, 16 rows × 64 B (16 lines per instruction) VGPRs / LDS-DMA | 26.7 / 37.3 |
| `buffer_load_dwordx2` / `dword` / `dword … lds` (contiguous) | 32.0 / 31.4 / 30.8 |
| `dword`, every lane its own 128-byte line (64 lines per instruction) | 1.9 (138 clk per instruction) |
| `dwordx4` Q = 0 / 1 / 2 / 4 (4 / 8 / 12 / 20 KB in flight per CU) | 19.6 / 38.3 / 49.7 / 55.7 |
| 8 waves | 59.0 (LDS-DMA 64.0) |
| `ds_read_b128` only, 1 / 2 per step | 192 / 255 (LDS) |
| `dwordx4` + 2 `ds_read_b128` per load | 58.1 VMEM + 116 LDS (LDS-DMA: 64.0 + 128) |
| groups of 8 CUs on the same addresses at the same time (weight-sharing map) | 58.5 |
| every workgroup its own 4 MB (HBM, all 256 CUs) VGPRs / LDS-DMA | 13.4 / 18.4 (device HBM bound) |

In-flight limit (8 workgroups, one per XCD, each its own 128 MB at a random offset per launch: HBM latency without a bandwidth limit): 4 KB in flight 4.36 B/clk (latency ~955 clk at 2.18 GHz), 16 KB 15.0, 32 KB 23.6, 128 KB 24.0: saturates at ~23 KB in flight per CU for VGPR loads of any width (`dword` 22.7, one wave 23.2, 8 waves 27.5), ~30 KB for LDS-DMA (31.3); 64 lines per instruction 0.82 B/clk (~200 lines in flight). So the per-CU path is bounded by lines (TCP tag lookups, ~2 clk per 128-byte line), lanes (4 per clk for `dwordx2`/`x4`) and outstanding lines (~180–240), not by instruction count; LDS-DMA is slightly better than VGPR loads on both. UTCL1 was not isolated (the streams are linear; no translation limit visible at 64 B/clk).

In the kernel (sustained diagnostics on `c6`, [pt1](results/pt1.json)): loads only 45.3 µs (99k cycles at 2.19 GHz), no scale loads 43.7, weights only 31.3, tokens only 28.5, all workgroups of an XCD on the same tiles (L2-resident) 34.1, the skeleton without loads/MFMAs/stores (LDS reads, conversion, barriers) 18.6. The loads-only diagnostic keeps the per-K-step waits and barriers of the ring, so it measures the dependency structure plus beyond-L2 latency, not the per-CU path (the microbenchmarks reach 2.5× its rate). Duplicating every weight load (`DGW2`, L1 hits) costs +5.5 µs at the cap ([pt5](results/pt5.json)): instruction and byte count through the CU queue matter at the cap even when the bytes hit in L1.

## Tried, not kept (M=8192 N=8192 K=1280, paired, µs vs `c6` in the same run unless noted)

| Idea | Δ µs | Source |
|---|---:|---|
| L2 prefetch of the next tile's weights (each of the 8 workgroups sharing a weight tile touches 1/8; `PF=2 PFS=5` / `PF=1 PFS=3`); eager trace: tile-start weight-issue stall 7.0k → 1.6k cycles/wave | +0.69 / +1.10 | [t1](results/t1.json) |
| Token copies spread into the next K step (`BSP` 4 / 2 / 1 of 8 after the barrier) | +0.34 / +0.8 / +1.0 (t3: bsp4 +0.03) | [t2](results/t2.json), [t3](results/t3.json) |
| Precise `lgkmcnt` alone (`LGP`) | −0.06 | [t3](results/t3.json) |
| Batched conversion with 5 output pairs | +0.41 vs 3 pairs | [t5](results/t5.json) |
| Staging reads into the converted accumulators, stores one round later (`RL`) | +0.96 vs final structure | [t10](results/t10.json) |
| Store policies on the new structure: all `sc1` / all plain / `nt` half 1 | +2.3 / +1.5 / +1.5 | [t8](results/t8.json) |
| 2 KB staging rounds | +0.07 vs 4 KB | [t7](results/t7.json) |
| Dynamic whole-tile queue for the XCD imbalance (event simulation with the measured clocks: 4.244 tile-times static and dynamic, ideal 4.000; dynamic half tiles 4.35–4.56; quarter tiles 4.32–4.80) | not built | [XCD imbalance](#xcd-clock-imbalance-at-the-cap) |

## Other shapes

Same emitter with `M=`, `N=`, `K=`; base = bigstore's kept kernel per shape (rebuilt instruction-identical, hashes match bigstore's `SHA256SUMS`), new = base + `CVP=3 LGP=1 QRB=4096 SBL=1 AW=1` ([build_x.sh](patches/build_x.sh), [kernels/SHA256SUMS.x](kernels/SHA256SUMS.x)). Three paired runs per shape (rotations 0/3/7), slots so every rotation is ≥ 0.6 GB, FlyDSL configs from round8/coverage's `flysweep.py` (the tuned call and its neighbours) plus `8w_1x0`, best per run ([xsum.txt](results/xsum.txt), [xsum2.py](patches/xsum2.py), `results/x{1,2,3}-SHAPE.json`). µs median over runs, Δ median (range).

| M | N | K | base µs | new µs | new − base | FlyDSL best µs | new − FlyDSL best (base − FlyDSL best) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 8192 | 16384 | 1280 | 188.53 | **184.83** | −3.69 (−3.70 to −3.63) | 224.16 | −39.13 (−35.43) |
| 4096 | 16384 | 1280 | 97.77 | **96.11** | −1.73 (−1.77 to −1.66) | 118.73 | −22.62 (−20.96) |
| 4096 | 8192 | 1280 | 50.03 | **49.43** | −0.60 (−0.65 to −0.60) | 61.72 | −12.26 (−11.65) |
| 8192 | 2048 | 1280 | 26.65 | **26.17** | −0.42 (−0.51 to −0.29) | 30.97 | −4.73 (−4.31) |
| 5120 | 8192 | 2048 | 102.06 | **101.78** | −0.41 (−0.49 to −0.29) | 108.38 | −6.75 (−6.27) |
| 5120 | 2048 | 2048 | 27.78 | **27.37** | −0.40 (−0.41 to −0.35) | 32.12 | −4.74 (−4.34) |
| 1792 | 16384 | 5120 | 142.91 | **140.86** | −2.05 (−2.75 to +0.36) | 159.41 | −18.31 (−16.26) |
| 1792 | 8192 | 5120 | **73.71** | 74.10 | +0.37 (−0.24 to +0.54) | 81.69 | −7.48 (−8.02): keep base |
| 25600 | 2048 | 6144 | 316.96 | **315.65** | −1.54 (−2.40 to −0.44) | 348.57 | −32.93 (−31.74) |
| 25600 | 8192 | 6144 | 1155.81 | **1149.58** | −6.65 (−9.35 to −6.22) | 1244.83 | −95.25 (−89.02) |
| 25600 | 16384 | 6144 | 2202.34 | **2191.64** | −8.32 (−10.70 to −4.71) | 2444.37 | −249.73 (−239.03) |

The M=5120 N=2048 K=2048 run 1 was repeated after FlyDSL rejected one neighbour config (`b_ahead` > buffers), which the order check did not allow; `rt.py` now drops rejected FlyDSL configs from the order. Validation: every new kernel bitwise equal to its base (and to production where the base is: all non-snake shapes) on every slot, strict probe, 20-launch determinism ([chk-x-*.json](results)), 300-launch stress 0 mismatches ([stress-new-*.json](results)), negative control fails (rel L2 0.823–0.834, [neg-new-*.json](results)).

M=1152 N=8192 / N=16384 K=5120 (round8/m1152big finals rebuilt from its committed `emitq.py`; the kernels in its remote workspace place 8 staging-address instructions after the loop instead of before, otherwise identical): one tile per workgroup, the epilogue after the K loop. `EPQ=1` ([emitq.py](patches/emitq.py)): batched conversion, no wait between staging write and read, store addresses precomputed in the prologue, 9 staging reads per wait. Three paired runs ([x1..x3-8192_5120_1152](results), [x1..x3-16384_5120_1152](results)): N=8192 56.24 → 56.23, Δ +0.04 (−0.21 to +0.24); N=16384 102.50 → 102.44, Δ −0.06 (−0.23 to −0.03); FlyDSL best 67.61 / 123.98. Not kept. Both bitwise equal to production ([chk-q8.json](results/chk-q8.json), [chk-q16.json](results/chk-q16.json)).

## XCD clock imbalance at the cap

Per-XCD GFX clocks (`amd-smi metric -c`, sampled every ~0.3 s during sustained replay on GPU 4, [xclk.sh](patches/xclk.sh), [xclk2.txt](results/xclk2.txt)): ours 1469 1419 1434 1359 1479 1412 1502 1462 MHz (XCD 0–7), prod 1832 1782 1807 1723 1845 1779 1862 1837, FlyDSL `8w_1x0` 1600 1551 1538 1465 1613 1550 1631 1598; uncapped (loads-only diagnostic) 2156–2195. The ATT realtime clocks agree (XCD3 1.55–1.58 GHz vs 1.60–1.68 for the others, [att/](results/att)). Capped thread traces of single dispatches show the odd XCDs finishing up to 5 µs after the even ones in some dispatches ([att_tiles2.py](patches/att_tiles2.py)). Workgroups go to XCDs round-robin (wg % 8) for every kernel, so the slowest XCD bounds the kernel. Diagnostic `DGXSKIP` ([pt8](results/pt8.json)): the workgroups of one XCD stop after 2 of 4 tiles: XCD3 −4.0 µs, XCD6 −2.9 µs (the same removed work and energy), so XCD3's bottleneck share is ~1.1 µs. Event simulation with the measured clocks (32 workgroups per XCD, 1024 tiles): static 4.244 tile-times, ideal 4.000; a dynamic whole-tile queue 4.244 (each workgroup still takes exactly 4: the spread, max/min 1.10, is below the 25 % granularity); 3 static rounds + dynamic half tiles (cost 0.55–0.65 of a tile: weights reloaded) 4.35–4.56; quarter tiles 4.32–4.80. Splitting K of the last tiles across workgroups changes the summation order with the run-to-run split point (not deterministic). The deterministic form left: slow-XCD workgroups give whole 16-token blocks (all K) of their last tile to fast-XCD workgroups chosen from per-XCD clocks measured in-kernel (`s_memtime` / `s_memrealtime`) during tile 1; each given block costs the helper ~0.17 tile-times (the weights are reloaded). Bounded at ~1.5–2 µs before that cost; not built. Whether another GPU has the same slow XCD could not be checked (GPUs 5 and 6 belong to other agents; only passive sampling, no capped workload seen).

## What is left (final, M=8192 N=8192 K=1280)

Capped thread trace of the final ([att/awcap/region.txt](results/att/awcap/region.txt), dispatch 3990 of a sustained run, ~1.6 GHz): wave lifetime 117.8k cycles (`c6` 127.4k), MFMA busy 81.9k, MFMA-pipe idle 33.5k per wave: end-of-tile half-1 burst 7.7k (now store issue 2.8k, LDS 1.8k, VALU 1.2k, `lgkmcnt` 1.0k), last K tile with the half-0 epilogue under the half-1 MFMAs 9.7k (`lgkmcnt` 2.8k, LDS 2.6k, VALU 2.3k), next tile's first K tile 5.1k (barrier 2.4k: waves waiting for the slowest wave's burst), steady K steps 1.2–1.9k per K-tile region (weight-load issue 0.1–0.7k, LDS issue 0.4–0.6k). Remaining levers and their measured or bounded value: XCD imbalance ~1.1 µs (XCD3 share), up to ~2 µs for full balancing (above); all scale loads ≤ 0.6 µs more (`DGNOSC` −0.85 against `c6`); the store burst is bound by the stores themselves (bigstore: rearranging stores moves the stall); the half-0 conversion's accumulator reads would need 128 more VGPRs.

## Validation

- Final `b3` (M=8192 N=8192 K=1280) and every chain row and leave-one-out kernel: strict probe on every slot (rel L2 1.6589e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch determinism, bitwise equal to `c6` ([chk-chain.json](results/chk-chain.json), [chk-q4.json](results/chk-q4.json)); 300-launch stress over 32 rotating slots 0 mismatches ([stress-b3.json](results/stress-b3.json)); negative control (weight scales rolled by one byte) fails (rel L2 0.828, [neg-b3.json](results/neg-b3.json)).
- hazscan (round8/hazsweep, GCNHazardRecognizer rules for gfx950): 0 sites in every kernel timed here.
- All checks and diagnostics ran on GPU 4; nothing ran on GPU 7.

## Artifacts

- [patches/](patches): `emit8.py` (bigstore's emitter + `QRB=4096` support, `CVP`, `LGP`, `SBL`, `AW`, `RL`, `PF`/`PFS`, `BSP`/`BSPW`, `SLP`, diagnostics `DGSAME`, `DGXSKIP`), `emitq.py` (m1152big's + `EPQ`), `lbgen.py` / `lb.cpp` / `lb.sh` (load microbenchmarks), `rt.py` (+ `RT_ORDER`), `mrun.sh`, `xrun2.sh`, `xall.sh`, `xchk.sh`, `val.sh`, `csum.py`, `xsum2.py`, `att_list.py`, `att_tiles2.py`, `att_waves.py`, `xclk.sh`, build scripts (`build_bigload.sh`, `build_x.sh`, `build_q.sh`, `mkq.sh`, `build_*.sh` for the tried variants).
- [kernels/SHA256SUMS](kernels/SHA256SUMS), [kernels/SHA256SUMS.x](kernels/SHA256SUMS.x) (`.s` not committed), [results/](results) (timing, ptime, checks, stress, negatives, microbenchmarks, thread-trace summaries, FlyDSL disassembly, gate records in `results/idle/`).
- Remote: `round7/bigload` on the MI350X host (captures, raw traces).
- Published as [`d898e85f63`](https://github.com/rkayaith/rocm-libraries/commit/d898e85f63101959d512e584a77739e4d2d9fd09) "mxfp8-proto: bigload" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto`, under `projects/hipblaslt/prototypes/mxfp8-proto/bigload/` (this file as README.md, emitters, scripts, results; no `.s`).
