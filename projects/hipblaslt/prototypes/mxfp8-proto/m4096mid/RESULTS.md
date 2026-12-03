# m4096mid: M=4096 N=512 and N=2048 K=1280 — hand-written kernels 2.03 µs and 3.31 µs faster than FlyDSL's best MI350X configs

PyTorch `Y[T,4096] = X[T,1280] @ W[4096,1280].T` for T=512 and T=2048 (H1=1280, H2=4096), MXFP8 E4M3 with UE8M0 scales (1×32 activation, 32×32 weight blocks), BF16 output. hipBLASLt descriptor dimensions: **M = H2 = 4096** (weight rows, A), **N = T = 512 or 2048** (tokens, B), **K = H1 = 1280** (10 K tiles of 128). Tile names: ours give weight rows × tokens; FlyDSL `t<tokens>x<weight rows>x<K>`.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing, power and profiling on physical GPU 6 (PCI `0000:e8:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-m4096mid` (round7 env image `df83b293…`): hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`, asmlab `62827327` with the round-7 shape fixture. Harness: round8/coverage's `rt.py` (full rotation) and build/timing scripts, retargeted to GPU 6.

Prototype commit: [`dca99afd320`](https://github.com/rkayaith/rocm-libraries/commit/dca99afd32042dd3672dfdb195ece94daeaf4aa1) ("mxfp8-proto: m4096mid" on `rkayaith/mxfp8-proto`, `projects/hipblaslt/prototypes/mxfp8-proto/m4096mid/`: generator, harness, build lists, specs, results; no `.s`).

## Answer

| M | N | K | hipbmm default | FlyDSL tuned | FlyDSL best (config) | coverage kernel | **Final** | Final − FlyDSL best (range) | Final − hipbmm |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 4096 | 512 | 1280 | 12.282 | 8.387 | 8.387 (tuned `t128x64x128_w1x4_nb5_sk1_bd3`) | 8.894 (g128xb) | **6.347** | −2.031 (−2.050 to −2.013) | −5.922 |
| 4096 | 2048 | 1280 | 21.536 | 19.080 | 18.836 (`t128x256x128_w1x4_nb3_sk1_bd2`) | 19.684 (e8nt) | **15.530** | −3.306 (−3.321 to −3.300) | −6.041 |

- Both finals are hand-written assembly from one generator, [gen128.py](patches/gen128.py) (round8/l128's generator as generalized by coverage, extended here), with the header and kernel-argument layout of the production MT128x128 kernel. They are bitwise equal to the production `hipb_mm` output, pass the strict probe on every rotating slot, are deterministic over 20 launches, have 0 mismatches in 300 bitwise stress launches, have 0 gfx950 hazard sites (round8/hazsweep `hazscan.py`), and fail both negative controls.
- N=512: the coverage loss (+0.48 with 128 workgroups of 128×128) becomes a 2.03 µs win by [`all-cu-tile`](#all-cu-tile) (a new `TN=64` token-tile option: 256 workgroups of 128 weight rows × 64 tokens) and [`entry-fill`](#entry-fill) (whole K of the activation tile in LDS at entry), then [`output-store-hint`](#output-store-hint), [`prefetch-lookahead`](#prefetch-lookahead) and [`tail-overlap`](#tail-overlap). The final is bound by data delivery: removing all MFMAs changes nothing (+0.02).
- N=2048: FlyDSL's best decomposition (256 workgroups of 256 weight rows × 128 tokens, 4 waves of 64 rows, weights straight to registers; `gen128 RW=64`) plus [`weight-sharing-xcd-map`](#weight-sharing-xcd-map), [`output-store-hint`](#output-store-hint), [`prefetch-lookahead`](#prefetch-lookahead), plain weight loads ([`nontemporal-weights`](#nontemporal-weights) removed, as FlyDSL's best config) and a generalized [`tail-overlap`](#tail-overlap). The final runs at the power cap (998 W, 2.0 GHz) and uses 15.3–15.5 mJ per call against FlyDSL's 18.7–18.8 mJ.
- Generator bug found and fixed: coverage's `gen128.py` copied the weight-scale panels of a 64-row wave (`RW=64`) with the 1 KB-rounded LDS pitch as the global offset, which is wrong when K % 1024 != 0 (K=1280: the second 32-row group read the wrong scales, relative L2 0.75). No coverage kernel used `RW=64`: every coverage `gen128` build (build_big.sh, specs) is `RW=32`, and the l128 final is `RW=32` at K=6144, so no published number is affected.

## Method

- **Binding.** asmlab graph replay through [rt.py](patches/rt.py) with `RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales; 69 slots (N=512, 400 MiB) or 52 slots (N=2048, 402 MiB), 64 slots in run 2; more than the 256 MB MALL. Our kernels and FlyDSL read the same activation bytes and the same preshuffled weight slots (byte equality asserted, `slot_check` in every JSON); FlyDSL reads its own compact 32×32 weight-scale tensors. hipbmm default replays a fresh production `hipb_mm` capture with row-major weights.
- **Timer.** 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Three repeated paired runs per shape with different compositions ([g1](results/g1-512.json)/[g2](results/g2-512.json)/[g3](results/g3-512.json), same for 2048): run 1 forward order with all rows, run 2 shuffled order with 64 slots, run 3 chain rows only in reversed order. Timer-order artifact (coordinator, found by hazsweep): every run puts a sacrificial copy of a chain kernel (`sac`, never reported) directly after the production variant; FlyDSL calls follow all hipBLASLt-side variants. Here the copy measures −0.018 (−0.020 to −0.003) at N=512 and +0.007 (−0.009 to +0.027) at N=2048 against its original. µs = median over the three runs; Δ = median (min to max) of the per-run paired differences ([chainsum.py](patches/chainsum.py), [chainsum-512.txt](results/chainsum-512.txt), [chainsum-2048.txt](results/chainsum-2048.txt)).
- **Gate.** Coordinator's relaxed gate in every timed run: GPU 6 at 0 % and baseline VRAM (297,766,912 B) before and after, `amd-smi process` sampled every 2 s: foreign VRAM 0 and foreign GFX-time growth 0 (idle foreign KFD contexts allowed); FlyDSL tuned drift between runs ≤ 1.2 % ([results/idle](results/idle)). Power median 821–860 W at 2.18 GHz (N=512) and 991–995 W at 1.99 GHz (N=2048).
- **FlyDSL best.** Each final run includes the tuned production call, coverage's 8-config neighbourhood sweep ([flysweep.py](patches/flysweep.py)) and the best extra configs from a wider sweep ([flywide.py](patches/flywide.py): 99 configs at N=512, 72 at N=2048; tile shapes, wave splits, `nb`, `bd`, same buffers; [fw logs](results/fw.log)). At N=512 no config beat the tuned call (next best `t128x64x128_w1x4_nb4_sk1_bd2` +0.07); at N=2048 the tuned config without `sps` is the best in every run.
- **Validation** ([val.sh](patches/val.sh), [val-512.json](results/val-512.json), [val-2048.json](results/val-2048.json), [neg-*.json](results/neg-512.json), [negb-*.json](results/negb-512.json)): every chain and leave-one-out row passes the strict probe on every slot (relative L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), is bitwise deterministic over 20 launches, is bitwise equal to the production output (N=512 `66c6ee7c…`, N=2048 `6c5bd0bc…`), has 0 mismatches in 300 launches cycling over the slots, and fails with rolled weight scales (relative L2 0.84 / 0.83); `NEG=1` builds of both finals (wrong scale byte) fail with relative L2 1.18. Every timed run repeats the strict and determinism checks. All kernels were built through `hazfix.py` and scanned with round8/hazsweep's `hazscan.py` (0 sites, [bld.sh](patches/bld.sh)).

## Chain, M=4096 N=512 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 12.282 | |
| coverage g128xb: l128 generator, 128 workgroups of 128 rows × 128 tokens (half the CUs), 5-stage ring, weights 2 ahead, per-XCD 2-D block map, plain stores | hand-written assembly (`gen128.py`) | 8.894 | |
| + [`all-cu-tile`](#all-cu-tile): `TN=64`, 256 workgroups of 128 rows × 64 tokens | hand-written assembly | 7.159 | −1.738 (−1.847 to −1.696) |
| + [`entry-fill`](#entry-fill): all 10 activation K tiles (80 KB) in LDS, issued at entry | hand-written assembly | 6.986 | −0.173 (−0.182 to −0.093) |
| + [`output-store-hint`](#output-store-hint): `nt sc1` output stores | hand-written assembly | 6.508 | −0.477 (−0.590 to −0.467) |
| + [`prefetch-lookahead`](#prefetch-lookahead): weights 4 K tiles ahead (was 2) | hand-written assembly | 6.420 | −0.088 (−0.089 to −0.069) |
| + [`tail-overlap`](#tail-overlap): last 2 K tiles token half by token half | hand-written assembly | **6.347** | −0.073 (−0.080 to −0.065) |
| FlyDSL tuned = best `t128x64x128_w1x4_nb5_sk1_bd3` (same buffers) | AITER `78f41670` | 8.387 | final − this: −2.031 (−2.050 to −2.013) |

Leave-one-out at the final (same runs):

| Final without | µs | Δ vs final µs |
|---|---:|---:|
| [`weight-sharing-xcd-map`](#weight-sharing-xcd-map) (FlyDSL's 2-D grid order) | 12.776 | +6.429 (+6.400 to +6.490) |
| [`entry-fill`](#entry-fill) (5-stage ring) | 6.786 | +0.435 (+0.419 to +0.439) |
| [`output-store-hint`](#output-store-hint) (plain stores) | 6.707 | +0.345 (+0.333 to +0.492) |
| [`kernarg-preload-loads`](#kernarg-preload-loads) (weights after the kernel-argument wait) | 6.534 | +0.185 (+0.160 to +0.194) |
| [`prefetch-lookahead`](#prefetch-lookahead) (weights 2 ahead) | 6.472 | +0.126 (+0.092 to +0.132) |
| [`tail-overlap`](#tail-overlap) | 6.402 | +0.040 (+0.028 to +0.079) |

## Chain, M=4096 N=2048 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 21.536 | |
| coverage e8nt (reference row): big8k `emit8.py` persistent MT256x256, 128 tiles on 128 workgroups, `nt` weights | hand-written assembly | 19.684 | |
| Chain base: FlyDSL's decomposition `t128x256 w1x4 bd`: 256 workgroups of 256 rows × 128 tokens, 4 waves of 64 rows (`gen128 RW=64`), weights to registers 2 ahead (`nt`), 4-stage activation ring, [`lds-read-prefetch`](#lds-read-prefetch), [`scale-preload`](#scale-preload), [`kernarg-preload-loads`](#kernarg-preload-loads), LDS-staged [`whole-line-output-store`](#whole-line-output-store) (plain), FlyDSL's grid order | hand-written assembly | 20.932 | |
| + [`weight-sharing-xcd-map`](#weight-sharing-xcd-map): per XCD 4 weight blocks × 8 token tiles | hand-written assembly | 18.424 | −2.508 (−2.598 to −2.488) |
| + [`output-store-hint`](#output-store-hint): `nt` output stores | hand-written assembly | 16.981 | −1.450 (−1.450 to −1.402) |
| + [`prefetch-lookahead`](#prefetch-lookahead): weights 1 K tile ahead (was 2) | hand-written assembly | 16.554 | −0.431 (−0.432 to −0.426) |
| + [`nontemporal-weights`](#nontemporal-weights) removed: plain weight loads | hand-written assembly | 16.145 | −0.426 (−0.445 to −0.392) |
| + [`tail-overlap`](#tail-overlap): last 2 K tiles token half by token half | hand-written assembly | **15.530** | −0.621 (−0.683 to −0.575) |
| FlyDSL best `t128x256x128_w1x4_nb3_sk1_bd2` (same buffers) | AITER `78f41670` | 18.836 | final − this: −3.306 (−3.321 to −3.300) |
| FlyDSL tuned `t128x256x128_w1x4_nb3_sk1_bd2_sps` | AITER | 19.080 | final − this: −3.510 (−3.581 to −3.471) |

Leave-one-out at the final:

| Final without | µs | Δ vs final µs |
|---|---:|---:|
| [`output-store-hint`](#output-store-hint) (plain stores) | 17.318 | +1.764 (+1.756 to +1.788) |
| [`weight-sharing-xcd-map`](#weight-sharing-xcd-map) | 16.364 | +0.849 (+0.834 to +0.985) |
| [`tail-overlap`](#tail-overlap) | 16.141 | +0.626 (+0.570 to +0.691) |
| [`nontemporal-weights`](#nontemporal-weights) back (`nt` weights) | 15.848 | +0.391 (+0.296 to +0.403) |
| [`kernarg-preload-loads`](#kernarg-preload-loads) | 15.712 | +0.182 (+0.147 to +0.209) |
| [`prefetch-lookahead`](#prefetch-lookahead) (weights 2 ahead) | 15.645 | +0.178 (+0.115 to +0.184) |

Sustained power and clock (`ptime`: each variant's graph replayed for 3 s, forward and reverse; [p2-512](results/p2-512.json), [p2-2048](results/p2-2048.json)):

| M | N | K | Kernel | µs | W | GFX MHz | mJ per call |
|---:|---:|---:|---|---:|---:|---:|---:|
| 4096 | 512 | 1280 | final | 6.32–6.34 | 831–835 | 2117–2132 | 5.25–5.29 |
| 4096 | 512 | 1280 | coverage g128xb | 8.81–8.83 | 684–688 | 2145–2153 | 6.02–6.07 |
| 4096 | 512 | 1280 | FlyDSL tuned/best | 8.37–8.38 | 913–922 | 2195–2197 | 7.64–7.72 |
| 4096 | 2048 | 1280 | final | 15.38–15.57 | 998–999 | 1994–2006 | 15.34–15.55 |
| 4096 | 2048 | 1280 | coverage e8nt | 19.47–19.51 | 823–829 | 2051 | 16.03–16.17 |
| 4096 | 2048 | 1280 | FlyDSL best | 18.72–18.75 | 1000 | 1942–1952 | 18.72–18.75 |
| 4096 | 2048 | 1280 | FlyDSL tuned | 18.92–19.01 | 999 | 1980–1994 | 18.90–19.00 |

At N=2048 both our final and FlyDSL run at the cap; the final needs fewer cycles (15.5 µs at 2.0 GHz vs 18.8 µs at 1.95 GHz), not a higher clock. At N=512 nothing is capped.

## Steps

FlyDSL references: [bmm_a8w8_mxscale_gfx950.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) at AITER `78f41670`. Naming there: A = tokens (tile_m), B = weights (tile_n); `bd<n>` = `b_direct` with `b_ahead` n (weights straight to registers n K tiles ahead, L304, L803–L809, L931–L950), `nb` = LDS stages, `_nt` = non-temporal weight loads (L489–L491), `_sps` = per-stage scales instead of `scale_preload` (L308, L389–L390), `_xcd` = `xcd_order` (L424–L431); stores go through LDS `c_rows` rows at a time, whole 16-byte rows with the default cache policy (L970–L1009).

### `all-cu-tile`

At N=512 the coverage kernel (128×128 tiles) launches 128 workgroups: half of the 256 CUs are idle. FlyDSL's tuned config fills the GPU with 256 workgroups of 64 weight rows × 128 tokens (`t128x64 w1x4`: each wave 16 rows × 128 tokens). Ours fills it with the transposed tile, 128 weight rows × 64 tokens (each wave 32 rows × 64 tokens): new `gen128.py` option `TN=64` (token tile of 4 token blocks, LDS stage 8 KB, token-scale panel pairs spread over the 4 waves, 64-row LDS-staged output). Bytes per CU are the same for both orientations (192 rows × 1280 B = 246 KB, the minimum for any 256-tile decomposition without a K split), but each wave keeps its own weights in registers and only the 64-token tile is shared through LDS, so the LDS reads halve: 109.6k LDS instructions per call against FlyDSL's 292.9k (counters below), and 79 VALU instructions per wave against 372 (thread trace). −1.738 in the chain.

### `entry-fill`

With 64 tokens the whole K of the activation tile (10 × 8 KB) fits in LDS together with the scale panels (92 KB), so all 10 activation K tiles are issued at entry and never recycled (`S=10`; the read bases of stages 7–9 go to free VGPRs). FlyDSL's tuned config keeps 5 stages (`nb5`). −0.173 in the chain, +0.435 when removed from the final.

### `output-store-hint`

Output stores with `nt` (N=2048) or `nt sc1` (N=512) instead of the default policy. FlyDSL stores with the default policy (L1006–L1010). The effect grows with the output size: N=2048 writes 16.8 MB per call, −1.450 in the chain and +1.764 when removed from the final; N=512 writes 4.2 MB, −0.477 / +0.345. At N=2048, `nt sc1` (+0.27), `sc1` (+0.31) and `nt sc0` (+0.07) are worse than `nt`; at N=512 `nt` alone is +0.08 against `nt sc1`. round8/ntstores found the same direction at M=1152 N=2048 K=5120 (−1.14).

### `prefetch-lookahead`

Weight lookahead tuned separately from the activation ring. N=512: weights 4 K tiles ahead (FlyDSL tuned `bd3`); 2 ahead +0.126, 3 ahead +0.122. N=2048: weights 1 K tile ahead (FlyDSL best `bd2`; 64 rows per wave are 32 VGPRs per K tile, so 1 ahead means 2 register buffers); 2 ahead +0.178. Activation ring at N=2048: 4 stages (FlyDSL `nb3`); 3 stages +0.133, 5 stages +0.052.

### `nontemporal-weights`

The l128 generator loads weights `nt`. At N=2048, as in FlyDSL's best config (no `_nt`), plain weight loads are faster: −0.426 in the chain, +0.391 when `nt` is put back. At N=512 the opposite holds: plain weights +0.255, `sc1` +0.239, so the final keeps `nt`. In both kernels each weight block is read by the 8 workgroups of its XCD block; we have no counter measurement that explains why the hint helps at N=512 and hurts at N=2048, so it is kept as a per-shape choice.

### `weight-sharing-xcd-map`

Workgroup `w` runs on XCD `w % 8`. FlyDSL's grid (token tile fastest) puts the token tiles of one weight block on different XCDs, so every XCD reads every weight block from beyond L2. gen128's `TMAP=xb` gives each XCD a 2-D block of weight tiles × token tiles: N=512 4 weight blocks × all 8 token tiles (each weight byte from DRAM once), N=2048 4 weight blocks × 8 token tiles (the minimum of weight + token bytes per XCD; 2×16 is +0.635, 8×4 is −0.051 (−0.074 to −0.028), within run variance of the final). FlyDSL's `xcd_order` (L424–L431) gives each XCD a contiguous run of tiles with the weight tiles fastest; its tuned N=2048 config does not use it.

Counters (rocprofv3, rotating slots, per dispatch; [results/pmc](results/pmc)):

| M | N | K | Kernel | read beyond L2 (MB) | L2 hit rate | CU → L2 read latency (cycles) | L2 → memory read latency (cycles) | LDS instructions | VALU instructions |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 4096 | 512 | 1280 | final | 10.86 | 0.74 | 513 | 893 | 109.6k | 162.8k |
| 4096 | 512 | 1280 | final with FlyDSL's grid order | 43.97 | 0.30 | 1259 | 2484 | 109.6k | 162.8k |
| 4096 | 512 | 1280 | FlyDSL tuned (best) | 22.44 | 0.65 | 575 | 1059 | 292.9k | 462.8k |
| 4096 | 2048 | 1280 | final | 21.73 | 0.77 | 473 | 852 | 243.7k | 576.5k |
| 4096 | 2048 | 1280 | final with FlyDSL's grid order | 46.06 | 0.62 | 500 | 887 | 243.7k | 576.5k |
| 4096 | 2048 | 1280 | FlyDSL best | 44.80 | 0.63 | 537 | 956 | 417.8k | 1217.5k |

Every kernel sends the same number of CU → L2 read requests (507k at N=512, 994k–1014k at N=2048); the map changes where they are served. At N=512 the final reads 10.9 MB beyond L2 (5.2 MB of weights once plus the 0.66 MB activation once per XCD), FlyDSL twice that.

### `kernarg-preload-loads`

Already in the l128 generator (`PRO=WPB`): the weight tiles of the lookahead are issued from the preloaded kernel arguments before the kernel-argument wait; beyond FlyDSL, which waits for its kernel arguments first (start → first load 856–904 cycles in FlyDSL's trace vs 156–164 in ours). +0.185 (N=512) / +0.182 (N=2048) when removed.

### `tail-overlap`

big8k's step (beyond FlyDSL), generalized in `gen128.py` (`TAIL=T`, any `RW`): the last T K tiles are computed for token half 0 in the K loop; then the half-1 MFMAs of those tiles run with half 0's conversion, LDS staging (in a region after the scale panels, so no barrier against the activation stages) and stores spread over them; half 1 is converted, staged and stored at the end. The weights of the T tiles stay in registers (`NWB` buffers); half-1 activation operands of tiles before the last two are re-read from their intact LDS stages into the freed half-0 operand registers. T=2: N=512 −0.073, N=2048 −0.621 in the chain; T=3, 4, 5 are not better (N=2048 T=4 −0.021 (−0.056 to +0.014); N=512 T=3 +0.061, T=5 +0.118).

## What is left

Diagnostics at the finals (wrong output by construction, paired in runs 1–2; Δ vs final):

| Diagnostic | M=4096 N=512 K=1280 | M=4096 N=2048 K=1280 |
|---|---:|---:|
| final | 6.347 | 15.530 |
| no weight loads | 4.839 (−1.505) | 12.954 (−2.533) |
| no activation loads | 5.927 (−0.416) | 14.242 (−1.245) |
| no loads | 3.660 (−2.683) | 12.029 (−3.459) |
| no MFMAs | 6.364 (+0.021) | 13.308 (−2.179) |
| no global stores (LDS staging kept) | 5.712 (−0.631) | 13.861 (−1.627) |
| empty kernel (same launch) | 1.824 | 1.853 |
| half-0 stores at K tile 5 instead of the tail ([d1-2048](results/d1-2048.json)) | | 16.025 (+0.631) |
| every workgroup of an XCD block reads the same weight block (same bytes per CU, a quarter of the distinct weight lines; [ws-512](results/ws-512.json), [ws-2048](results/ws-2048.json)) | 6.521 (+0.203) | 13.490 (−1.830) |

In-kernel timestamps under graph replay (`gen128 TS=1`, 8 graphs × 12 launches, median over waves, ns from the first wave start; [ts3-512](results/ts3-512.json), [ts3-2048](results/ts3-2048.json); the record stores add ~0.3 µs to the period):

| | N=512 final | no stores | no weights | no loads | N=2048 final | no stores | no weights | no loads |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| first MFMA | 2165 | 2180 | 1325 | 410 | 1780 | 1750 | 1290 | 520 |
| last MFMA | 4565 | 4465 | 3070 | 2070 | 10640 | 10110 | 8485 | 7240 |
| wave end (stores acknowledged) | 5325 | 4675 | 3885 | 2920 | 12120 | 10710 | 10080 | 8760 |
| last wave end → next kernel start | 1120 | 1100 | 1120 | 1110 | 2140 | 1120 | 2580 | 2500 |
| period | 6680 | 6040 | 5210 | 4230 | 15240 | 12070 | 13480 | 11920 |

Thread trace per wave (rocprofv3 ATT, one eager dispatch, ~2.17 GHz, median cycles; ATT staggers wave starts over ~15 µs, so it under-states contention; [results/att](results/att)):

| Segment | N=512 final | N=512 FlyDSL tuned | N=2048 final | N=2048 FlyDSL best |
|---|---:|---:|---:|---:|
| wave start → first load | 156 | 856 | 164 | 904 |
| first load → first MFMA | 5454 | 3850 | 5604 | 6680 |
| first → last MFMA | 4194 | 6784 | 16454 | 18934 |
| last MFMA → wave end | 1572 | 992 | 2614 | 1678 |
| wave lifetime | 11496 | 12454 | 24718 | 28336 |
| VMEM issue stall cycles (LDS-DMA + register loads) | 4301 | 2036 | 6617 | 4042 |

**N=512.** The final equals its no-MFMA diagnostic (+0.02): the kernel is bound by data delivery to the CUs. Of its 6.35 µs, 1.82 µs is the launch period of an empty kernel, ~1.8 µs is the no-load body (kernel arguments, MFMAs, staging, stores), and 2.7 µs is the load stream, which the MFMAs fully hide. 246 KB per CU (164 KB weights + 82 KB activations) arrive at ~50 KB/µs per CU: the wave spends 4.3k of 11.5k cycles stalled issuing loads (the CU's outstanding-request limit; same symptom as round8/m4096n128). The weight stream costs 1.5 µs and the activations 0.4 µs although the activations are a third of the bytes: weight lines come from DRAM (first touch per XCD), activation lines from L2. 246 KB per CU is the minimum for any 256-workgroup tiling without a K split; the lead over FlyDSL is the DRAM traffic (10.9 vs 22.4 MB, map), the halved LDS and VALU work (orientation), the entry (first load at 156 vs 856 cycles) and the store hint.

**N=2048.** 1.85 µs launch, ~10.2 µs no-load body (320 MFMAs per wave, 5.1 µs of MFMA at 2.0 GHz, plus 64 KB of LDS reads per K tile per CU, staging and stores), loads +3.5 µs and stores +1.6 µs on top (timer diagnostics). The output stores cost ~3 µs of the timestamp period (later last MFMA, store tail, and a 1.0 µs longer gap before the next kernel while 16.8 MB drain). Overlapping the stores with the loop does not help: storing half the tile at K tile 5 is +0.63 µs, because the stores compete with the load stream for the same memory path, so a restructure that finishes half the outputs early (register-resident weights, token halves in sequence) was not built. The lead over FlyDSL is the K loop (MFMA span 16.5k vs 18.9k cycles: 238 vs 408 LDS and 243 vs 869 VALU instructions per wave), the DRAM traffic (21.7 vs 44.8 MB), the store hint and the entry.

Remaining candidates and why they are low value:

- Fewer bytes per CU: only a K split (N=512: 128×128 tiles split 2 ways: 164 KB of loads + a 64 KB FP32 partial exchange per CU, saving at most ~18 KB on the reading side; round8/m128c and s5120 measured 0.5–1.4 µs for the exchange).
- Store overlap at N=2048: measured counter-productive (+0.63, above); more tail tiles are flat.
- Ring/lookahead/policy/interleave knobs: all measured within ±0.05 or worse (tried table).
- Weight locality at N=2048: with a quarter of the distinct weight lines per XCD (diagnostic above) the kernel is 1.83 µs faster, but the 4 × 8 XCD block already reads each weight block on only 2 XCDs and each token tile on 4 (2 × 5.2 + 4 × 2.6 = 20.8 MB, measured 21.7 MB beyond L2 with the scales); a smaller per-XCD footprint needs fewer workgroups per XCD block, which the 256-tile grid does not allow. Staggering the first touch instead (K-order rotation per workgroup, `ROT=1`, so the workgroups sharing a weight block or token tile start at different K tiles) is slower: +0.549 at N=2048, +0.120 at N=512 (one gated paired run, [rot1-2048](results/rot1-2048.json), [rot1-512](results/rot1-512.json); strict probe passes, not bitwise equal to production because the K order changes).

## Tried, not kept (paired, µs)

Δ vs the final in the final runs (median and range over runs 1–2) unless marked "screening" (one gated paired run, Δ vs the kernel named).

| M | N | K | Idea | Δ |
|---:|---:|---:|---|---:|
| 4096 | 512 | 1280 | per-XCD block 8 weight blocks × 4 token tiles | +0.320 (+0.316 to +0.324) |
| 4096 | 512 | 1280 | `nt` output stores instead of `nt sc1` | +0.080 (+0.072 to +0.088) |
| 4096 | 512 | 1280 | tail-overlap with 3 / 5 tail tiles | +0.061 (+0.002 to +0.120) / +0.118 |
| 4096 | 512 | 1280 | weights 3 ahead | +0.122 (+0.096 to +0.147) |
| 4096 | 512 | 1280 | weight loads `sc1` / plain | +0.239 / +0.255 |
| 4096 | 512 | 1280 | activation loads `sc1` | +0.006 (−0.008 to +0.020) |
| 4096 | 512 | 1280 | prologue order weights, activations, then scale panels | +0.368 (+0.336 to +0.399) |
| 4096 | 512 | 1280 | 4 LDS reads per MFMA in the read interleave (was 2) | +0.052 (+0.046 to +0.057) |
| 4096 | 512 | 1280 | screening: activation loads `nt` | +1.88 vs `a1` |
| 4096 | 512 | 1280 | screening: no `lds-read-prefetch` (`LRP=0`) / 1 read per MFMA | +0.17 / +0.12 vs `a0` |
| 4096 | 512 | 1280 | screening: 7-stage ring instead of whole K | +0.18 vs `d0` |
| 4096 | 2048 | 1280 | per-XCD block 8 × 4 / 2 × 16 | −0.051 (−0.074 to −0.028) / +0.635 (+0.614 to +0.656) |
| 4096 | 2048 | 1280 | 3 / 5 LDS stages | +0.133 (+0.117 to +0.149) / +0.052 (+0.034 to +0.071) |
| 4096 | 2048 | 1280 | tail-overlap with 4 tail tiles (re-reads) | −0.021 (−0.056 to +0.014) |
| 4096 | 2048 | 1280 | output stores `nt sc0` / `nt sc1` / `sc1` | +0.071 / +0.272 / +0.314 |
| 4096 | 2048 | 1280 | prologue order weights, activations, then scale panels | +0.483 (+0.449 to +0.516) |
| 4096 | 2048 | 1280 | 4 LDS reads per MFMA | +0.225 (+0.201 to +0.250) |
| 4096 | 2048 | 1280 | half-0 stores at K tile 5 (diagnostic, above) | +0.631 |
| 4096 | 2048 | 1280 | screening: activation loads `nt` / 6 stages | +0.81 / +0.26 vs `b1` |
| 4096 | 2048 | 1280 | weights 3 ahead | does not fit the registers with 64 rows per wave |
| 4096 | 512 / 2048 | 1280 | per-workgroup K-order rotation (`ROT=1`, beyond FlyDSL; not bitwise equal to production) | +0.120 / +0.549 (one run) |

## Files

- Generator: [patches/gen128.py](patches/gen128.py) (coverage's copy plus: `RW=64` scale-panel fix, `TN=64`, `S > 7` read bases, `STP=` store policy, `NWB=` extra weight buffers, generalized `TAIL=`, `ROT=1` K-order rotation, diagnostics `DBG=empty|noST|midst|wsame`); every other option reproduces coverage's kernels byte for byte (checked: g128xb N=512 and N=2048, apart from the option comment).
- Build lists ([lists/](lists)), built with [patches/bld.sh](patches/bld.sh) (gen128 → hazfix → hazscan) into `kernels/c512`, `kernels/c2048` (not committed); rt.py variant specs in [specs/](specs).
- Harness (coverage's, GPU 6): [rt.py](patches/rt.py) (plus `RT_TS` record geometry for `tstamp`), [timed.sh](patches/timed.sh) (`TMODE=time|ptime|tstamp`), [scr.sh](patches/scr.sh), [shape.sh](patches/shape.sh), [final2.sh](patches/final2.sh), [val.sh](patches/val.sh), [qchk.sh](patches/qchk.sh), [gate.py](patches/gate.py), [idle.sh](patches/idle.sh); diagnostics [att.sh](patches/att.sh), [pmc.sh](patches/pmc.sh), [errmap.py](patches/errmap.py); FlyDSL sweeps [flysweep.py](patches/flysweep.py), [flywide.py](patches/flywide.py).
- Results: final runs `g1-3` (and the earlier `f1-3` before the timer-order fix: same finals within 0.02 µs), screening `s1-s5`, power `p1`, `p2`, timestamps `ts1-3`, validation `val-*`, `neg-*`, `negb-*`, counters `pmc/`, traces `att/` (summaries).
