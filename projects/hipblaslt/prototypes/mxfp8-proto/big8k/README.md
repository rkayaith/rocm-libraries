# big8k: M=8192 N=8192 K=1280 — hand-written persistent kernel 21.5 µs faster than FlyDSL's best config (MI350X)

PyTorch `Y[8192,8192] = X[8192,1280] · W[8192,1280]ᵀ` (T=8192, H1=1280, H2=8192). hipBLASLt problem dimensions: M=8192 (weight rows, A), N=8192 (tokens, B), K=1280 (10 K tiles of 128). MXFP8 E4M3 with UE8M0 scales, BF16 output (128 MiB written per call); 1024 output tiles of 256×256.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 6 (PCI `0000:e8:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-big8k` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture; runner [rt.py](patches/rt.py) (round8/big16k's, with its `RT_XROT` activation rotation).

## Answer

- Final kernel (hand-written assembly from [emit8.py](patches/emit8.py), spliced into a generated kernel's argument layout): **95.41 µs against FlyDSL's best config 116.93 µs: −21.48 µs (−21.76 to −21.14)** in five repeated paired runs (two in reversed variant order). Against FlyDSL's default call (the production AITER path) −21.78. hipbmm default: 120.53 µs.
- hipbmm default (Origami on MI350X): `MT256x256x128`, 4 waves `MIWaveGroup` [2,2] (`MIWaveTile` [8,8]), PGR2, PLR0, both operands through LDS (DTL), NTA0, StreamK on 256 workgroups (4 tiles each). AITER has no tuned FlyDSL row for this shape; the production call takes the heuristic tile `flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1` (128 tokens × 256 weight rows, 2048 workgroups). FlyDSL's best configs on MI350X are the 8-wave 256×256 kernels without XCD swizzle (`flydsl_mxfp8_8w_256x256x128_F8_F8_B16_{1,2,4}x0`) and `mxpsh` 128×256 w0/w2 x4, all within ~1 µs of each other.
- The structure is round8/l512's and big16k's (weights straight to registers, tokens by whole-row LDS-DMA copies into a 4-stage ring, whole-line stores through LDS, the weight-sharing XCD map), then a persistent grid of 256 workgroups × 4 tiles with a continuous K stream across tiles (−6.12 µs), then `sc1` output stores (−1.29). The XCD map alone is worth 11.3 µs at the final kernel (ablation).
- Power: every kernel runs at the 1000 W cap. The final kernel needs ~148k cycles per call against FlyDSL's 185k–197k and runs at a **lower** sustained clock (1.55–1.56 GHz vs 1.59–1.69): the lead is cycles, not clock. Bytes per call (rocprofv3, 32 rotating slots of weights and activations): read beyond L2 81.5 MB (FlyDSL 121.3 / 136.6 MB, hipbmm 130.1), written 134.2 MB (FlyDSL 136.4 / 142.6, hipbmm 134.2); 1.71M LDS instructions vs FlyDSL 1.80M / 2.95M, 4.26M VALU vs 8.36M / 8.59M.
- What is left: the kernel is bound by data movement, not MFMAs. Without MFMAs the same loads and stores take 75.9 µs (not power capped, 852 W, 2.12 GHz); loads alone 49.3 µs, stores alone 37.3 µs, and they do not overlap (49 + 37 ≈ 76 + 10). In the full kernel the output stores cost 19.8 µs (no-store diagnostic 75.6 µs). Per wave (thread trace, eager, ~2.0 GHz): MFMA busy 81.9k of 134.6k cycles; VMEM issue back-pressure 27.7k (weight loads 12.7k, token copies 10.7k, stores 4.2k), LDS waits 7.4k, start 8.2k. Every idea measured against the stores and the load path (tried table: spreading the stores over the next tile, double-buffered accumulators, two-line store runs, deeper or shallower rings, other maps and cache hints) is within noise or worse.

## Chain (MI350X, paired)

asmlab graph replay through `rt.py`: **32 rotating slots, each with its own weights, weight scales, activations and activation scales** (`RT_XROT=1`, ~690 MB rotation, more than the 256 MB MALL; every slot's W, SW and X pointers distinct, every graph traverses all slots twice), 30 samples × 5 replays, 4 forward/reverse passes. All hipBLASLt-side rows and the FlyDSL calls (the production `_aiter_gemm` call and `run_gemm_a8w8_mxfp8_gfx950` with an explicit kernelName) read the same activation bytes and the same preshuffled weight bytes per slot (byte equality asserted for slot 0), FlyDSL with its own 32×32 weight-scale tensors. Five repeated paired runs ([chain1](results/chain1.json)…[chain5](results/chain5.json), runs 2 and 4 in reversed variant order); µs is the median over runs, Δ the median (range) of the per-run paired Δs ([chainsum.txt](results/chainsum.txt), [chainsum.py](patches/chainsum.py)). Relaxed coordinator gate PASS in every run (GPU 6 at 0 % and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run); power median 1000 W, GFX clock median 1599–1624 MHz.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT256x256x128, 4 waves [2,2], PGR2, DTL A/B, NTA0, StreamK grid 256 | shipped library | 120.53 | |
| [`tuned-kernels`](#tuned-kernels): 20-kernel TensileLite sweep; the production kernel is the fastest | TensileLite, existing parameters | — | no row |
| Hand-written kernel on FlyDSL's 256×256 tile, 1024 workgroups (one tile each): [`preshuffle-to-registers`](#hand-written-base) + [`whole-row-activation-copies`](#hand-written-base) into a 4-stage [`lds-ring`](#hand-written-base) + [`lds-read-prefetch`](#hand-written-base) + [`weight-sharing-xcd-map`](#hand-written-base) + [`whole-line-output-store`](#hand-written-base); plain loads and stores | hand-written assembly | 103.81 | −16.72 (−16.87 to −16.23) |
| + [`tail-overlap`](#tail-overlap): last 2 K tiles token half by token half, half-0 stores under the half-1 MFMAs | hand-written assembly | 102.82 | −0.98 (−1.12 to −0.87) |
| + [`prefetch-across-persistent`](#prefetch-across-persistent) (big16k's name): 256 persistent workgroups × 4 tiles, the next tile's first weight tiles, token stages and scales loaded during the current tile's last K tiles; loop body of 2 tiles | hand-written assembly | 96.69 | −6.12 (−6.18 to −6.06) |
| + [`output-store-hint`](#output-store-hint): `sc1` output stores | hand-written assembly | **95.41** | −1.29 (−1.60 to −1.23) |
| FlyDSL default call `flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1` (production AITER path, heuristic tile) | AITER `78f41670` | 117.15 | final − this: −21.78 (−22.06 to −21.68) |
| FlyDSL best on MI350X: best of `8w_…_1x0`, `_2x0`, `_4x0`, `mxpsh 128x256x128 w0_x4`, `w2_x4` and the default call in each run | AITER | 116.93 | final − this: −21.48 (−21.76 to −21.14) |

Per run (µs): final 94.91 / 95.70 / 95.47 / 95.41 / 94.98; FlyDSL best 116.05 (`1x0`) / 117.18 (`1x0`) / 116.93 (`4x0`) / 117.04 (`1x0`) / 116.74 (`1x0`). Every row is bitwise equal to the production `hipb_mm` output (`bc4b06b0…`; no K split, same K order).

## FlyDSL configs on MI350X (same buffers)

| FlyDSL kernelName | µs |
|---|---|
| default call → `flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1` | 110.7 (t0a), 111.6 (t0), 116.8–117.5 (chain, rotating activations) |
| `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_1x0` / `_2x0` / `_4x0` | 112.4–113.4 (t0a), 116.1–117.4 (chain) |
| `flydsl_mxpsh_128x256x128_F8_F8_B16_w2_x4_sk1` / `w0_x4` | 111.0 (t0a), 116.6–117.5 (chain) |
| `8w_…_x4` / `_x8` (all waves_per_eu) | 120.8–124.0 (t0a, t0) |
| `mxpsh` 256×256×128 x4 / 128×512×128 x4 / 128×256×256 x4 | 121.4 / 119.8 / 127.6 (t0a) |
| other `mxpsh` tiles (256×128, 128×128×256, 256×512, w2 with 256-wide or 512-wide tiles) | 131–757 (t0a) |

[t0a](results/t0a.json): quick screen of 50 configs (shared activations, 8 weight slots); [t0](results/t0.json): paired run of the leaders. No config is consistently faster than another by more than ~1 µs; the chain compares against the best of six in each run. Rotating the activations (32 slots) costs every FlyDSL config 4–5 µs and our kernel ~2.5 µs ([x1](results/x1.json)–[x3](results/x3.json) vs [v1](results/v1.json)–[v3](results/v3.json)).

## Verification of the lead

- Three paired runs of different composition with rotating activations ([x1](results/x1.json) 32 slots, all FlyDSL configs + hipbmm; [x2](results/x2.json) 24 slots; [x3](results/x3.json) 40 slots, FlyDSL first): final 94.96 / 94.77 / 94.91 vs FlyDSL best 116.05 / 115.97 / 116.23. Before activation rotation (weights only rotating, 8/32/48 slots, [v1](results/v1.json)–[v3](results/v3.json)) the first persistent kernel measured 98.6–99.1 vs FlyDSL best 109.5–112.1.
- Slots: every variant's kernel arguments carry 32 distinct W, SW and X pointers (`slot_check` in each JSON); each graph traverses every slot twice.
- Bytes per call ([pmc/](results/pmc), 32 rotating slots with activations, `TCC_EA0_RDREQ*` / `TCC_EA0_WRREQ*`, per-dispatch medians): every kernel must move at least the 10.5 MB of weights, 10.5 MB of activations and their scales once and write the 134 MB output.

| | final | FlyDSL mxpsh default | FlyDSL `8w_2x0` | hipbmm default |
|---|---:|---:|---:|---:|
| read beyond L2 (MB) | 81.5 | 121.3 | 136.6 | 130.1 |
| written beyond L2 (MB) | 134.2 | 136.4 | 142.6 | 134.2 |
| L2 hit rate | 0.64 | 0.85 | 0.78 | 0.73 |
| LDS instructions | 1.71M | 1.80M | 2.95M | 2.27M |
| VALU / SALU instructions | 4.26M / 0.99M | 8.36M / 4.19M | 8.59M / 1.74M | 8.20M / 4.45M |
| LDS bank-conflict cycles | 1.05M | 1.97M | 1.97M | 1.05M |

- Power and clock ([px1](results/px1.json), `ptime`: each variant's graph replayed for 3 s, medians over the last 2 s, forward and reverse order):

| Kernel | µs | power W | GFX MHz | cycles per call |
|---|---:|---:|---:|---:|
| hipbmm default | 119.6–120.6 | 1000 | 1918–1923 | ~231k |
| hand-written base (c1) | 103.6–104.1 | 1000 | 1598–1600 | ~166k |
| + tail overlap (c2) | 102.7–103.3 | 1000 | 1604–1614 | ~166k |
| + persistent (c3) | 96.6–96.9 | 1000 | 1525–1536 | ~148k |
| final (c4) | 95.4–95.8 | 1000 | 1550–1564 | ~149k |
| FlyDSL default call (mxpsh w0_x4) | 117.2 | 1000 | 1596–1598 | ~187k |
| FlyDSL `8w_1x0` | 116.7 | 1000 | 1682–1688 | ~196k |
| FlyDSL `mxpsh w2_x4` | 116.0–116.1 | 1000 | 1592–1594 | ~185k |

- Validation: every chain row, ablation and FlyDSL config passes the strict probe on all slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equality with the production capture ([chain-check.json](results/chain-check.json), all `chk-*.json`); negative control (weight scales rolled by one byte) fails for every chain row (rel L2 0.828, [chain-neg.json](results/chain-neg.json)) and for FlyDSL (1.166, [neg-fly.json](results/neg-fly.json)); 1000-launch bitwise stress over the rotating slots: 0 mismatches for c3 and c4 ([stress-c4.json](results/stress-c4.json)).

## Steps

All hand-written rows come from [emit8.py](patches/emit8.py) (round8/big16k's `emitp.py` made shape-generic); [build_chain.sh](patches/build_chain.sh) rebuilds every row and ablation (hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)). It keeps the header and argument metadata of a generated MT256x256 kernel (`kernels/tmpl.s`, big16k's, = `cfg/sweep.yaml` MT256x256 [4,1]) so the launch bridge maps the production kernel arguments by name, and emits the whole kernel body; every `vmcnt` / `lgkmcnt` comes from simulating each wave's VMEM and LDS issue order. Launch-specific: M=8192, N=8192, K=1280, alpha 1, beta 0, no bias, activation or scale vector, no argument guards.

### `tuned-kernels`

TensileLite sweep [cfg/sweep8.yaml](cfg/sweep8.yaml) around the production solution: MT256x256 in [2,2] / [4,1] / [1,4], MT256x128 [2,2], MT128x256 [2,2], PLR 0/1, NTA 0/4, StreamK, DepthU 128 (20 kernels; client times on the shared GPU 7, ranking only, [sweep8-client.txt](results/sweep8-client.txt)): production [2,2] NTA0 114.0–115.2 client µs, [4,1] 116.7, [1,4] 118.2, NTA4 +7, MT256x128 149, MT128x256 157. The production kernel is the best TensileLite kernel; no chain row.

### Hand-written base

One kernel replaces the generated one; its parts carry the report's names (FlyDSL's tile, 4 waves instead of 8):

- Decomposition: 256 weight rows × 256 tokens per workgroup, 1024 workgroups (4 per CU in sequence, 1 resident: 512 registers per wave, 160 KB LDS). Wave w owns weight rows 64w..64w+63 and all 256 tokens: 64 `v_mfma_scale_f32_16x16x128_f8f6f4` per K tile, accumulators in `a[0:255]`.
- `preshuffle-to-registers`: preshuffled weights straight to VGPRs, 8 × `buffer_load_dwordx4` per wave per K tile, 2 K tiles ahead in 4 register buffers.
- `whole-row-activation-copies` + `lds-ring`: tokens by LDS-DMA into a 4-stage, 32 KB-per-stage ring, each copy 8 whole 128-byte token rows, 16-byte chunks XOR-swizzled so the `ds_read_b128` of 16 rows is conflict free.
- `lds-read-prefetch`: token blocks read 3 blocks ahead into an 8-slot register ring; one barrier per K tile.
- Scales: per K-tile pair 2 weight-group and 8 token-group dwords per lane straight to VGPRs in the hipBLASLt MX layout, one pair ahead.
- `weight-sharing-xcd-map`: tile g = (wg % 8) · 128 + wg / 8 (XCD-contiguous blocks of 128 tiles), groups of 8 token tiles × 32 weight tiles, token tile fastest: each XCD works on 8 token tiles × 16 weight tiles, at any time on 8 token × 4 weight tiles. Without it (tile = workgroup id) the final kernel is +11.3 µs ([abl3](results/abl3.json), [abl4](results/abl4.json): +11.28 / +11.11).
- `whole-line-output-store`: each wave's BF16 tile staged in a private 8 KB LDS area, every `buffer_store_dwordx4` writes 8 whole 128-byte lines (not split out as a separate row here; l512 measured −4.33 µs and big16k −26.7 µs for it against 8-byte stores).

The emitter needs a 2-tile loop body here because 10 K tiles per tile is not a multiple of the 4-step period of the weight buffers and token stages; the half-1 store's `ds_read` buffer is the weight buffer of the tile's K tile 8 (big16k's fixed `v[80:111]` holds the next tile's first weights when K tiles per tile is not a multiple of 4: every second tile was wrong until fixed).

### `tail-overlap`

Last 2 K tiles computed token half by token half; half 0's stores interleaved with half 1's 64 MFMAs. −0.98 (−1.12 to −0.87). At the final structure, without it: +3.1 µs ([a1](results/a1.json), with nt loads and stores).

### `prefetch-across-persistent`

big16k's name (new; FlyDSL launches one workgroup per tile). 256 workgroups × 4 tiles (tile k of workgroup wg is the base kernel's workgroup k · 256 + wg, so the XCD map is unchanged); the next tile's first 2 weight K tiles, 3 token stages and first scale pair are loaded during the current tile's last K tiles (load descriptors switch to the next tile's bases; past the last tile they get `num_records` 0, so every tile runs the same code). The first K tile of a tile uses C = 0. −6.12 (−6.18 to −6.06).

### `output-store-hint`

`sc1` on the output stores: −1.29 (−1.60 to −1.23). In separate paired runs: `sc1` −1.42 / −1.53, `sc0 sc1` −1.58, `sc0` ±0.03, `nt` +1.4 to +2.6, `nt sc1` +1.3 ([t6](results/t6.json), [t7](results/t7.json), [abl1](results/abl1.json)). FlyDSL stores with the default policy.

## Where the time goes now

Thread trace (rocprofv3 ATT, eager, ~2.0 GHz, one shader engine's waves; [att/](results/att)):

| Kernel | last wave end | per-wave lifetime (cycles) | to first MFMA | MFMA span | after last MFMA |
|---|---:|---:|---:|---:|---:|
| final (c4) | 69.8 µs | 134.6k | 8.2k | 121.6k | 4.9k |
| same structure without output stores (diagnostic; tile groups of 16, plain stores) | 56.9 µs | 106.5k | 6.8k | 97.4k | 2.2k |
| FlyDSL `8w_1x0` (8 waves, 2 per SIMD, 4 tiles per CU in sequence) | 93.2 µs | 42.6k per tile | 8.0k | 26.1k | 8.8k |

Per wave of the final kernel: MFMA issue 57.7k cycles (MFMA pipe busy 81.9k = 2560 × 32), weight-load issue 17.7k (12.7k stalled), token-copy issue 14.1k (10.7k stalled), LDS reads 9.9k, VALU 9.5k (epilogue conversion), SALU 8.1k, `lgkmcnt` waits 7.4k, stores 5.3k (4.2k stalled), barriers 2.7k. FlyDSL's waves spend 25 % of their time at barriers.

Diagnostics (wrong output, [px1](results/px1.json)–[px6](results/px6.json); sustained replay):

| Variant of the final kernel | µs | W | MHz | cycles |
|---|---:|---:|---:|---:|
| final | 95.4–95.8 | 1000 | 1550–1564 | 149k |
| no output stores | 75.5–75.7 | 1000 | 1482 | 112k |
| no MFMAs (same loads and stores) | 75.8–76.0 | 852 | 2118 | 161k |
| no MFMAs, no stores (loads only) | 49.0–49.3 | 800 | 2195 | 108k |
| weight loads only / token copies only | 31.5 / 29.8 | 760 / 809 | 2195 | 69k / 66k |
| stores only (same epilogue, no loads, no MFMAs) | 36.9–37.3 | 915–944 | 2120 | 79k |
| loads only, half of the CUs (XCDs 4–7 exit) | 49.6 | 564 | 2190 | 109k |
| stores only, half of the CUs | 28.1 | 690 | 2100 | 59k |

Reading: the data movement of this tile (per CU and call 2.56 MB of loads from L2 and 0.5 MB of stores) takes ~76 µs at 2.1 GHz even without MFMAs; loads are limited per CU or per XCD, not device-wide (with half the XCDs idle they take the same time), stores mostly so too (28 of 37 µs remain with half the XCDs) and loads and stores do not overlap. Under the power cap the MFMAs lower the clock to ~1.55 GHz. The output stores cost ~20 µs of the final kernel; removing them would also remove their energy (the no-store kernel runs at a lower clock because its MFMA density is higher).

## Tried, not kept (paired, rotating activations unless marked; same runs as the compared kernel)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| Non-temporal weight loads (`weight-load-hint`, l512's step) | final | +2.73 / +2.21 | abl1/2 |
| Non-temporal output stores | final | +2.58 / +2.28 | abl1/2 |
| Tile groups of 4 / 16 token tiles instead of 8 | final | +4.16 / +3.92, +2.22 / +1.47 | abl1/2 |
| 3 token stages instead of 4 | final | +2.86 / +2.62 | abl1/2 |
| Token read lead 4 blocks instead of 3 | final | −0.07 / −0.12 | abl1/2 |
| Previous tile's half-1 store under the next tile's first 2 K tiles (half 0), `epilogue-overlap` form | final | +4.04 / +3.92 | abl1/2 |
| `store-spread` (big16k's): 3-stage ring + 16 KB staging per wave, half 1 converted under the next tile's first 32 MFMA slots and stored over the next 96 / 200 / 400 / 500 slots ([emit8s.py](patches/emit8s.py)) | final | +3.68 / +3.54 / +3.65 / +3.64 | [ss1](results/ss1.json) |
| Double-buffered accumulators: 256×128 sub-tiles, each sub-tile's store spread over the next sub-tile (beyond FlyDSL; weights loaded twice per tile, [emit8h.py](patches/emit8h.py)) | final | +14.39 / +14.43 | abl1/2 |
| Wave pairs share the staging area so every store writes 4 tokens × 2 whole lines (256 bytes contiguous) instead of 8 tokens × 1 line | final | +0.19 / +0.23 / +0.30 | e2a, abl3/4 |
| One workgroup per tile (1024 workgroups) instead of persistent | before `sc1` (shared activations) | +3.8 | a1 |
| Without `tail-overlap` / a tail of 1 K tile instead of 2 | before `sc1` (shared activations) | +3.1 / +0.3 | a1, t6 |
| Weight-load issue doubled (diagnostic, correct output) | before `sc1` (shared activations) | +5.2 (no stores: +2.6) | t4 |
| Per-tile scale loads only once (diagnostic) | before `sc1` (shared activations) | −0.6 | t2 |
| Workgroups on XCDs 4–7 start 4k / 8k / 16k / 32k cycles late (desynchronizes the store bursts; diagnostic) | before `sc1` (shared activations) | +0.6 / +1.4 / +2.6 / +7.0 | t3 |

Notes on the store experiments: spreading the stores in time (store-spread, double-buffered accumulators, HEADH) never helped here; the store cost tracks the unique bytes written. Two store-pattern diagnostics that seemed to show a 6 µs gain from contiguous 1 KB stores (`DGSTLIN`, `DGSTPAT`) wrote overlapping lines (fewer unique bytes) and are not evidence; the correct two-line variant above is ±0.

## Notes and pitfalls

- gfx9 hazard: `s_add_u32 m0, …` immediately followed by `buffer_load_dwordx4 … lds` needs one wait state (LLVM `ReadM0LdsDma`; `llc -mcpu=gfx950` inserts `s_nop 0`, verified). The emitters of l512 and big16k lacked it; here a 512-workgroup variant failed the strict check once on one slot and passed on reruns. All kernels here insert `s_nop 0` (round8/coverage `hazfix.py`: 0 findings).
- K tiles per tile (10) not a multiple of the buffer period (4): loop body of 2 tiles, and the half-1 store buffer must be a weight buffer that is free (see Hand-written base).
- Shared activations flatter every kernel; with per-slot activations FlyDSL loses 4–5 µs, ours ~2.5.

## Artifacts

- [patches/](patches): `emit8.py` (final emitter; options S, D, R, NS, NW, GRID, GM, TAILH, HEADH, QRB, WPOL, STNT, EPI2, M0NOP, FT; diagnostics DGNOST, DGNOMFMA, DGNOLD, DGNOW, DGNOB, DGNOSC, DGW2, DGHALF, DLY, NOXCD, DGSTLIN, DGSTPAT), `emit8h.py` (double-buffered accumulators), `emit8s.py` (store-spread), `build_chain.sh`, `rt.py` (runner; `RT_XROT`, `RT_SLOTS`, `RT_STRESS`, modes check/time/ptime/stress/dump/once), `chainsum.py`, `tsum.py`, `vrun.sh`, `gated.sh`, `gate.py`, `idle.sh`, `run.sh`, `in.sh`, `dx.sh`, `sync.sh`, `att.sh` + `att_*.py` (`att_top.py`, `att_prof.py`: per-instruction and per-code-region stalls), `pmc.sh`, `pmc_sum.py`, `kt.sh`, `kt_sum.py`, `cmpdump.py`, `gen.sh`, `pick.py`, `launch_bridge.py`.
- [cfg/sweep8.yaml](cfg/sweep8.yaml): TensileLite sweep. Kernels: hashes of every chain row and ablation in [kernels/SHA256SUMS](kernels/SHA256SUMS) (`.s` not committed; `build_chain.sh` regenerates them from big16k's template).
- [results/](results): every timing, check, ptime and counter JSON named above, thread-trace summaries ([att/](results/att)), counter summaries ([pmc/](results/pmc)), gate records ([idle/](results/idle)).
- Remote: `round7/big8k` on the MI350X host (captures, raw thread traces).
- Published as [`ea2cd604fd`](https://github.com/rkayaith/rocm-libraries/commit/ea2cd604fdd0d168a9dfdf864da51af1d26033ee) "mxfp8-proto: big8k" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto` (parent `8be394fc80`), under `projects/hipblaslt/prototypes/mxfp8-proto/big8k/` (this file as README.md, emitters, scripts, configs, results; no `.s`).
