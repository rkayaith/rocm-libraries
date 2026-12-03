# dec25600: M=25600 N=1/N=4 K=6144 decode beats FlyDSL

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing GPU 6 (PCI 0000:e8:00.0), development/validation GPU 7 (PCI 0000:f9:00.0). Software as round7/SETUP.md (rocm-libraries develop `e20e1a01` CI build, AITER `78f41670`, FlyDSL 0.4.0). Dimensions are hipBLASLt problem dimensions: M = H2 = 25600 weight rows, N = T = 1 or 4 tokens, K = H1 = 6144; PyTorch `Y[N, M] = X[N, K] @ W[M, K].T`.

## Result

| M | N | K | hipbmm default | Final (hand-written decode kernel) | FlyDSL tuned | FlyDSL best per run | Final Δ vs FlyDSL best | Final Δ vs FlyDSL tuned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 25600 | 1 | 6144 | 30.708 | **25.363** | 26.307 | 26.145 / 26.096 / 26.258 | −0.788 (−0.895 to −0.414) | −0.889 (−1.231 to −0.626) |
| 25600 | 4 | 6144 | 31.283 | **25.517** | 26.300 | 26.164 / 26.203 / 26.232 | −0.647 (−0.730 to −0.576) | −0.783 (−0.834 to −0.638) |

µs; medians of three paired runs of different composition (fin2-r1: full chain + leave-one-out + FlyDSL tuned and three sweep leaders; fin2-r2: final + hipbmm + FlyDSL tuned and five sweep leaders; fin2-r3: full chain in reverse order). Δ = median (range) of the per-run paired differences; "FlyDSL best per run" is the fastest validated FlyDSL row of that run (`t16x128x256_w1x4_nb8_sk1_bd3_nt_xcd_sps` in r1/r3, `t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps` in r2). Every timed call reads its own rotation slot: 4 slots of weights, weight scales, activations and activation scales (601 MiB per variant, distinct pointers checked), FlyDSL on the same weight and activation bytes with its compact 32×32 weight scales. All runs pass the relaxed idle gate (foreign idle KFD contexts only, 0 foreign VRAM/GFX); the GPU runs at its 1000 W cap (power 986–999 W, sclk 1.99–2.16 GHz median per run).

All hipBLASLt-side rows are hand-written assembly (not generated, not hooks), replayed on the production `hipb_mm` launch (the shipped skinny custom kernel's 96-byte argument set, relaid out for kernarg preload as in the skinny case study). Generators: [patches/gen5.py](patches/gen5.py) (rows 2–3), [patches/gen6.py](patches/gen6.py) (rows 4–5), [patches/gen7.py](patches/gen7.py) (rows 6–7 and leave-one-out); [patches/build_chain.sh](patches/build_chain.sh) builds every kernel (hazfix + hazscan clean) into kernels/chain (SHA256SUMS).

## FlyDSL at this shape

The tuned config is `t16x128x512_w1x4_nb7_sk1_bd3_nt_xcd_sps`: 16 tokens × 128 weight rows per workgroup, 4 waves of 32 rows, K tile 512, preshuffled weights loaded straight to registers 3 K tiles ahead (48 KB per wave in flight), non-temporal, XCD tile order, compact 32×32 weight scales; 200 workgroups, so 56 of 256 CUs idle. A 20-config sweep on the same buffers (fs1-n1/n4, all valid) puts the `t16x128x{256,512}` `nb5–nb8` family within 0.1 µs of each other (26.10–26.27 at N=1); the `t16x32x128_w1x2_nb9_sk4` family is 32.3, split-K variants 29.8–31.7, `t16x256x512` 62.9.

## Chain

Each row on top of the previous. µs are medians of fin2-r1 and fin2-r3 (the runs with every row), Δ = median (range) of the two paired Δs.

| Kernel | N=1 µs | Δ µs | N=4 µs | Δ µs |
|---|---:|---:|---:|---:|
| hipbmm default (shipped skinny `BM1` VALU kernel at N=1, `BM16` at N=4) | 30.708 | | 31.283 | |
| 1. skinny chain kernel (gen3: `row-slice-packed-mfma`, `cu-balanced-grid` → 6400 one-wave workgroups of 4 rows × 4 K slices, `nontemporal-weights`, `xcd-grouping`, `aligned-slices`, expanded scales) | 26.418 | −4.449 (−4.603 to −4.295) | 30.651 | −0.746 (−1.036 to −0.456) |
| 2. [`persistent-weight-ring`](#persistent-weight-ring) (new): 256 workgroups × 4 waves, each wave 25 contiguous rows as 5 tiles of 5 rows × 3 K slices, a 16-step weight ring across tiles, activations once per workgroup | 28.973 | +2.555 (+2.369 to +2.740) | 29.585 | −1.066 (−1.201 to −0.931) |
| 3. + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): FlyDSL's 32×32 weight-scale tensor, a per-wave LDS panel, `ds_read_u8` 4 steps ahead | 27.163 | −1.809 (−1.846 to −1.772) | 27.498 | −2.087 (−2.230 to −1.944) |
| 4. + [`aligned-slices`](#aligned-slices): 4 rows × 4 K slices (whole 128-byte lines per load), 5 waves per CU, one scale row per tile, no VALU in the step loop, two-stage epilogue | 25.864 | −1.299 (−1.387 to −1.212) | 26.045 | −1.453 (−1.461 to −1.446) |
| 5. + [`row-window-order`](#row-window-order) (new): tile t of every wave is t·1280 + wave, so all waves stream one window of rows | 25.439 | −0.425 (−0.516 to −0.334) | 25.618 | −0.426 (−0.547 to −0.305) |
| 6. + [`simd-balanced-split`](#simd-balanced-split) (new): 4 waves per CU (one per SIMD), 6 tiles each, the CU's 25th tile split by K over the 4 waves and reduced through LDS in wave order | 25.387 | −0.051 (−0.089 to −0.013) | 25.492 | −0.127 (−0.171 to −0.082) |
| 7. + [`register-epilogue`](#register-epilogue) (new): diagonal sum by lane select + two quad DPP adds instead of the LDS tile | **25.363** | −0.027 (−0.027 to −0.027) | **25.517** | +0.018 (−0.035 to +0.071) |
| FlyDSL best per run | 26.145–26.258 | | 26.164–26.232 | |

Step 2 alone is slower than the skinny kernel at N=1: its 5 × 3 packing splits 128-byte lines across load instructions and its expanded scales cost one dword load per step (both removed by steps 3–4); at N=4 it already wins because the skinny kernel's 6400 workgroups each re-load the 24 KB of activations.

Leave-one-out at the final kernel (same runs, Δ vs final):

| Removed | N=1 Δ µs | N=4 Δ µs |
|---|---:|---:|
| `AIHPBLAS-5999-compact-scales` (expanded 1×32 scales, one dword per lane per step) | +0.973 (+0.797 to +1.148) | +1.049 (+1.024 to +1.074) |
| `nontemporal-weights` | +1.998 (+1.907 to +2.088) | +2.411 (+2.402 to +2.420) |
| `xcd-grouping` | +0.019 (−0.051 to +0.090) | +0.561 (+0.539 to +0.583) |
| `row-window-order` (each workgroup its 25 contiguous tiles) | +1.099 (+1.006 to +1.191) | +1.360 (+1.339 to +1.380) |

## Steps

### `persistent-weight-ring`

New relative to the skinny kernel; FlyDSL's counterpart is its direct-to-register weight ring (`bd3`: 3 K tiles ahead), but FlyDSL's workgroups each own one 128-row tile (200 workgroups), while here every wave is persistent over several row tiles and the ring runs across tile boundaries: step j of the wave's sequence sits in AGPR slot j mod D, and the load of step j + D is issued right after MFMA j (D = 16, 32 KB per wave in flight). Activations and activation scales are loaded once per workgroup by LDS-DMA and kept in VGPRs (pre-shifted scales), so there is no VALU in the step loop. Weights-only diagnostics on this access pattern: D = 8 26.76, 16 26.46, 21 26.53, 32 26.60 µs.

### `AIHPBLAS-5999-compact-scales`

As FlyDSL: the weight scales come from the compact [M/32, K/32] tensor (0.15 MB instead of 4.9 MB of expanded 1×32 scales). One 192-byte scale row per tile (4 rows lie in one 32-row block) is LDS-DMA'd into a 3-slot per-wave ring just before the weight loads of the step 4 steps ahead of the tile, and read per step with `ds_read_u8` 4 steps ahead (the byte is the MFMA scale operand directly). On the persistent kernel the expanded per-step dword loads cost 1.55 µs (gen5 diagnostics); at the final kernel the leave-one-out is +0.97 / +1.05 µs.

### `aligned-slices`

Existing step (skinny case study) with a larger effect here: with 5 rows × 3 slices each load instruction covers 1.5 lines per row, so lines are split across instructions; 4 rows × 4 slices covers exactly 2 lines per row per instruction. Weights-only diagnostics: 26.25 → 25.24 µs. 25600 rows = 6400 tiles = 256 CUs × 25, so the step uses 5 waves per CU (≤ 256 registers each).

### `row-window-order`

New, beyond FlyDSL. With contiguous rows per wave, the 1280 waves stream 1280 separate 120 KB regions; with tile t of wave g at index t·1280 + g, all waves stream one contiguous window (31 MB) at a time. FlyDSL's 200 workgroups each stream their own 768 KB region, the contiguous case. Weights-only: 25.30 → 25.00 µs; leave-one-out at the final +1.10 / +1.36 µs.

### `simd-balanced-split`

New. Thread-trace-style wave timestamps (`s_memrealtime`, gen6 diag=ts, rt.py `dts`) show that with 5 waves per CU the wave sharing a SIMD finishes ~4 µs after the others (last MFMA p50 21.9 vs 17.6–19.8 µs), leaving one wave per CU for the tail. With 4 waves (one per SIMD), 6 tiles each plus a quarter of the 25th tile (3 K steps, partials summed in wave order through LDS, deterministic), last-MFMA times tighten to 20.0–22.5 µs. The time hardly changes (−0.05 / −0.13 µs): the stream is bandwidth-bound and the remaining waves pick up the bandwidth.

### `register-epilogue`

New. The accumulator of the row-slice MFMA holds (row r, slice q) × (token t, slice q′) with lane l holding rows 4(l/16)…+3 of column l mod 16; the diagonal q = q′ is `acc[l & 3]`, selected with three `v_cndmask`, and the sum over q is two quad-permute DPP adds; lanes with l mod 4 = 0 store. Replaces a per-tile LDS write + 4 reads. ±0.03 µs (kept: fewer LDS operations).

## Remaining time

Wave timestamps at the final design (N=1, median of 20 replays): waves start within 0.26 µs; first weight data arrives 4.6 µs after wave start (every wave's initial 32 KB is requested at once and served together); last MFMA 20.0–22.5 µs; last store acknowledged at 22.8 µs. 157.3 MB of weights plus scales in ~22.6 µs is ~7.0 TB/s (MI350X peak 8 TB/s). An empty 256-workgroup kernel measures 2.85 µs in the same timer (launch and end-of-kernel floor, paid by every kernel).

Diagnostics on the final kernel (wrong output by construction, paired, att-n1 / att-n4): no MFMA −0.07 / −0.05; no output stores −0.41 / −0.43; no epilogue at all −0.61 / −0.62; weights only (no MFMA, scales or epilogue) 24.53 / 24.90 vs final 24.98 / 25.52. The store cost is nearly fixed: storing only one of the seven store rounds already costs 0.26 of the 0.37 µs (st4-n1), and moving every store to the kernel end, `nt` or `sc0 sc1` stores were slower; FlyDSL also writes its output. Activation loads + barrier ~0.09, activation fragment reads ~0.09.

Power: every kernel runs at the 1000 W cap. Sustained (pt1-n1, 4 s per variant): the persistent kernel runs at sclk 1.76–1.89 GHz vs FlyDSL 2.09–2.15 GHz, and is still faster (25.31–25.40 vs 26.29–26.30 µs; 25.3–25.4 vs 26.2–26.3 mJ per call).

## Tried without gain

| Idea | Δ µs | Note |
|---|---:|---|
| Ring depth D = 12 / 20 / 24 (vs 16) | +0.32 / −0.01 / −0.05 | x12-n1 |
| Scale look-ahead 2 / 6 steps (vs 4) | +0.15 / +0.14 | |
| 8 or 0 weight steps before the activation loads (vs 4) | +0.11 / +0.11 (gen6) | |
| Pipelined two-stage epilogue (gen5) | ±0.00 | the LDS epilogue was not the cost |
| Output stores at the kernel end / `nt` / `sc1` / `sc0 sc1` | +0.05 / +0.76 / +0.64 / +0.69 (gen6) | |
| Two accumulator chains per tile (break the srcC dependency) | −0.13, +0.07 (two runs) | noise |
| Weight loads issued before the MFMA (ring D − 1) | +0.18 / ±0.00 | |
| Absent-token B columns zeroed (less MFMA switching at the cap) | +1.05 (x12-n1), sustained 25.87–26.18 vs 25.31–25.40 | sclk rises (1.89–2.05 GHz) but the kernel is slower; not understood |
| Preshuffled weights, 16-row groups, 2 KB contiguous per step (FlyDSL-like loads), weights only | 25.58 (G=200) / 25.82 (G=1600) vs 25.00 | row-window 4 × 4 is faster |
| 320 workgroups × 4 waves (uneven per CU) | +4.5 (weights only) | |

## Validation

Every kernel in the tables (fin2 kernels/chain, re-validated 10:47–10:49 UTC, outside hazsweep's GPU-7 fault window): strict probe check on all 4 slots (elementwise `|error| ≤ 2⁻⁷|ref| + 2⁻¹⁰ RMS(ref)`, rel L2 0.00165), 20-launch bitwise determinism, 300 launches bitwise against its own slot-0 output (0 mismatches), wrong-scale negative fails (rel L2 0.83–1.17) as do the FlyDSL calls. Every 4 × 4-slice kernel's output is bitwise equal to the gen3 skinny kernel's (same summation order). Kernels are hazfix-ed and hazscan-clean (hazsweep's scanner, 0 sites). The `vmcnt` waits count only loads (stores excluded); an earlier NaN failure that suggested stores retire out of order was inside the fault window and did not reproduce (6/6 fresh-process checks and 500 NaN-prefilled launches of the store-counting build pass), see STATUS.md.

## Production notes

- A new custom kernel next to the skinny family: relaid-out argument list (preload), 256 workgroups × 4 waves, predicates N ≤ 4, beta 0, unit strides. The prototype bakes M = 25600 (25 tiles per CU) and K = 6144; a production kernel needs the tile count from M (and the split of the leftover tiles) and a K loop or K variants.
- It needs compact 32×32 weight scales (AIHPBLAS-5999 format and client support): with hipBLASLt's expanded 1×32 scales the same kernel measures 26.33 / 26.56 µs, i.e. +0.2 / +0.4 µs behind FlyDSL's best instead of −0.79 / −0.65 ahead.

## Commit

See STATUS.md.
