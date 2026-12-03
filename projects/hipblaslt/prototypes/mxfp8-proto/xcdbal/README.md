# xcdbal: per-XCD clock imbalance at the 1000 W cap and dynamic tile queues (MI350X)

Shapes: M=25600 N=16384 K=6144 and M=25600 N=8192 K=6144 first (hipBLASLt problem dimensions; PyTorch `Y[N,M] = X[N,K] · W[M,K]ᵀ`, T=N, H1=K, H2=M), then M=25600 N=2048 K=6144 and M=8192 N=8192 K=1280. MXFP8 E4M3 with UE8M0 scales, BF16 output. Starting points: round8/bigload's finals (commit `d898e85f63`, emitter `emit8.py`): M=25600 N=16384 `x_new` (persistent, 256 workgroups × 25 MT256x256 tiles), M=25600 N=8192 `x_new` (3200 workgroups, one tile each), M=8192 N=8192 `b3`, M=25600 N=2048 `x_new` (200 workgroups × 4 tiles); all rebuilt instruction-identical (hashes match bigload's `SHA256SUMS`).

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing, profiling, checks and diagnostics on physical GPU 4 (PCI `0000:88:00.0`); per-XCD clock samples also on GPU 5 (PCI `0000:98:00.0`, temporary container in a window given by the coordinator, validated kernels only); shared GPU 7 not used. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-xcdbal` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round-7 shape fixture. Runner [rt.py](patches/rt.py) (bigload's, plus `xstamp` and `sstress` modes), paired timing through [mrun2.sh](patches/mrun2.sh): the production variant is wrapped as `sacL, prod, sacR` (sacrificial copies of a validated kernel on both sides, both pass directions), variant order rotated between runs, every slot with its own W, SW, X and SX (`RT_XROT=1`, ≥ 0.6 GB rotation), FlyDSL configs from round8/coverage's `flysweep.py` plus the tuned call (best per run). Relaxed coordinator gate on every timing run ([gate.py](patches/gate.py), PASS in every run reported).

## Answer

- **M=25600 N=8192 K=6144: 1100.30 µs against FlyDSL's best 1235.81: −134.02 µs (−138.19 to −127.11)**, three paired runs; bigload's final (grid 3200) 1139.94 in the same runs (−93.85 vs FlyDSL best). Two steps: `prefetch-across-persistent` with an uneven split (256 workgroups, 12 or 13 tiles each) −23.11 (−24.96 to −22.59), then `dynamic-tile-queues` −15.31 (−17.06 to −14.68).
- **M=25600 N=16384 K=6144: 2167.82 µs against FlyDSL's best 2444.20: −275.56 µs (−286.38 to −267.06)**; bigload's final 2182.05 in the same runs; `dynamic-tile-queues` −14.23 (−17.59 to −13.96).
- **M=5120 N=8192 K=2048: 92.22 µs against FlyDSL's best 109.12: −16.76 µs (−16.90 to −16.73)**; bigload's final (grid 160, 4 tiles per workgroup, 96 CUs idle) 102.34: `prefetch-across-persistent` with an uneven split over 256 workgroups (2 or 3 tiles each) −9.98 (−10.12 to −9.98). Dynamic queues on top of it lose (+3.88).
- **M=5120 N=16384 K=2048**: the bigload emitter (`emit8.py` with bigload's steps, grid 256, 5 tiles per workgroup) 166.35 µs vs the coverage kernel (big16k `emitp.py`) 168.04: −1.69 (−1.79 to −1.69); FlyDSL best 199.03 (−32.46). Not an XCD-balance result; the emitter's later steps carry over.
- Other large-N finals (M=8192 N=16384 K=1280, M=4096 N=16384 K=1280, M=1792 N=16384 K=5120, M=25600 N=2048 K=6144): dynamic queues and the uneven persistent grid lose (+1.9 to +25 µs, [table](#other-large-n-finals)); bigload's kernels stay.
- **The imbalance is real but not a fixed property of an XCD** (Q1). In-kernel clocks (shader cycles / 100 MHz realtime per wave) and amd-smi agree: under the cap the 8 XCDs of one GPU run 7–15 % apart. On GPU 5 XCC 3 was the slowest in every launch for every kernel (our M=8192 N=8192 and M=25600 N=16384 finals, production, FlyDSL `mxpsh w0_x4` and `8w_1x0`); on GPU 4 the odd XCCs were the slower set in every run, but the slowest one changed between runs and between consecutive 2 ms launches of the same graph (XCC 3, 5, 1 or 7; XCC 4 went 1349 → 1454 MHz over 8 consecutive launches). A static per-GPU map cannot follow it; the balancing has to be decided inside each launch. GPU 6 was busy (not sampled).
- **Value per shape** (Q2): the XCD end spread is large only where tiles are long and many per workgroup: M=25600 N=16384 XCD ends 86–241 µs apart (static map), M=25600 N=8192 43–54 µs, M=8192 N=8192 only 2.4 µs (GPU 4) / 2.8 µs (GPU 5) although its clocks are 10 % apart (that shape is not clock-bound per XCD: the fast XCDs spend more cycles waiting). A dynamic whole-tile queue pays at the two M=25600 shapes with 12.5 and 25 tiles per workgroup and loses at ≤ 8 tiles per workgroup; at M=8192 N=8192 the recoverable amount is ≤ 1.6 µs (end max − mean) before any sub-tile overhead (below).
- **Determinism** (Q3): every kernel here computes each output tile with the same code and K order whichever workgroup takes it, so the output is bitwise equal to the static final (and to production: these finals have no `k-order-snake`) in every launch, including sustained capped launches where tiles were stolen (0 mismatches, below).
- **Wrong-XCD numbering in earlier diagnostics**: workgroup `wg` runs on XCC `(wg % 8 + 7) % 8` on this machine (HW_REG_XCC_ID in every record of every launch, also with a grid of 257), not on XCC `wg % 8`. bigload's `DGXSKIP=3` diagnostic therefore removed work from XCC 2. The weight-sharing maps are unaffected (they only need equal `wg % 8` on one XCC).

## Chain: M=25600 N=8192 K=6144 (paired)

Three runs [y8-1](results/y8-1.json), [y8-2](results/y8-2.json), [y8-3](results/y8-3.json) (3 slots each 220 MB, order rotations 3/6/9; [vsum-y8.txt](results/vsum-y8.txt), [vsum.py](patches/vsum.py)). µs = median over runs, Δ = median (range) of the per-run paired differences. Power median 1000 W, GFX clock median 1436–1450 MHz.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 1275.04 | |
| round8/bigload final `x_new`: hand-written MT256x256, 3200 workgroups (one tile each) | hand-written assembly | 1139.94 | −135.10 (−136.32 to −134.97) |
| + [`prefetch-across-persistent`](#prefetch-across-persistent-uneven-split) with an uneven split: 256 workgroups, 12 or 13 tiles each (static) | hand-written assembly | 1114.98 | −23.11 (−24.96 to −22.59) |
| + [`dynamic-tile-queues`](#dynamic-tile-queues) (new) | hand-written assembly | **1100.30** | −15.31 (−17.06 to −14.68) |
| FlyDSL best per run: `8w_256x256x128_4x8` or `_1x4` | AITER `78f41670` | 1235.81 | final − this: **−134.02 (−138.19 to −127.11)** |

Per run (µs): final 1097.61 / 1100.30 / 1110.78; FlyDSL best 1235.81 (`4x8`) / 1227.41 (`1x4`) / 1244.80 (`4x8`). An earlier set of three runs with the blocking steal loop (`DYNS`, [v8-*](results/vsum8.txt)) gave −12.00 for the queue step; the pipelined steal attempts (`DYNP`) measured −4.12 (−5.01 to −0.83) against it ([w8-*](results/vsum-w8.txt)).

## Chain: M=25600 N=16384 K=6144 (paired)

Three runs [w16-1](results/w16-1.json), [w16-2](results/w16-2.json), [w16-3](results/w16-3.json) (3 slots each 260 MB, rotations 2/4/6; [vsum-w16.txt](results/vsum-w16.txt)). Power 1000 W, clock 1391–1407 MHz.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 2515.50 | |
| round8/bigload final `x_new`: persistent, 256 workgroups × 25 tiles (static map) | hand-written assembly | 2182.05 | −333.45 (−345.49 to −332.88) |
| + [`dynamic-tile-queues`](#dynamic-tile-queues) (new) | hand-written assembly | **2167.82** | −14.23 (−17.59 to −13.96) |
| FlyDSL best per run: tuned call or `8w_256x256x128_4x8` | AITER | 2444.20 | final − this: **−275.56 (−286.38 to −267.06)** |

Per run (µs): final 2157.83 / 2167.82 / 2177.53; FlyDSL best 2444.20 (tuned) / 2443.38 (tuned) / 2444.59 (`4x8`). The blocking-steal version `DYNS` measured −13.17 (−14.00 to −12.98) in the same runs and −14.92 (−16.60 to −12.22) in an earlier set ([vsum16.txt](results/vsum16.txt)); `DYNP` − `DYNS` −1.26 (−4.42 to +0.04).

## Chain: M=5120 N=8192 K=2048 (paired)

Three runs [y4-1](results/y4-1.json), [y4-2](results/y4-2.json), [y4-3](results/y4-3.json) (23 slots each 26 MB, rotations 2/4/6; [vsum-y4.txt](results/vsum-y4.txt)). Clock 1588–1600 MHz, 1000 W.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 118.88 | |
| round8/bigload final `x_new`: 160 persistent workgroups × 4 tiles | hand-written assembly | 102.34 | −16.53 (−16.64 to −16.11) |
| + [`prefetch-across-persistent`](#prefetch-across-persistent-uneven-split) with an uneven split: 256 workgroups, 2 or 3 tiles each (static) | hand-written assembly | **92.22** | −9.98 (−10.12 to −9.98) |
| FlyDSL best per run: tuned call or `mxpsh_128x256x128_w2_x4` | AITER | 109.12 | final − this: **−16.76 (−16.90 to −16.73)** |

`dynamic-tile-queues` on the 256-workgroup kernel: +3.88 (+3.85 to +4.01) (`DYNP`), +7.44 (`DYNS`, [w4-*](results/vsum-w4.txt)).

## Steps

All from [emit8.py](patches/emit8.py) options on bigload's kernels (`CVP=3 LGP=1 QRB=4096 SBL=1 AW=1`, `TAILH=2 WPOL= STNT=1`); [build_xmap.sh](patches/build_xmap.sh) builds every kernel here ([kernels/SHA256SUMS](kernels/SHA256SUMS)). hazscan: 0 sites in every timed kernel.

### `prefetch-across-persistent` (uneven split)

The existing step (persistent workgroups, K stream continuous across tiles) needed the tile count to divide by the grid: bigload kept one workgroup per tile at M=25600 N=8192 (3200 tiles) and 160 workgroups × 4 tiles at M=5120 N=8192 K=2048 (640 tiles; 96 CUs idle). `XMAP=n0,…,n7`: group x (the workgroups with `wg % 8 == x`, one XCC) owns tiles `Σ n_<x … +n_x` of the weight-sharing order; its j-th workgroup (j = wg / 8) runs tiles `k · 32 + j < n_x`, so with 400 per group 16 workgroups run 13 tiles and 16 run 12 (the loop count is a per-workgroup SGPR; the body is unchanged). M=25600 N=8192: −23.11 (−24.96 to −22.59); M=5120 N=8192 K=2048 (80 per group: 2 or 3 tiles): −9.98 (−10.12 to −9.98). Measured not to pay at M=1792 N=16384 K=5120 (grid 224 → 256, 1.75 tiles: +1.94) and M=25600 N=2048 (grid 200 → 256, 3.125 tiles: +6.84). FlyDSL launches one workgroup per tile. The timed `xmu` of the first sets of runs read the group from HW_REG_XCC_ID; the committed version uses `wg % 8` (a bijection for any placement; timed in the y8 runs). Static per-XCC counts calibrated from one run (24 tiles for one group, 26 for another at N=16384) measured +30 µs: the slow XCC moves between runs and the wg → XCC numbering was off by one (above).

### `dynamic-tile-queues`

New, beyond FlyDSL (FlyDSL and the production StreamK kernel use static workgroup → tile maps). `DYNS=1`:

- 8 queues, one per group (`wg % 8`, one XCC), in the weight-sharing order of the static map, so the tiles an XCC works on at once still share weight and token tiles in its L2. Each queue is one 64-bit word {front, back} in the kernel's `AddressFlags` buffer (the StreamK flags buffer of the production kernel argument list; zero at the first launch). Tile 0 of every workgroup is static (entry `wg / 8` of its own queue); later tiles: owners take entries from the front (`front + 32`), other groups steal from the back (`n − 1 − back`); an entry is valid while `front + 32 + back < n`, so every tile is taken exactly once.
- The ticket for tile k+1 is fetched during tile k: wave 0 issues `s_atomic_add_x2 … glc` on its group's word at K step 0 and reads the result at K step 4 (`s_waitcnt lgkmcnt(0)`, wave 0 only). If its own queue is empty it tries the other groups in order x+1 … x+7, one scalar atomic per K step, each checked one K step later (`DYNP`, kept: the attempts run under the tile's own MFMAs). The first version (`DYNS`) tried them in a blocking loop; the 7 failing attempts at every workgroup's last tile (~1.8 µs each) then stall the whole workgroup at the next barrier, which made `DYNS` lose +12.7 µs at M=1792 N=16384 K=5120 (2 tiles per workgroup) and cost 1–5 µs at the M=25600 shapes. The tile index goes through LDS at K step 12 (each wave writes its slot, one `s_barrier`, every wave reads wave 0's), and the next tile's descriptors are computed at K step 13 (they must be ready before the next tile's first token copies at K step KT−3, so `DYNP` needs KT ≥ 17 K tiles with the attempts starting at K step 4, or KT ≥ 15 from K step 2). The loop ends when the next tile is −1 (its loads get `num_records` 0, as the phantom tile of the static kernel).
- The last workgroup (done counter) resets the 8 words and the counter with `s_atomic_swap`, so the next launch starts from zero without a memset.
- Scalar atomics are essential: the same protocol with vector atomics (`buffer_atomic_add_x2 … sc0`, all waves for a uniform `vmcnt` count) measured +52.7 / +70.8 µs at N=16384 ([t16b](results/t16b.json), [t16c](results/t16c.json)). Diagnostics: the vector queue traffic with the static tile order +98 µs ([t16d](results/t16d.json)), no per-tile atomics but the LDS broadcast and barrier kept +2.3 µs ([t16e](results/t16e.json)): a device-scope atomic takes several µs under the full load and holds the in-order `vmcnt` of every load issued after it (~3.4 µs per tile). Scalar atomics count in `lgkmcnt`, which the loads do not use. The assembler accepts `s_atomic_*` for gfx950 and they were coherent across XCCs in every test (outputs bitwise correct in launches with steals); a production version should confirm scalar-atomic support for gfx950 in the ISA documentation.

Measured (`DYNP`): −15.31 (−17.06 to −14.68) at M=25600 N=8192 after the uneven persistent split, −14.23 (−17.59 to −13.96) at M=25600 N=16384; `DYNS` −12.00 and −14.92 in an earlier set of runs. Per-launch records ([xs7-dyn16s](results/xs7-dyn16s.json), [xs7-dyn8s](results/xs7-dyn8s.json), `TS=1` kernels): all 32 workgroups of an XCC take the same number of tiles and steal together (they start together and run at the same clock), so the rebalancing moves whole XCC rounds (32 tiles); the remaining tail (last workgroup end − mean workgroup end) is 36–48 µs at N=16384 and 26–30 µs at N=8192, about half a tile.

## Other large-N finals

Dynamic queues (`DYNS` blocking steal, `DYNP` pipelined) and the uneven persistent grid on the other bigload / coverage finals with several tiles per workgroup. Three paired runs each for `DYNS` ([vsum-o1..o5](results)), one screening run for `DYNP` ([p3-1](results/p3-1.json), [p4-1](results/p4-1.json), [p5-1](results/p5-1.json)), three for the uneven grid ([vsum-y2/y3/y4](results)); Δ vs the final in the same runs, median (range) where three runs.

| M | N | K | final (tiles per workgroup) | final µs | variant | Δ µs | FlyDSL best µs |
|---:|---:|---:|---|---:|---|---:|---:|
| 8192 | 16384 | 1280 | bigload `x_new`, `k-order-snake` (8) | 182.91 | no snake (needed for any dynamic order) / `DYNS` (TB1 2) | +5.57 (+4.67 to +9.35) / +24.87 (+23.45 to +27.86) | 225.76 |
| 4096 | 16384 | 1280 | bigload `x_new`, snake (4) | 96.20 | no snake / `DYNS` | +2.64 (+2.56 to +2.68) / +19.27 (+18.85 to +19.84) | 119.11 |
| 1792 | 16384 | 5120 | bigload `x_new`, grid 224 (2) | 142.44 | `DYNS` grid 224 / grid 256 | +12.75 (+11.75 to +12.77) / +11.05 (+10.41 to +11.12) | 159.89 |
| | | | | 146.36 (p3-1) | `DYNP` grid 224 / grid 256 | +3.04 / +1.54 | 159.61 |
| | | | | 140.46 | uneven static grid 256 (1.75) | +1.94 (−0.04 to +2.50) | 159.28 |
| 5120 | 8192 | 2048 | bigload `x_new`, grid 160 (4) | 102.25 | `DYNS` grid 160 / grid 256 | +6.57 (+6.35 to +7.38) / −3.07 (−3.35 to −2.50) | 108.64 |
| | | | | 102.34 | **uneven static grid 256 (2.5): kept**; `DYNP` on it | **−9.98 (−10.12 to −9.98)**; +3.88 (+3.85 to +4.01) | 109.12 |
| 5120 | 16384 | 2048 | coverage big16k `emitp.py` (5) | 168.04 | bigload emitter static grid 256 / + `DYNS` | **−1.69 (−1.79 to −1.69)** / +14.12 (+13.90 to +14.21) | 199.03 |
| | | | | 166.84 (p5-1, emitter static) | `DYNP` | +10.09 | 199.36 |
| 25600 | 2048 | 6144 | bigload `x_new`, grid 200 (4) | 312.87 | uneven static grid 256 (3.125) | +6.84 (+5.96 to +7.77) | 349.21 |

With 8 or fewer tiles per workgroup and 32 workgroups of an XCC in lockstep, the queue can only move whole rounds of a quarter to an eighth of the work, and its per-tile cost (scalar atomic, LDS broadcast, barrier; at K=1280 the attempt result is needed 2 K steps after the atomic) is not repaid. At M=5120 N=16384 K=2048 the bigload emitter with its three steps beats the case-study kernel by 1.69 µs (both bitwise equal to production); it is listed for the report, not an XCD-balance step.

## Per-XCD clocks (Q1)

`TS=1` (diagnostic, the 48-byte record per wave overwrites part of the output): every wave reads `s_memrealtime` (100 MHz) and `s_memtime` (shader clock) at entry and after its last store, plus HW_REG_XCC_ID and HW_ID, and writes them into its last tile's first token row; `rt.py xstamp` replays the kernel's graph for 5–6 s at the cap and decodes the records of the last replay ([xs.sh](patches/xs.sh)). Median per-XCC clock (MHz) and the spread of XCC end times:

| GPU | Kernel | XCC 0…7 MHz | slowest | XCC end spread µs |
|---|---|---|---|---:|
| 4 | M=8192 N=8192 `b3` | 1454 1389 1425 1346 1459 1395 1486 1437 | 3 | 2.4 |
| 4 | M=25600 N=16384 `x_new` | 1453 1392 1415 1340 1466 1396 1406 1365 | 3 | 107 |
| 4 | M=25600 N=8192 `x_new` (grid 3200) | 1449 1387 1422 1334 1454 1379 1440 1404 | 3 | 54 |
| 4 | M=25600 N=16384 static (later run) | 1360 1306 1477 1400 1357 1288 1379 1334 | 5 | 241 |
| 4 | same, per launch (8 launches, [xs4](results/xs4.json)) | slowest XCC 5 5 5 3 7 7 7 7 | | 86–181 |
| 5 | M=8192 N=8192 `b3` | 1452 1371 1404 1331 1464 1443 1483 1408 | 3 (every launch) | 3.0 |
| 5 | M=25600 N=16384 static | 1474 1402 1421 1353 1435 1406 1483 1409 | 3 (every launch) | 124 |

amd-smi per-XCD clocks during sustained replay on GPU 5 ([xclk-pt.txt](results/gpu5/xclk-pt.txt)): `b3` 1378–1516 MHz, production 1783–1913, FlyDSL `mxpsh w0_x4` 1489–1608, FlyDSL `8w_1x0` 1477–1680; XCD 3 lowest for all four. All XCDs run within 1 % uncapped (bigload). Full table of runs: [xs*.json](results), [gpu5/](results/gpu5).

## Tried, not kept (paired, µs vs the `DYNS` kernel in the same run unless noted; single runs)

| Idea | M=25600 N=8192 | M=25600 N=16384 | Source |
|---|---:|---:|---|
| Static per-XCC tile counts from one run's ends (XMAP 24/26 tiles) | | +30.3 | [t16a](results/t16a.json) |
| Dynamic queues with vector atomics (`DYN`) | not timed | +52.7, +70.8 vs the static final | [t16b](results/t16b.json), [t16c](results/t16c.json) |
| `half-tile-tail` (new): the last 8 tiles of every queue as 16 half pieces (256 weights × 128 tokens; second loop body with token blocks 0..7, token window shifted by 128 tokens and clamped by `num_records`) | +10.4 | +12.9 | [t8b](results/t8b.json), [t16g](results/t16g.json) |
| Half pieces only for thieves (owners cap `back`, 8 / 16 tiles split) | +15.8 / +6.0 | +24.5 / +27.9 | same |
| Only workgroups j < 16 / j < 8 of a group steal | +7.0 / +6.7 | +1.8 / +10.3 | [t8c](results/t8c.json), [t16h](results/t16h.json) |
| Owner result read at K step 12 instead of 4 (`DYNS`) | −1.5 | +3.7 | [t8d](results/t8d.json), [t16i](results/t16i.json) |
| M=25600 N=2048 K=6144: dynamic queues at grid 200 / grid 256 / grid 256 + half tail / grid 200 + half tail | +9.0 / +15.3 / +1.8 / +31.9 vs bigload's grid-200 final (311.63) | | [t2a](results/t2a.json) |

Half pieces load the whole weight tile and token window for half of the MFMAs (about 0.75 of a tile each): splitting 64 tiles costs ~10 µs, more than the finer tail recovers. Loading only the 128 needed tokens would still reload the 1.5 MB weight tile for half the work.

## M=8192 N=8192 K=1280 (the brief's deterministic 16-token-block handoff)

Not built: the recoverable amount is too small. Per-launch records of `b3` at the cap: XCC end times within 2.4 µs (GPU 4) and 3.0 µs (GPU 5), last-workgroup end − mean end 1.6 µs, although the clocks differ by 10 %. Every workgroup has 4 tiles and the 32 workgroups of an XCC move in lockstep, so whole-tile stealing moves 25 % of an XCC's work at a time (the dynamic queue at 4 tiles per workgroup also lost at M=25600 N=2048), and a sub-tile handoff must reload the 256-row weight tile: the half pieces above cost ~1.5× per unit of work, which exceeds the ≤ 1.6 µs available. bigload's `DGXSKIP` share (~1.1 µs) is consistent with this bound (its XCC was 2, not 3).

## What is left

At M=25600 N=16384 / N=8192 after `dynamic-tile-queues`: the end of the kernel is set by XCC rounds (whole tiles × 32 workgroups in lockstep): last workgroup end − mean end 36–48 / 26–30 µs per launch (records of the `DYNS` kernels). Finer pieces cost more than they recover (tried above); partial stealing within an XCC did not help (idle CUs at the cap free less time than the extra tile costs). The per-tile queue overhead itself is small (the LDS broadcast and barrier +2.3 µs at N=16384 over 25 tiles).

## Validation

- Finals `dp16`, `dp8` (`DYNP`), `x256` (M=5120 N=8192 K=2048) and the chain rows `xm8u`, `dyn16s`, `dyn8s`, plus the M=5120 N=16384 emitter kernel `st16k`: strict probe, 20-launch determinism, bitwise equal to production ([chk-dp16.json](results/chk-dp16.json), [chk-dp8.json](results/chk-dp8.json), [chk-p4x.json](results/chk-p4x.json), [chk-o5.json](results/chk-o5.json)); 300-launch stress 0 mismatches and negative controls fail (rel L2 0.823–0.828) for all of them ([stress-*.json](results), [neg-*.json](results)).
- First set (`DYNS`) `dyn16s`, `dyn8s` and `xm8u`: strict probe on every slot (rel L2 1.6589e-3), 20-launch determinism, bitwise equal to the production output and to bigload's finals (`38be4910bf88487a`, `5146da2e1f44db30`) ([chk-dyn16s.json](results/chk-dyn16s.json), [chk-dyn8s.json](results/chk-dyn8s.json), [chk-xm8.json](results/chk-xm8.json)); 300-launch stress 0 mismatches ([stress-dyn16s.json](results/stress-dyn16s.json), [stress-dyn8s.json](results/stress-dyn8s.json), [stress-xm8u.json](results/stress-xm8u.json)); negative control fails (rel L2 0.823 / 0.826, [neg-*.json](results)).
- Sustained capped stress (`rt.py sstress`, 15 s of graph replays, every 4th replay all outputs compared bitwise with production; the `TS` kernel's stamp bytes masked, its steal counts decoded from the same outputs): N=16384 `ts_dyn16s` 192 launches compared, 167 with steals (median 32 tiles stolen per launch), 0 mismatches; `dyn16s` 6456 launches, 0 mismatches ([ss1.json](results/ss1.json)); N=8192 `ts_dyn8s` 390 compared, all with steals (64 per launch), 0 mismatches; `dyn8s` 12648 launches, 0 mismatches ([ss2.json](results/ss2.json)). `DYNP`: `ts_dp8` 390 compared, all with steals, 0 mismatches, `dp8` 12600 launches 0 ([ss3.json](results/ss3.json)); `ts_dp16` 198 compared, 130 with steals, 0 mismatches, `dp16` 6432 launches 0 ([ss4.json](results/ss4.json)).
- Every tried variant (DYN, DYNNS, DYNDG, DYNNA, DYNH, DYNB, DYNSW, TB1, DYNP, the other-shape variants) passed strict + determinism + bitwise before timing.
- hazscan (GCNHazardRecognizer rules for gfx950): 0 sites in every timed kernel. gfx950 buffer range checks include `soffset` ([oob.hip](results/oob.hip): vaddr 0 + soffset 64 beyond `num_records` returns 0), which the half-tile pieces rely on.
- All GPU work on GPU 4, except the GPU 5 clock sampling (validated kernels only, container stopped afterwards).

## Artifacts

- [patches/](patches): `emit8.py` (bigload's + `TS`, `XMAP` (`XMAPXCC` diagnostic), `XEXIT`, `DYN` (vector atomics, with `DYNNS`/`DYNDG`/`DYNNA` diagnostics), `DYNS`, `DYNP`, `DYNH`, `DYNB`, `DYNSW`, `TB1`; loop bodies of 2 tiles exit inside the body when the next tile is absent), `rt.py` (+ `xstamp`, `sstress`), `mrun2.sh` (per-variant grids), `xs.sh`, `chk.sh`, `val2.sh`, `vsum.py`, `other_gpu.sh` (GPU 5 sampling), `build_ts.sh`, `build_xmap.sh`, `build_n2048.sh`, `build_other.sh`, `build_dynp.sh`, `build_x256.sh`, run scripts `val1.sh`, `val3.sh`–`val6.sh`, `scr4.sh`.
- [kernels/SHA256SUMS](kernels/SHA256SUMS) (`.s` not committed), [results/](results) (timing, xstamp records, checks, stress, negatives, gate records in `results/idle/`, GPU 5 samples in `results/gpu5/`).
- Remote: `round7/xcdbal` on the MI350X host.
- Published as [`df1d19b239`](https://github.com/rkayaith/rocm-libraries/commit/df1d19b239fd0f3cf6109596581e592bcbbb6959) "mxfp8-proto: xcdbal" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto`, under `projects/hipblaslt/prototypes/mxfp8-proto/xcdbal/` (this file as README.md, emitters, scripts, results; no `.s`).
