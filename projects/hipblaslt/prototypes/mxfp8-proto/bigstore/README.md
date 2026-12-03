# bigstore: why output stores and loads serialize in the large-N persistent kernel, and a K-order snake that cuts token reloads (MI350X)

First shape M=8192 N=8192 K=1280 (hipBLASLt problem dimensions; PyTorch `Y[8192,8192] = X[8192,1280] · W[8192,1280]ᵀ`, T=8192, H1=1280, H2=8192), MXFP8 E4M3 with UE8M0 scales, BF16 output. Starting point: round8/big8k's final (hand-written persistent MT256x256 kernel from `emit8.py`, 256 workgroups × 4 tiles, `sc1` output stores), then the other `emit8` large-N shapes of round8/coverage.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). All timing, profiling, checks and diagnostics on physical GPU 4 (PCI `0000:88:00.0`); GPU 7 not used. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-bigstore` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture. Runner [rt.py](patches/rt.py) (round8/big8k's, `RT_XROT` per-slot activations; stress mode compares against the variant's own output when it is not bitwise equal to production). Every timing run: relaxed coordinator gate (GPU idle and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run; PASS in every run reported here), every slot with its own W, SW, X and SX (`RT_XROT=1`, 24–40 slots, 0.6–0.8 GB rotation), a sacrificial kernel directly after the production `prod` variant, orders varied between runs.

## Answer

- **Why stores and loads serialize** (counters, diagnostics, thread trace below): the kernel is bound by each CU's in-order vector-memory path, and the output stores share it with the loads. With `sc1` the L2 writes every 64-byte store through to memory at once; during the end-of-tile store bursts the L2 channels run out of DRAM write credits, the tag pipeline and input buffers stall (10.9 % and 8.1 % of L2 channel cycles; 0.2 % and 0.3 % without stores), the crossbar stops accepting the CU's requests (TCP stalled by TCR 10.6 % of cycles) and every load queued behind the stores waits. The stores-only diagnostic has the same absolute stall cycles, so nothing of the stall is overlapped. Plain (write-back) stores remove the stalls but the dirty output lines evict the token tiles that a workgroup re-reads in every tile (beyond-L2 reads 82 → 126 MB), so the loads slow down instead. Loads alone already occupy the CU path (loads-only diagnostic 49.0 µs with all CUs and 49.0 µs with half the CUs of every XCD idle: a per-CU limit, ~24 B/clk), so rearranging the same stores (spreading them, issuing loads before them, staggering workgroups) only moves the stall.
- **What helped** was removing load work from the same path: [`k-order-snake`](#k-order-snake) (new, beyond FlyDSL): every persistent workgroup keeps its token tile for all its tiles, odd tiles run their K tiles in reverse, so the 4-stage token ring already holds the 4 K tiles the next tile starts with: 4 of 10 token copies per tile are dropped (L2 read requests 5.51M → 4.72M per call). Then [`burst-store-writeback`](#burst-store-writeback): the half-1 stores (the burst after the tile's last MFMA) plain, the half-0 stores (spread under the tail MFMAs) stay `sc1`.
- Final: **94.89 µs against FlyDSL's best config 118.19 µs: −23.29 µs (−24.39 to −23.09)** in five paired runs (two in reversed order, slot counts 24/32/40); the big8k final measured 98.09 in the same runs (−3.20 for the two steps). Not bitwise equal to the production output (the reversed tiles sum K in the opposite order); strict probe PASS on every slot (relative L2 1.659e-3, same as production), 20-launch determinism, 400-launch stress 0 mismatches, negative control fails.
- Other large-N `emit8` shapes (round8/coverage finals, which store with `nt`): the snake applies where a workgroup keeps its token tile (grid 256, even tile count per workgroup: K=1280 with N=8192/16384). M=8192 N=16384 K=1280 **−16.17 µs** (snake + plain stores, 188.67 vs 204.85; vs FlyDSL best −35.49), M=4096 N=16384 K=1280 **−6.94** (97.68; vs FlyDSL best −20.90), M=4096 N=8192 K=1280 −0.64. Where the snake does not apply, the store policy alone: M=25600 N=2048 K=6144 `sc1` **−8.73** (vs FlyDSL best −32.32), M=1792 N=16384 K=5120 `sc1` **−5.32**, M=1792 N=8192 K=5120 `sc1` −0.80. M=5120 N=8192 K=2048, the N=2048 shapes at K ≤ 2048 and M=25600 N=8192/16384 K=6144 keep `nt` (every other policy is slower or within noise). Table in [Other shapes](#other-shapes).

## Chain (M=8192 N=8192 K=1280, paired)

asmlab graph replay through `rt.py`, 30 samples × 5 replays, 4 forward/reverse passes; five runs ([chain1](results/chain1.json)…[chain5](results/chain5.json); runs 2 and 4 in reversed variant order; 32/32/24/40/32 slots). µs = median over runs; Δ = median (range) of the per-run paired Δs ([chainsum.txt](results/chainsum.txt)). Power median 1000 W, GFX clock median 1536–1563 MHz in every run. FlyDSL calls read the same activation and preshuffled weight bytes per slot (FlyDSL's own scale formats).

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (Origami MT256x256x128, StreamK grid 256) | shipped library | 123.21 | |
| round8/big8k final: hand-written persistent MT256x256 (`preshuffle-to-registers`, `whole-row-activation-copies`, `lds-ring`, `lds-read-prefetch`, `weight-sharing-xcd-map`, `whole-line-output-store`, `tail-overlap`, `prefetch-across-persistent`, `output-store-hint` `sc1`) | hand-written assembly | 98.09 | −25.20 (−25.30 to −25.04) |
| + [`k-order-snake`](#k-order-snake) (new, beyond FlyDSL) | hand-written assembly | 96.92 | −0.97 (−1.23 to −0.86) |
| + [`burst-store-writeback`](#burst-store-writeback) (new) | hand-written assembly | **94.89** | −2.28 (−2.44 to −1.97) |
| FlyDSL default call (`flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1`, production AITER path) | AITER `78f41670` | 119.10 | final − this: −24.38 (−24.64 to −24.18) |
| FlyDSL best per run: best of the default call, `8w_…_1x0` / `_2x0` / `_4x0`, `mxpsh 128x256x128 w2_x4` / `w0_x4` | AITER | 118.19 | final − this: −23.29 (−24.39 to −23.09) |

Per run (µs): final 94.48 / 94.89 / 94.90 / 95.07 / 94.47; FlyDSL best 117.57 (`w0_x4`) / 118.19 (`w0_x4`) / 119.28 (`w2_x4`) / 118.20 (`w2_x4`) / 117.99 (`w0_x4`). Ablation in the same runs: `burst-store-writeback` on the big8k final without the snake −0.55 (−0.76 to −0.40).

Power and clock ([pt4](results/pt4.json), each graph replayed 3 s): big8k final 97.1–98.2 µs at 1495–1519 MHz (147.5k cycles per call), final 94.1–94.6 at 1439–1451 MHz (136.5k cycles), FlyDSL `8w_1x0` 119.8–120.0 at 1588–1590 MHz (190k cycles), all at 1000 W. The final needs 11k fewer cycles per call and runs at a slightly lower clock (more MFMA work per cycle).

## Steps

### `k-order-snake`

New (beyond FlyDSL: FlyDSL launches one workgroup per tile and reloads both operands for every tile). With the weight-sharing XCD map, tile k of workgroup wg is (weight tile 4k + i/8, token tile i % 8 + 8·(XCD/2)) with i = wg/8: a workgroup keeps its token tile for all 4 tiles (the emitter asserts this). Odd tiles of a workgroup run their 10 K tiles in reverse order, so tile boundaries read K tiles …6, 7, 8, 9 | 9, 8, 7, 6… (and …3, 2, 1, 0 | 0, 1, 2, 3…). The 4-stage token ring then still holds the next tile's first 4 K tiles: the emitter computes the stage of every K step by simulating the ring (Belady replacement; the table repeats every 2 tiles, loop body of 2 tiles) and issues token copies only for the 6 new K tiles per tile; the prologue loads 4 stages so tile 0 matches. Weight and scale buffer addresses run backwards on odd tiles (`s_sub_u32` on the SRD bases, MFMA scale `op_sel_hi` from the K tile parity). Every wait still comes from the simulated issue order (waits on the copy that brought the data).

Cost: none in instructions (4591 vs 4776). Output: reversed fp32 summation order in odd tiles, so not bitwise equal to production; strict probe and determinism as production. Counters ([pmc/](results/pmc)): L2 read requests 5.51M → 4.72M per call, beyond-L2 reads 81.8 → 88.0 MB. −0.97 (−1.23 to −0.86) in the chain; −1.53 / −1.62 in earlier runs ([t11](results/t11.json), [t12](results/t12.json)). Diagnostic check of the size of the effect: skipping 2 or 3 token copies per tile (wrong output) measured −1.26 / −1.04 ([t10](results/t10.json)).

### `burst-store-writeback`

New name (refines big8k's `output-store-hint`, which stores everything `sc1`; FlyDSL stores with the default policy). The tile's output is stored in two token halves: half 0 under the half-1 MFMAs of the last 2 K tiles (`tail-overlap`), half 1 as a burst after the tile's last MFMA. Half 1 is now stored plain (write-back through L2, write acknowledged at L2: TCP→L2 write latency 681 vs 985 cycles), half 0 keeps `sc1` (write-through, keeps the reused inputs in L2). Counters with the snake: L2 tag stalls 11.5 % → 5.6 %, input-buffer stalls 8.3 % → 5.5 %, TCP stalled by TCR 13.0 % → 8.5 % of cycles; beyond-L2 reads 88 → 96 MB. −2.28 (−2.44 to −1.97). On the big8k final without the snake the same change is only −0.55 (−0.76 to −0.40): with the snake fewer token copies compete with the burst.

Other policies measured on top of the snake ([t12](results/t12.json), [t13](results/t13.json); µs vs the final): all plain +2.1, plain half 0 + `sc1` half 1 +1.9, `sc0 sc1` half 0 + plain half 1 +0.4, `nt` half 1 +2.0, `nt` half 0 +0.6. At N=16384 all-plain is best (see [Other shapes](#other-shapes)).

## Why the stores and loads serialize

### Counters

rocprofv3, 32 rotating slots with per-slot activations, per-dispatch medians of 21 dispatches, one variant per run ([pmc2.sh](patches/pmc2.sh), [pmccmp.py](patches/pmccmp.py), [pmc/](results/pmc)). Eager single launches (~2 GHz, not at the power cap). Diagnostics have wrong output: no output stores (`DGNOST`), loads only (no MFMAs, no stores), stores only (no loads, no MFMAs).

| per call | big8k final | no stores | loads only | stores only | plain stores | `nt` stores | FlyDSL `8w_1x0` | snake | final |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| kernel cycles per XCD | 160.3k | 132.7k | 120.6k | 81.2k | 170.2k | 180.6k | 210.6k | 161.4k | 157.6k |
| L2 read requests (128 B) | 5.51M | 5.51M | 5.46M | 0.04M | 5.51M | 5.51M | 5.53M | 4.72M | 4.72M |
| beyond-L2 reads MB | 81.8 | 80.8 | 79.7 | 0.3 | 126 | 99.5 | 137 | 88.0 | 96.4 |
| TCP→L2 read latency (cycles) | 367 | 325 | 446 | – | 531 | 439 | 530 | 343 | 442 |
| TCP→L2 write latency (cycles) | 887 | – | – | 813 | 351 | 512 | 321 | 985 | 681 |
| L2 tag stall (% channel cycles) | 10.9 | 0.2 | 0.2 | 21.3 | 0.2 | 3.2 | 0.1 | 11.5 | 5.6 |
| L2 input-buffer stall (%) | 8.1 | 0.3 | 0.2 | 15.3 | 1.1 | 3.9 | 2.2 | 8.3 | 5.5 |
| EA write DRAM-credit stall (%) | 4.1 | 0 | 0 | 4.4 | 2.4 | 8.9 | 0.9 | 5.1 | 2.8 |
| L2 writebacks (64 B) | 2.10M | 0 | 0 | 2.10M | 1.05M | 1.05M | 1.11M | 2.10M | 1.57M |
| TCP stalled by TCR (% cycles) | 10.6 | 0.1 | 0.1 | 23.1 | 2.5 | 11.8 | 4.7 | 13.0 | 8.5 |
| TCP TA-data stall (% cycles) | 11.2 | 0 | 0 | 19.7 | 2.8 | 12.5 | 12.9 | 13.0 | 7.2 |
| TCP pending stall (% cycles) | 50.6 | 33.1 | 34.5 | 42.0 | 51.7 | 51.6 | 56.0 | 52.4 | 52.1 |

Reading: `sc1` stores are written through at once (writebacks = writes); the store-induced L2 tag and input-buffer stalls and the TCP stalls behind them have the same absolute size in the stores-only diagnostic (17–19k cycles per CU), i.e. they are not hidden. Plain stores are absorbed by L2 (no tag stalls) but evict inputs (beyond-L2 reads +44 MB, read latency +164 cycles). `nt` stores are the worst write path (DRAM-credit stalls 8.9 %). FlyDSL stores with the default policy (its write path looks like the plain one) and re-reads more (137 MB).

### Diagnostics (sustained replay, `ptime`)

[pt1](results/pt1.json), [pt2](results/pt2.json), [pt3](results/pt3.json): each graph replayed for 2–3 s; cycles = µs × median clock.

| Variant (big8k final structure) | µs | W | MHz | cycles |
|---|---:|---:|---:|---:|
| final (big8k) | 97.0–98.1 | 1000 | 1493–1519 | 147k |
| no output stores | 76.8–77.1 | 1000 | 1467 | 113k |
| no MFMAs (loads + stores) | 75.6–75.9 | 836–885 | 2064–2083 | 157k |
| loads only | 49.0–49.2 | 831–849 | 2191–2198 | 108k |
| loads only, half the CUs of every XCD idle | 48.98 | 605 | 2194 | 107k |
| stores only | 37.0–38.5 | 857–933 | 2085–2106 | 80k |
| stores only, half the CUs of every XCD idle | 27.0 | 737 | 2108 | 57k |
| MFMAs only | 45.3–45.4 | 888 | 2195 | 100k |
| MFMAs + stores, no loads | 66.1 | 876 | 1987 | 131k |
| no MFMAs, loads, stores (skeleton: LDS reads, conversion, barriers) | 18.6 | 585–627 | 2191 | 41k |
| final, half the CUs of every XCD idle / its no-store version | 64.9 / 53.7 | 963 / 999 | 2049 / 2167 | 133k / 116k |

Reading: loads are a per-CU limit (half the CUs per XCD idle: same time); the full kernel without stores (113k cycles) is as long as the loads alone (108k). Stores add 35k cycles with all CUs and 17k with half the CUs per XCD: half per-CU (the CU's queue), half XCD/device write congestion. Even without any loads the MFMAs stall behind the stores (MFMA + stores 131k vs MFMA alone 100k): the waves cannot issue past a store while the vector-memory queue is full. Write ceilings ([mb.hip](patches/mb.hip), store-only microbenchmark with the same pattern, 16 rotating outputs): our pattern (8 tokens × one 128-byte line per instruction) 34–37 µs for the 134 MB output, 2 tokens × 512 B per instruction 34–35, 1 KB contiguous per instruction 31–33, `torch.fill_` 25.4 µs (5.3 TB/s).

### Thread trace

rocprofv3 ATT, eager, ~1.97 GHz, one shader engine's waves ([att.sh](patches/att.sh), MFMA-pipe idle by code region [att_region.py](patches/att_region.py), [att/](results/att)). big8k final: wave lifetime 137k cycles; MFMA busy 81.9k; MFMA-pipe idle inside the MFMA span 50.5k per wave, of which 40k at the tile boundaries (K tile 9 + tail: 18.0k, the half-1 store burst after the last MFMA: 10.9k, the next tile's first K tile: 10.8k) and ~1.2–2.4k per normal K tile pair. At the boundary: the half-1 epilogue is serial (conversion VALU 3.3k, LDS 1.8k, store issue 3.1k per wave over 4 tiles), then the next tile's weight loads stall at issue behind the stores (7.1k).

Moving the stall: `EPOV` (half-1 store under the next tile's first 8 MFMA blocks) moves 10k cycles of store-issue stall into the next tile's first K tile (wave lifetime 153k); `PRE` (next tile's first loads issued before the burst) moves 11.5k cycles of load-issue stall into the burst (144k).

## Tried, not kept (M=8192 N=8192 K=1280, paired, µs vs the kernel named)

| Idea | Δ µs | Source |
|---|---:|---|
| Phase-shifted workgroups: half of the workgroups (alternate CUs within each XCD) start 8k / 16k / 24k cycles late | +0.63 / +2.98 / +5.85 vs big8k final; the same delays on the no-store diagnostic +1.08 / +3.87 / +7.03 → stagger benefit 0.45–1.2 | [t3](results/t3.json), [t4](results/t4.json) |
| Same, by XCD (XCDs 4–7 late) | +1.50 / +4.05 / +6.00 | [t3](results/t3.json) |
| Row-band XCD map (XCD x owns weight tiles 4x…4x+3, tile period k covers token tiles 8k…8k+7: all XCDs write the same token rows at once; `MAP=rb`) | +2.29 (no-store diagnostic +0.35) | [t5](results/t5.json) |
| Next tile's first-K-tile loads issued before the half-1 store burst (`PRE=1`) | +3.62 | [t6](results/t6.json) |
| `epilogue-overlap` form: half-1 conversion and stores under the next tile's first 8 MFMA blocks (`EPOV=1`); with plain half 1 | +1.68; +1.89 | [t7](results/t7.json) |
| Per-half policies on the big8k final: plain half 0, `nt` half 0 or 1, `sc0 sc1`, `nt sc0`, `nt sc0 sc1` | −0.5 to +1.8 | [t1](results/t1.json), [t8](results/t8.json), [t9](results/t9.json) |
| On top of the snake: R=4 / GM=16 / GM=4 / TAILH=1 / TAILH=0 | −0.20 / +0.13 / +3.94 / +1.96 / +4.08 | [t13](results/t13.json) |

Diagnostics for the size of the store cost: no half-0 stores −8.7, no half-1 stores −11.4, no stores −21.7 ([t1](results/t1.json)). Under the 1000 W cap the stores also cost energy: removing them is not the reachable bound (store energy ≈ 8–13 mJ per call from the stores-only and MFMA + stores diagnostics against the skeleton; an ideal overlap would land near 85–88 µs, not at the 77 µs no-store diagnostic).

## Other shapes

Kernels from the same [emit8.py](patches/emit8.py) with `M=`, `N=`, `K=` (coverage's options; the rebuilt coverage finals are instruction-identical to round8/coverage's `e8pl_*` / `e8nt_*` kernels), captures copied from round7/coverage, FlyDSL configs from coverage's `flysweep.py` plus `8w_1x0` and the default call, best per run. Three paired runs per shape for the kept rows (orders varied, slot counts 3–48 so every rotation is ≥ 0.6 GB; [xsum.py](patches/xsum.py) over `results/x*.json`); µs median over runs, Δ median (range) of per-run paired Δs.

| Shape (M N K) | coverage final (`nt` stores) µs | new µs | change | Δ µs | FlyDSL best µs | new − FlyDSL best µs (coverage final − FlyDSL best) |
|---|---:|---:|---|---:|---:|---:|
| 8192 16384 1280 | 204.85 | **188.67** | `k-order-snake` + all output stores plain | −16.17 (−16.22 to −15.56) | 224.16 (`mxpsh w2_x8`/`w0_x8`) | −35.49 (−19.31) |
| 4096 16384 1280 | 104.61 | **97.68** | `k-order-snake` + all output stores plain | −6.94 (−7.05 to −6.93) | 118.58 (`mxpsh w2_x8`) | −20.90 (−13.97) |
| 4096 8192 1280 | 50.74 | **50.10** | `k-order-snake` + `burst-store-writeback` (half 0 `sc1`, half 1 plain) | −0.64 (−0.64 to −0.62) | 61.67 | −11.48 (−10.86) |
| 25600 2048 6144 | 324.95 | **316.44** | `sc1` output stores (big8k's `output-store-hint`) | −8.73 (−9.06 to −8.52) | 348.76 (`8w 3x4`) | −32.32 (−23.80) |
| 1792 16384 5120 | 146.68 | **141.24** | `sc1` output stores | −5.32 (−5.49 to −4.36) | 159.47 (`8w 4x4`) | −17.68 (−12.74) |
| 1792 8192 5120 | 75.26 | **74.25** | `sc1` output stores | −0.80 (−1.28 to −0.61) | 81.99 | −7.29 (−6.49) |

Not changed (two paired runs, Δ vs the coverage final for plain / `sc1` / half 0 `sc1` + half 1 plain): M=5120 N=8192 K=2048 (grid 160) +2.96/+4.52, +0.48/+0.81, +2.10/+4.78; M=8192 N=2048 K=1280 +1.40/+1.26, +0.66/+0.45, +1.35/+1.13; M=5120 N=2048 K=2048 +2.21/+2.04, +1.03/+1.05, +1.59/+1.74; M=25600 N=8192 K=6144 (grid 3200) +11.36/+1.63, −0.85/+4.18, −1.65/+3.30; M=25600 N=16384 K=6144 +13.56/+16.36, +17.20/+17.16, +14.44/+19.11. The best store policy depends on the shape (as round8/ntstores found); the snake needs a workgroup that keeps its token tile and an even tile count per workgroup, which excludes grids 160/200/224 with the weight-sharing map and M=5120 N=16384 K=2048 (5 tiles per workgroup). Validation of the new rows: strict probe on every slot and 20-launch determinism (`chk-x*.json`); the snake kernels 300-launch stress 0 mismatches against their own output (`stress-x-*.json`) and negative control fails (rel L2 0.828–0.834, `neg-x-*.json`); the `sc1` rows are bitwise equal to production.

## What is left (final, M=8192 N=8192 K=1280)

Thread trace of the final (eager, [att/snkp/region.txt](results/att/snkp/region.txt)): wave lifetime 135.3k cycles (big8k final 137.4k; in eager mode the gain is small, it shows at the power cap as fewer cycles at the capped clock), MFMA busy 81.9k, MFMA-pipe idle inside the span 50.7k per wave: weight-load issue stalls 16.8k (the CU's vector-memory queue; token-copy stalls fell from 8.1k to 3.7k with the snake), instruction issue between MFMAs (LDS reads, conversion VALU, `lgkmcnt` waits, SALU, `s_nop`) 22.3k, store issue 4.9k, barriers 2.5k. By region: the tile tail + end-of-tile store + next tile's first K tile 52k of the 136k. The remaining levers and their measured or bounded value: rearranging the stores (spread, staggered, before or after the next loads) moves the stall without removing it (tried table); writing the output in longer runs (2 tokens × 512 B per instruction) is worth −1 to −2 µs in the store-only microbenchmark, so ≤ ~0.5 in the kernel (big8k's 2-line variant was +0.2); a weight-reuse snake (zig-zag tile order) would trade one token-reuse boundary for one weight-reuse boundary (≤ 3 of 10 weight copies), net ~0; the serial half-1 conversion (~3k cycles per tile per wave) can only move under MFMAs with its stores, which costs more (EPOV).

## Validation

- Final (M=8192 N=8192 K=1280): strict probe on every slot (rel L2 1.6589e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch determinism ([chk-snk.json](results/chk-snk.json)); 400-launch stress over 32 rotating slots, 0 mismatches against its own reference ([stress-snkp.json](results/stress-snkp.json)); negative control (weight scales rolled by one byte) fails (rel L2 0.828, [neg-snk.json](results/neg-snk.json)). Not bitwise equal to production by construction (reversed K order in odd tiles); the snake without reversal is not possible (the reuse needs the reversed order). All rows without the snake are bitwise equal to production (`bc4b06b0…`).
- hazscan (round8/hazsweep, GCNHazardRecognizer rules for gfx950): 0 sites in every kernel timed here.
- Other shapes: strict + 20-launch determinism for every variant ([chk-x-*.json](results)), see table.

## Artifacts

- [patches/](patches): `emit8.py` (big8k's emitter + `SNAKE`, `H0POL`/`H1POL`, `EPOV`, `PRE`, `MAP=rb`, `M`/`N`/`K`, diagnostics `DGNOH0`/`DGNOH1`, `DGSKIPB`, `DLYMASK`, `HALFMASK`), `rt.py`, `pmc2.sh`, `pmccmp.py`, `att_region.py`, `mb.hip`, `xrun.sh`, `gated.sh`/`vrun.sh`/`dx.sh` (`SHAPE=T_H1_H2`), `hazscan.py`.
- [kernels/SHA256SUMS](kernels/SHA256SUMS) (`patches/build_bigstore.sh` rebuilds every kernel; `.s` not committed; `c4` = big8k final, instruction-identical to big8k `c4`), [results/](results) (timing, ptime, check, stress, counter and thread-trace summaries, gate records in `results/idle/`).
- Remote: `round7/bigstore` on the MI350X host (captures, raw traces).
- Published as [`574c5f1477`](https://github.com/rkayaith/rocm-libraries/commit/574c5f147790b69d8f1292549265f05567685e6c) "mxfp8-proto: bigstore" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto` (parent `4610fdaa8f`), under `projects/hipblaslt/prototypes/mxfp8-proto/bigstore/` (this file as README.md, emitter, scripts, results; no `.s`).
