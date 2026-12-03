# shortk: the three short-K ties become wins (M=5120 N=32 K=2048, M=5120 N=4 K=2048, M=8192 N=4 K=1280)

PyTorch `Y[N, M] = X[N, K] @ W[M, K].T` with MXFP8 E4M3 operands, UE8M0 scales (1×32 activation blocks, 32×32 weight blocks) and BF16 output; all dimensions are hipBLASLt problem dimensions: M = H2 (weight rows, A), N = T (tokens, B), K = H1. All three shapes were ties in round8/retime48 under full rotation (M=5120 N=32 K=2048 −0.037 µs, M=5120 N=4 K=2048 −0.044, M=8192 N=4 K=1280 −0.021 vs the FlyDSL best).

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs), timing and every unvalidated or diagnostic kernel on physical GPU 6 (PCI `0000:e8:00.0`), shared dev GPU 7 (PCI `0000:f9:00.0`) used once by mistake for an unvalidated kernel (see Notes). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk` (round7 environment image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, asmlab `62827327` ([results/environment-audit.json](results/environment-audit.json)).

## Result

| M | N | K | hipbmm default | Previous final (retime48) | **Final** | FlyDSL tuned | FlyDSL best per run (config) | Final Δ vs FlyDSL best | Final Δ vs FlyDSL tuned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 5120 | 32 | 2048 | 12.045 | 4.614 | **4.523** (4.522, 4.524, 4.523) | 4.675 | 4.639, 4.639, 4.637 (`t32x32x512_w1x2_nb4_sk1_bd2_nt_sps`) | −0.114 (−0.117 to −0.114) | −0.153 (−0.154 to −0.149) |
| 5120 | 4 | 2048 | 4.919 | 3.840 | **3.725** (3.725, 3.726, 3.721) | 3.882 | 3.873, 3.860, 3.866 (`t16x32x128_w1x2_nb9_sk1_nt_sps`) | −0.144 (−0.148 to −0.133) | −0.159 (−0.177 to −0.156) |
| 8192 | 4 | 1280 | 4.693 | 3.672 | **3.544** (3.523, 3.544, 3.601) | 3.671 | 3.660, 3.662, 3.663 (`t16x32x128_w1x2_nb8_sk1_nt_sps`) | −0.118 (−0.137 to −0.061) | −0.126 (−0.148 to −0.067) |

µs, medians of three repeated paired runs in three different orders (per-run values in parentheses); Δ = median (min to max) of the per-run paired differences ([fin1](results/fin1-32_2048_5120.json), [fin2](results/fin2-32_2048_5120.json), [fin3](results/fin3-32_2048_5120.json) and the same names for `4_2048_5120` and `4_1280_8192`; [patches/summ.py](patches/summ.py)). "FlyDSL best" is the fastest validated FlyDSL row of each run: the production call (tuned) plus a neighbourhood sweep of its config in every run (8 named configs at N=32, 2 rejected by FlyDSL for K=2048; 6 at N=4; [patches/flysweep.py](patches/flysweep.py), table below). "Previous final" is the retime48 kernel's position in the same runs (row `base`).

M=8192 N=4 K=1280 has run-stable timing bands per kernel instance (see [Timing bands at M=8192 N=4](#timing-bands-at-m8192-n4)): the nine instances of the final kernel in the three runs (final row plus its two sacrificial copies per run) are 3.523–3.614 µs, median 3.564, Δ vs FlyDSL best −0.098 (−0.137 to −0.048); every instance beats the FlyDSL best. At the other two shapes the nine instances agree within 0.009 µs (N=4: 3.717–3.726, Δ −0.144 (−0.151 to −0.133); N=32: 4.519–4.524, Δ −0.117 (−0.120 to −0.113)).

All rows after the hipbmm default are hand-written (N=4: [patches/gen3.py](patches/gen3.py), the skinny generator) or hand-patched assembly (N=32: [patches/fast.py](patches/fast.py), the s5120 emitter on the generated TensileLite MT32x32x256 2-wave kernel), replayed on the production `hipb_mm` launch of each shape. [patches/build_final.sh](patches/build_final.sh) builds every chain row, final and leave-one-out kernel (hashes in [kernels/fin/SHA256SUMS](kernels/fin/SHA256SUMS)); every kernel is padded by coverage's `hazfix.py` and `hazscan.py fix` and `hazscan.py scan` reports 0 sites.

## Chains

### M=5120 N=32 K=2048

| Kernel | µs | Δ vs previous row |
|---|---:|---:|
| hipbmm default (MT64x64x256, 8 waves, grid 64) | 12.045 | |
| Base: round8/s5120 `c8_fin` (coverage/retime48 `f2_m5120`), all hazscan rules padded (the retime48 kernel has 63 hazscan sites: 40 valu-sgpr-valu, 15 valu-exec-rwlane, 4 valu-mfma-src, 4 valu-permlane): 160 two-wave WGs of 32 weight rows, all 8 K tiles of 256 | 4.614 | −7.430 (−7.438 to −7.429) |
| + [`activation-lookahead`](#activation-lookahead): activation K tiles 0–5 in the prologue, tiles 6 and 7 issued at the waits of K tiles 0 and 1 | 4.540 | −0.073 (−0.074 to −0.069) |
| + [`cross-tile-lds-prefetch`](#cross-tile-lds-prefetch) (new name): K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs | **4.523** | −0.018 (−0.018 to −0.017) |
| FlyDSL best per run / tuned | 4.639 / 4.675 | |

Every row is bitwise equal to the production `hipb_mm` output (`39411445ce65bf22`), as is FlyDSL's. Leave-one-out at the final (same runs): without `activation-lookahead` +0.073 (+0.066 to +0.074); without `cross-tile-lds-prefetch` +0.018 (+0.017 to +0.018).

### M=5120 N=4 K=2048 and M=8192 N=4 K=1280

| Kernel | M=5120 µs | Δ | M=8192 µs | Δ |
|---|---:|---:|---:|---:|
| hipbmm default (shipped skinny custom kernel) | 4.919 | | 4.693 | |
| Base: coverage `sk8` (round8/skinny gen3: `row-slice-mfma` 8 rows × 2 K slices per one-wave WG, grid M/8 = 640 / 1024, `kernarg-preload-loads`, `activation-lds`, `nontemporal-weights`, `load-order`, `xcd-grouping`, `aligned-slices`; expanded weight scales) | 3.840 | −1.078 (−1.098 to −1.072) | 3.672 | −1.002 (−1.021 to −0.985) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): the WG's 32×32 weight-scale row LDS-DMA'd once, one `ds_read_u8` per MFMA step | 3.756 | −0.086 (−0.087 to −0.081) | 3.583 | −0.100 (−0.124 to −0.084) |
| + [`register-epilogue`](#register-epilogue): diagonal sum by two DPP adds, one dword store per lane | **3.725** | −0.030 (−0.036 to −0.029) | **3.544** | −0.004 (−0.078 to +0.019) |
| FlyDSL best per run / tuned | 3.866 / 3.882 | | 3.662 / 3.671 | |

All N=4 rows are bitwise equal to each other (`e90b5121d2fa6547` at M=5120, `932e1614c04d5ebd` at M=8192: same summation order); the production skinny kernel sums differently. Leave-one-out at the final (same runs): without compact scales +0.094 (+0.092 to +0.100) at M=5120 and +0.072 (+0.060 to +0.131) at M=8192; without the register epilogue +0.030 (+0.029 to +0.036) and +0.004 (−0.019 to +0.078). At M=8192 the register-epilogue Δ is inside the instance bands (below); an earlier single run measured −0.042 ([a12-8192n4](results/a12-8192n4.json)). It is kept (fewer instructions, no LDS round trip, never slower within the bands).

## Steps

### `activation-lookahead`

Name from round8/s5120 (new there). Goal: fewer vector-memory requests queued ahead of the first weight and activation tiles. Only activation K tiles 0–5 are issued in the prologue; tile 6 is issued right after K tile 0's wait and tile 7 after K tile 1's (`lb=6`, the weight issue unchanged: 2 weight K tiles before the kernel-argument wait, weights 4 K tiles ahead). Under the shared-activation binding s5120 measured ±0 for this; under full rotation (fresh activations every call, round8/rotgap) it is −0.073. Sweep at the base ([a9](results/a9-n32.json), [a7](results/a7-n32.json)): lb=3 +0.096, lb=4 −0.038, lb=5 −0.040, lb=6 −0.064, lb=7 −0.065, lb=6 issued before the wait ±0 vs after. FlyDSL issues all of its activation stages (nb4 × 512 K = all of K) before its first barrier ([s5120 FlyDSL ISA](../s5120/results/flyasm/t32x32x512_bd2_nt.s) lines 145–275); this step goes beyond FlyDSL.

### `cross-tile-lds-prefetch`

New name (the s5120 fast-path bundle already contains `lds-read-prefetch`, the within-tile part). Goal: hide the LDS read latency of the next K tile under the current tile's MFMAs. K tile t+1's `vmcnt` wait, barrier and its scale and activation `ds_read`s are issued before K tile t's 4 MFMAs (`lrp=1`, each MFMA still behind its own partial `lgkmcnt`). FlyDSL does the same per 512-K stage: the next stage's `s_waitcnt vmcnt` and `s_barrier` precede the current stage's last MFMA (FlyDSL ISA lines 382–385, 451–453). s5120 measured +0.075 for this under the shared binding at its earlier kernel (data arrived later than the loop needed it); with `activation-lookahead` under full rotation the waits are short and the thread trace shows the `lgkmcnt` stalls drop from 1125 to 167 cycles per wave. Variants ([a13](results/a13-n32.json)): `lrp=2` (between the MFMA pairs) −0.014, `lrp=1` without the per-MFMA partial waits −0.018, `lrp=2` without them +0.014.

### `AIHPBLAS-5999-compact-scales`

FlyDSL's weight-scale format: the compact `SW[M/32, K/32]` tensor (10 KB at M=5120 K=2048 instead of 327 KB of expanded 1×32 scales). With 8 contiguous rows per WG all rows share one 32-row scale block, so one dword LDS-DMA load of K/32 lanes (64 bytes at K=2048, 40 at K=1280) fills a 256-byte panel with the issue of the activation loads, and each MFMA step reads the lane's MX-block byte `4S·s + S·g + q` (g = lane/16, q = K slice) with `ds_read_u8`; the zero-extended byte is the MFMA scale operand (no `v_lshrrev`). It replaces one dword `buffer_load` per step (8 / 5 per wave) that read 8 different expanded scale lines. FlyDSL reads the same tensor with `ds_read_u8` (round8/s5120 FlyDSL ISA lines 304–306); dec25600 used a per-wave LDS scale ring for its persistent kernel. Bind layout `plc` (row-major weights, compact scales; [patches/rt.py](patches/rt.py)).

### `register-epilogue`

Name from round8/dec25600 (new there). The 16×16 MFMA result holds rows i = 2r + q and columns j = 2t + q' (row-slice packing, S = 2); the wanted sums D[2r][2t] + D[2r+1][2t+1] sit in adjacent lanes, so two `v_add_f32_dpp … quad_perm:[1,1,3,3]` give the sums of rows 2g and 2g+1 in the even lanes, packed into one BF16 pair and stored as one dword per lane (16 B per token per WG). It replaces the `s_nop 15`, `ds_write_b128`, `lgkmcnt` wait, two `ds_read_b32`, wait and 32 single-BF16 stores of the LDS epilogue. Beyond FlyDSL: FlyDSL's decode tile (16 tokens × 32 rows, no slice packing) has no diagonal reduction.

## FlyDSL configs (same buffers, every final run)

| Shape | Config (prefix `flydsl_bmm_mxfp8_mfma_`) | µs, median (per run) |
|---|---|---:|
| M=5120 N=32 K=2048 | `t32x32x512_w1x2_nb4_sk1_bd2_nt_sps` | **4.639** (4.639, 4.639, 4.637) |
| | `…_nb5_sk1_bd2_nt_sps` / tuned `…_nb5_sk1_bd2_nt` / `…_nb4_sk1_bd2_nt` | 4.668 / 4.675 / 4.696 |
| | `…_nb5_bd1_nt` / `…_nb5_bd2_nt_xcd` / `…_nt_xcd_sps` / `…_nb5_bd2` / `…_nb5_bd3_nt` | 4.780 / 4.809 / 4.810 / 4.993 / 5.066 |
| | `…_nb6_…`, `…_nb7_…` | rejected by FlyDSL (bad tile for K=2048) |
| M=5120 N=4 K=2048 | `t16x32x128_w1x2_nb9_sk1_nt_sps` | **3.866** (3.873, 3.860, 3.866) |
| | `…_nb10_nt_sps` / tuned `…_nb8_nt_sps` / `…_nb8_nt` / `…_nb8_nt_xcd_sps` / `…_nb7_nt_sps` / `…_nb8_sps` | 3.880 / 3.882 / 3.954 / 3.969 / 4.201 / 4.249 |
| M=8192 N=4 K=1280 | `t16x32x128_w1x2_nb8_sk1_nt_sps` | **3.662** (3.660, 3.662, 3.663) |
| | tuned `…_nb9_nt_sps` / `…_nb10_nt_sps` / `…_nb11_nt_sps` / `…_nb9_nt_xcd_sps` / `…_nb9_nt` / `…_nb9_sps` | 3.671 / 3.672 / 3.674 / 3.777 / 3.940 / 4.042 |

## What is left

Load- and compute-removal diagnostics at the finals (wrong output, one paired run each, [dfin-n32](results/dfin-n32.json), [dfin-4_2048_5120](results/dfin-4_2048_5120.json), [dfin-4_1280_8192](results/dfin-4_1280_8192.json); the final measured 4.525 / 3.698 / 3.495 in these runs):

| Diagnostic | M=5120 N=32 | M=5120 N=4 | M=8192 N=4 |
|---|---:|---:|---:|
| empty kernel (`s_endpgm` at entry: launch, graph gap) | 1.879 | 1.889 | 1.912 |
| one weight step only (N=4) / no loads at all (N=32) | 2.720 | 2.911 | 2.770 |
| weights only (no activation or scale loads, no LDS reads, no MFMAs) | 3.741 | 3.567 | 3.452 |
| all loads, no LDS reads and no MFMAs | 4.339 | 3.643 | 3.429 |
| no activation / token-scale loads (compute kept) | 3.913 | 3.690 | 3.503 |
| no weight loads (compute kept) | 3.107 | | |
| activations only, no compute (N=32) | 2.413 | | |
| final | 4.525 | 3.698 | 3.495 |

N=4: the finals are 0.13 µs (M=5120) and 0.04 µs (M=8192) above the kernel that only streams the weights; the rest is the weight stream itself (10.5 MB at both shapes, 1.68 / 1.54 µs above the empty kernel, i.e. 6.2 / 6.8 TB/s including the first DRAM latency). Thread trace (rocprofv3 ATT, one dispatch under full rotation, per-wave medians; [results/att](results/att)): our M=5120 waves spend 39% of their time in `s_waitcnt vmcnt` (the weight data), prologue 230 ns, first data 1306 ns after it, MFMA span 128 ns, 221 ns after the last MFMA; last wave end 2527 ns after the first wave start vs FlyDSL's 2880 (FlyDSL: prologue 281, first data 719, MFMA span 1106, after 180 ns). M=8192: last wave end 2461 vs FlyDSL 3015. What remains is DRAM latency and bandwidth of the weight stream.

N=32: weights alone take 3.741, the activations (64 KB per WG from L2 into LDS, 10.5 MB per call over the 160 active CUs) add 0.60 and are not hidden behind the weights (activations alone without compute 2.413: the two streams add), compute adds 0.19. The thread trace of the final ([att/xlds](results/att/xlds/summary.txt)) shows 32% of the wave time stalled issuing LDS-DMA activation loads (2330 cycles per wave; FlyDSL 1442) and 12% issuing weight loads: the CU's vector-memory path accepts new loads only as earlier ones return. FlyDSL's waves issue the same bytes (its 40 LDS-DMA loads per wave, our 35). Removing the issue pressure requires fewer bytes per CU, i.e. more CUs per output tile, which needs a cross-WG reduction; the attempts below show the extra global traffic and the exchange cost more than the per-CU gain at this size. The ATT phase times perturb the kernel by several hundred ns (wave starts are staggered over ~16k cycles under tracing) and are used for the instruction-class split only.

## Tried, not kept (paired, µs; one run unless stated; Δ vs the kernel named)

M=5120 N=32 K=2048 (vs the base `f2` unless noted):

| Idea | Δ |
|---|---:|
| `cu-balanced-grid` (new, as round8/skinny): 256 two-wave WGs of 20 weight rows (wave 1: 4 rows of a shared 16-row group, other weight lanes out of bounds, masked stores; quads of 4 WGs per XCD), per CU 40 KB weights + 64 KB activations ([a4](results/a4-n32.json), [d2](results/d2-n32.json)) | +0.045, +0.062 |
| Asymmetric split with a data-flag exchange (new, beyond FlyDSL): 160 consumer WGs compute K tiles 2–7 of their tile, 96 producer WGs on the otherwise idle CUs compute K tiles 0–1 of 1 or 2 tiles (4-wave WGs, one 2-wave pair per tile) and store `partial + 1` into the zero-invariant StreamK flags buffer; consumers poll, add, reset (round8/m128c protocol; [patches/stitch.py](patches/stitch.py), `xmode=c|p`): first poll after the last MFMA (two runs) / issued at consumer K tile 3, 4, 5 ([a5](results/a5-n32.json), [a6](results/a6-n32.json)) | +0.072, +0.066 / +0.113, +0.096, +0.003 |
| Same without any exchange (diagnostic) / consumers only / producers only ([d4](results/d4-n32.json)) | −0.153 / −0.561 / −1.002 |
| K-order rotation (new): WG w computes its K tiles in the order (t + w/8) mod 8 (DRAM channel spread of the 32 KB-strided weight streams; not bitwise equal to production) ([a8](results/a8-n32.json)) | +0.145; with lb=6 +0.171 (vs lb=6) |
| Weight tiles at entry / ahead (pre / la): 2/5, 2/6, 2/8, 3/6, 4/8 ([a7](results/a7-n32.json)) | +0.031, +0.153, +0.780, +0.171, +0.689 |
| At lb=6: la=3 / pre=3 / pre=1 ([a9](results/a9-n32.json)) | +0.014 / +0.036 / +0.094 (vs lb=6) |
| Activation-loader waves (s5120's `ldw`: 4-wave WGs, waves 2–3 load all activations) ([a7](results/a7-n32.json)) | +0.076 |
| Post-wait issue orders interleaving weight and activation tiles (4 orders) / weights first ([a10](results/a10-n32.json)) | +0.106 to +0.119 / −0.002 (vs lb=6) |
| Weight loads `nt sc1` / `nt sc0`; activation loads `sc0` / `nt` ([a10](results/a10-n32.json)) | −0.003 / −0.001; ±0.000 / +1.655 (vs lb=6) |
| All-CU stream-K decomposition without reduction (diagnostic: 256 WGs × 5 K tiles) / 160 WGs × 4, 5, 6 K tiles / 256 WGs × 4 ([d2](results/d2-n32.json), [d3](results/d3-n32.json)) | −0.415 / −1.021, −0.808, −0.608 / −0.672 |

The diagnostics bound the split designs: at a fixed number of K tiles per WG, using 256 instead of 160 WGs is slower (+0.35 to +0.38: more total activation traffic), and at equal total traffic the all-CU split is −0.42 before any reduction. A stream-K split has, for most tiles, a partner whose last segment ends with the reducer's, so the reducer waits one store-visibility round trip (about 0.3–0.5 µs, round8/m128c); the asymmetric split avoids that wait but its producers' traffic slows the consumers by 0.41 (consumers alone 4.04, with producers 4.45, no exchange).

M=5120 N=4 / M=8192 N=4 (vs the kernel in brackets):

| Idea | M=5120 Δ | M=8192 Δ |
|---|---:|---:|
| Persistent decode kernel of round8/dec25600 (`gen7`: one 4-wave WG per CU, `persistent-weight-ring`, `aligned-slices` 4×4, `simd-balanced-split`, `register-epilogue`) [sk8] ([a1](results/a1-5120n4.json)) | +0.334 | |
| gen3 grids R=5 S=2 (1024 WGs) / R=4 S=4 (1280 WGs) [sk8] ([a1](results/a1-5120n4.json)) | +0.187 / +0.041 | |
| Weight steps before the activation loads (`xpos`, final 2 at M=5120, 1 at M=8192): 0, 1, 3, 4, 8 / 0, 2, 3, 5 [csa] ([a3](results/a3-5120n4.json), [a3-8192](results/a3-8192n4.json)) | +0.250, +0.090, +0.068, +0.113, +0.762 | +0.213, +0.083, +0.100, +0.584 |
| No XCD grouping / weights `nt sc1` / weights without `nt` / no activation zero pad [csa] ([a11](results/a11-5120n4.json), [a11-8192](results/a11-8192n4.json)) | +0.095 / +0.005 / +0.075 / +0.003 | +0.194 / +0.097 / – / +0.092 |
| No kernarg preload (diagnostic) [final, instance pairs] ([band2](results/band2-8192n4.json)) | | +0.002 to +0.164 |

Single-run Δs at M=8192 lie inside its instance bands (±0.08, below). Diagnostics at the base `sk8` (M=5120, [d1](results/d1-5120n4.json)): no weight-scale loads −0.085, no activation loads −0.067, no LDS reads or MFMAs −0.023, weights only −0.206: the expanded-scale loads were the largest non-weight cost, which led to the compact-scale step.

## Timing bands at M=8192 N=4

Using the gpu-perf-debugging skill's rule (distinct clusters with low within-run variance are a state difference, not noise): at M=8192 N=4 every instance of our kernels (a separately loaded code object and launch, identical code) sits in a band that is stable over the 4 forward/reverse passes of a run, but identical instances in the same run differ: 8 instances of the final in one run measured 3.504, 3.518, 3.519 (sacrificial), 3.567 and 3.595–3.599 (×5) ([band1](results/band1-8192n4.json)), in another 3.499–3.582 ([band2](results/band2-8192n4.json)); band membership changes from run to run and does not follow creation order. Clocks and power are the same for all instances (interleaved passes, one telemetry trace), FlyDSL's rows in the same runs are stable (3.645–3.663), and the bands do not appear at M=5120 N=4 or N=32 (instances within 0.009 µs). The cause is a per-instance placement effect we did not isolate (candidates: code-object or kernarg placement of the kernarg-preloaded 1024-WG launch; a no-preload build is slower and also banded). The result table therefore also reports all nine final instances; the slowest instance still beats the FlyDSL best by 0.048.

## Validation

On GPU 6 (unvalidated kernels are run only there), every timed run re-checks all its rows; additionally ([results/val-*.json](results), [results/valneg-*.json](results)): every chain row, final and leave-one-out kernel passes the strict FP32 probe on all slots (relative L2 0.00166 / 0.00165 / 0.00165, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), is bitwise deterministic over 20 launches, has 0 mismatches in a 300-launch bitwise stress over the rotation slots (reference: the production output at N=32, the kernel's own slot-0 output at N=4), and fails with the weight scales rolled by one byte (relative L2 1.17 / 0.83–1.16 / 0.83–1.15). The N=32 rows are bitwise equal to the production `hipb_mm` output. The FlyDSL rows pass the same strict, determinism and negative checks. The exchange kernels (`xmode`) are not in any final; they passed the strict probe and determinism only.

## Timing method and gate

asmlab graph replay through coverage's `rt.py` with full rotation (`RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales; 39 slots, ≥ 400 MiB per variant, distinct pointers checked in every JSON), two traversals, five warm-ups, 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Every hipBLASLt-side variant and FlyDSL read the same activation and weight bytes (FlyDSL with its compact weight scales, which the `pc`/`plc` rows also read). Timer rule (round8/hazsweep, retime48): sacrificial copies of the final (`sacL`, `sacR`) flank the production row in both pass directions, and the three final runs use three different orders ([patches/fin_runs.sh](patches/fin_runs.sh)). Gate ([patches/tm.py](patches/tm.py), relaxed gate of round8/COORDINATOR): GPU 6 at 0% busy and baseline VRAM before and after, `amd-smi process` sampled every 2 s, foreign VRAM 0 and foreign GFX-time growth 0 (idle foreign KFD contexts 0–2), FlyDSL tuned within 2% of the previous accepted paired median of the shape (max drift in the final runs 0.34%); every final run passed on its first attempt ([results/idle](results/idle)). Power 636–671 W median per run (1000 W cap), shader clock 2170–2191 MHz median.

## Notes

- 15:29Z: one unvalidated N=32 kernel (`b20`, guard values wrong for its grid) ran a launch-guard `s_trap` on shared GPU 7 and raised an HSA exception in this task's process only; NOTE sent; from then on every check of an unvalidated kernel ran on GPU 6 (`check6`/`neg6` modes in [patches/run.sh](patches/run.sh)). The N=4 candidate checks before that (gen7, gen3 variants, c5, c8) also ran on GPU 7; they passed.
- The fast.py guards for StreamK launch fields now follow launch_bridge's values for any grid (SKItersPerWG, skTiles), needed for the 256-WG variants.

## Commit

[`c682042dd0f`](https://github.com/rkayaith/rocm-libraries/commit/c682042dd0f) "mxfp8-proto: shortk" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/shortk/`: generators, harness, results, kernel hashes; no `.s`).

## Files

- Generators: [patches/fast.py](patches/fast.py) (s5120 emitter + `kofs`/`nkt`, `b20`, `xmode`/`pearly`/`xnop`/`xexit` exchange, `krot`, `nomf`), [patches/stitch.py](patches/stitch.py), [patches/gen3.py](patches/gen3.py) (skinny generator + `csa`, `repi`, `xpad`, `nopl`, `diag=empty`), [patches/gen7.py](patches/gen7.py) (dec25600, `NST % W` assert relaxed), hazard tools [patches/hazfix.py](patches/hazfix.py), [patches/hazscan.py](patches/hazscan.py).
- Builds: [patches/build_final.sh](patches/build_final.sh) (chain, finals, leave-one-out), `b1.sh`–`b15.sh` (exploration and diagnostics referenced by the runs); kernel hashes in `kernels/*/SHA256SUMS` (no `.s` committed; inputs: `ext/s5120-w2n4.s` (`128bf49c…`, round8/s5120's generated 2-wave base `w2n4.s`, hashes in [ext/SHA256SUMS](ext/SHA256SUMS)) and the retime48 kernels in `kernels/base`).
- Harness: [patches/rt.py](patches/rt.py) (retime48 runner + FlyDSL-rejected configs dropped from the order), [patches/tm.py](patches/tm.py) (gated paired timing), [patches/fin_runs.sh](patches/fin_runs.sh), [patches/summ.py](patches/summ.py), [patches/att.sh](patches/att.sh) and the ATT summarizers, [patches/capinfo.py](patches/capinfo.py).
- Results: `results/fin{1,2,3}-*.json` (final runs), `a*`/`d*`/`band*`/`dfin*` (exploration, diagnostics), `val*` (validation), `results/att/*/{summary,timeline,seg}.txt`, `results/idle/*` (gate records).
