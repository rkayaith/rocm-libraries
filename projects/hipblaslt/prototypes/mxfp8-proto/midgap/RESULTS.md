# midgap: M=1792 N=2048 K=5120 and M=5120 N=128 K=2048 — hand-written kernels 6.00 µs and 1.19 µs faster than FlyDSL's best MI350X configs

hipBLASLt problem dimensions throughout: M = H2 (weight rows, A), N = T (tokens, B), K = H1. PyTorch `Y[2048,1792] = X[2048,5120] @ W[1792,5120].T` and `Y[128,5120] = X[128,2048] @ W[5120,2048].T`; MXFP8 E4M3 with UE8M0 scales (1×32 activation, 32×32 weight blocks), BF16 output. Tile names: ours give weight rows × tokens; FlyDSL `t<tokens>x<weight rows>x<K>`.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing, power, timestamps, counters and thread traces on physical GPU 5 (PCI `0000:98:00.0`); validation of validated kernels on shared dev GPU 7 (`0000:f9:00.0`); every unvalidated or diagnostic kernel ran on GPU 5 only (after one fault on GPU 7 at ~17:19Z, reported). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-midgap` (round7 env image `df83b293…`): hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`, asmlab `62827327` with the round-7 shape fixture.

Prototype commit: [`5d1363b848e`](https://github.com/rkayaith/rocm-libraries/commit/5d1363b848e9fb8a4336e8cdb389c57f170d5364) ("mxfp8-proto: midgap" on `rkayaith/mxfp8-proto`, `projects/hipblaslt/prototypes/mxfp8-proto/midgap/`: generators, harness, build lists, specs, results; no `.s`).

## Answer

| M | N | K | hipbmm default | FlyDSL tuned | FlyDSL best (config) | coverage kernel (start) | **Final** | Final − FlyDSL best (range) | Final − hipbmm |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 1792 | 2048 | 5120 | 37.752 | 32.552 | 32.552 (tuned `t128x128x128_w4x2_nb3_sk1`) | 31.787 (g128xb) | **26.582** | −5.999 (−6.082 to −5.905) | −11.17 |
| 5120 | 128 | 2048 | 12.929 | 7.339 | 7.241 (`t64x64x256_w1x4_nb4_sk1_bd2`) | 6.865 (g64xb) | **6.054** | −1.192 (−1.200 to −1.178) | −6.88 |

- Both finals are hand-written assembly: M=1792 N=2048 K=5120 from [gen128.py](patches/gen128.py) (round8/l128's generator as generalized by coverage and m4096mid, extended here), M=5120 N=128 K=2048 from [gen64.py](patches/gen64.py) (round8/m1792n512's generator as generalized by coverage). Both are bitwise equal to the production `hipb_mm` output, pass the strict probe on every rotating slot, are deterministic over 20 launches, have 0 mismatches in 300 bitwise stress launches, are hazard-clean (`hazfix.py` + `hazscan.py`, 0 sites), and fail the rolled-weight-scale and `NEG=1` (wrong K half of the weight scales) controls.
- M=1792 N=2048 K=5120 (coverage −0.62 → −6.00): plain weight loads (FlyDSL's default policy) −1.73, `nt` output stores −1.43, `grouped-activation-prefetch` −1.05, `load-spread` −0.07, `tail-overlap` −0.16, compact weight scales (`AIHPBLAS-5999-compact-scales`) −0.34, new `wide-row-activation-copies` −0.36 (each LDS-DMA copy covers 4 token rows × 256 B of two K tiles instead of 8 rows × 128 B), weight refill also spread over the MFMAs −0.13. Both kernels run at the 1000 W cap (~1.74 GHz); the final uses 26.5 mJ per call against FlyDSL's 32.6.
- M=5120 N=128 K=2048 (coverage −0.43 → −1.19): `nt` weight loads −0.41, weights 3 K tiles ahead −0.21, 7 activation stages −0.08, `copy-issue-order` (activation copies, then weight refill, then LDS reads between the MFMAs) −0.11. The final is bound by data delivery to its 160 CUs (removing all MFMAs changes nothing); the two decompositions that use all 256 CUs pay more for the split-K exchange than they save in the loop (below).

## Method

- **Binding.** asmlab graph replay through [rt.py](patches/rt.py) (retime48 runner) with `RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales; 21 slots (M=1792 N=2048, 400–406 MiB) and 38 slots (M=5120 N=128, ~403 MiB), more than the 256 MB MALL (`slot_check` in every JSON). Our kernels and FlyDSL read the same activation bytes and the same preshuffled weight slots (byte equality asserted); `pc` rows and FlyDSL read the compact 32×32 weight-scale tensors, `p` rows hipBLASLt's expanded weight scales. hipbmm default replays a fresh production `hipb_mm` capture with row-major weights.
- **Timer and order rule.** 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Production is flanked by sacrificial copies of the validated coverage kernel (`sac0` before, `sac1` after, never reported), so the variant after production is a sacrificial copy in forward and reverse passes ([pr.sh](patches/pr.sh), `RT_ORDER`). Three repeated paired runs per shape in different orders (forward, reversed, shuffled: [G2048-fwd](results/G2048-fwd.json), [G2048-rev](results/G2048-rev.json), [G2048-shuf](results/G2048-shuf.json), [F128-fwd](results/F128-fwd.json), [F128-rev](results/F128-rev.json), [F128-shuf](results/F128-shuf.json)). µs = median over the three runs; Δ = median (min to max) of the per-run paired differences ([csum.py](patches/csum.py)).
- **Gate.** Coordinator's relaxed gate in every timed run ([timed.sh](patches/timed.sh), [gate.py](patches/gate.py), [results/idle](results/idle)): GPU 5 at 0 % and baseline VRAM (297,766,912 B) before and after, `amd-smi process` sampled every 2 s: foreign VRAM 0 and foreign GFX-time growth 0 (idle foreign KFD contexts allowed). All final, chain, diagnostic and power runs PASS; FlyDSL tuned varies by ≤ 0.2 % (M=1792 N=2048) and ≤ 0.5 % (M=5120 N=128) between the final runs. Power median 999–1000 W at 1.82–1.83 GHz (M=1792 N=2048) and 712–735 W at 2.19 GHz (M=5120 N=128).
- **FlyDSL best.** [flymid.py](patches/flymid.py) sweeps 84 configs at M=1792 N=2048 (tiles 128×128, 128×256, 256×128, 96×128, 64×128, 128×64; wave splits, `nb` 2–4, `bd` none/2) and 132 at M=5120 N=128 (64×64, 64×128, 128×64, 64×32, 32×64, 128×32 tiles, `nb` 4–6, `sk` 1–2, `bd` none/2), plus coverage's 6-config neighbourhood of the tuned config ([flysweep.py](patches/flysweep.py); rejected configs, e.g. LDS overflow, are dropped), same buffers ([fw2048-*](results/fw2048-0.json), [fw128-*](results/fw128-0.json), [a0/a1](results/a1-2048.json)). The best configs ([specs/2048_5120_1792.fly](specs/2048_5120_1792.fly), [specs/128_2048_5120.fly](specs/128_2048_5120.fly)) are in every later run. M=1792 N=2048: the tuned call is the fastest in every run (next: `_xcd` +0.28, `t128x128x128_w1x4_nb4_sk1_bd2` +0.41). M=5120 N=128: `t64x64x256_w1x4_nb4_sk1_bd2` is the fastest in every final run, 0.10 faster than the tuned `t64x64x128_w2x2_nb5_sk1_xcd`.
- **Validation** ([val.sh](patches/val.sh), [val2.sh](patches/val2.sh), [val-2048.json](results/val-2048.json), [val2-2048.json](results/val2-2048.json), [val-128.json](results/val-128.json), negatives [neg-2048.json](results/neg-2048.json), [neg2-2048.json](results/neg2-2048.json), [neg-128.json](results/neg-128.json)): every chain, leave-one-out and tried row passes the strict probe on every slot (relative L2 1.66e-3 / 1.65e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), is bitwise deterministic over 20 launches, has 0 mismatches in 300 launches cycling over the slots, and fails with rolled weight scales (relative L2 0.83–1.17). Every row except the split-K designs is bitwise equal to the production output (`1b0401099e76e711`, `308936ac312036d4`); the split-K rows use a different summation (own + peer partial), pass strict and leave their workspace at its zero invariant. `NEG=1` builds of both finals fail (relative L2 1.17). Every timed run repeats the strict and determinism checks. Quick checks of every new kernel ([qchk.sh](patches/qchk.sh)) ran on GPU 5 after 17:19Z (the first split-exchange checks before that ran on GPU 7, the last of them faulted there).

## Chain, M=1792 N=2048 K=5120

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (TensileLite StreamK kernel, DTL A/B) | shipped library | 37.752 | |
| coverage g128xb (`b0`): l128 generator, 224 workgroups of 128 rows × 128 tokens (4 waves of 32 rows, weights to registers 2 ahead, `nt`), 5-stage activation ring, [`lds-read-prefetch`](#steps), [`scale-preload`](#steps), [`kernarg-preload-loads`](#steps), LDS-staged whole-line stores (plain), per-XCD block 7 weight tiles × 4 token tiles | hand-written assembly (`gen128.py`) | 31.787 | |
| − [`nontemporal-weights`](#nontemporal-weights): plain weight loads (`b0pw`) | hand-written assembly | 30.063 | −1.725 (−1.784 to −1.648) |
| + [`output-store-hint`](#output-store-hint): `nt` output stores (`c1`) | hand-written assembly | 28.629 | −1.434 (−1.840 to −1.312) |
| + [`grouped-activation-prefetch`](#grouped-activation-prefetch): activation copies issued 2 K tiles at a time every other tile (`c2`) | hand-written assembly | 27.606 | −1.045 (−1.073 to −0.792) |
| + [`load-spread`](#load-spread): activation copies spread between the MFMAs (`e7`) | hand-written assembly | 27.528 | −0.070 (−0.322 to +0.291) |
| + [`tail-overlap`](#tail-overlap): last 2 K tiles token half by token half (`f1`) | hand-written assembly | 27.364 | −0.164 (−0.218 to −0.127) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor (`k3`) | hand-written assembly | 26.989 | −0.344 (−0.410 to −0.329) |
| + [`wide-row-activation-copies`](#wide-row-activation-copies) (new): copies of 4 token rows × 256 B (2 K tiles), 6 stages (`r2a`) | hand-written assembly | 26.624 | −0.355 (−0.365 to −0.287) |
| + [`weight-refill-spread`](#weight-refill-spread): weight refill also spread between the MFMAs (`r2g`, **final**) | hand-written assembly | **26.582** | −0.125 (−0.154 to −0.017) |
| FlyDSL best = tuned `t128x128x128_w4x2_nb3_sk1` (same buffers) | AITER `78f41670` | 32.552 | final − this: −5.999 (−6.082 to −5.905) |

The `load-spread` row is within run variation on its own (one of three runs +0.29); removing every spread from the final costs +0.58 (below).

Leave-one-out at the final (same runs):

| Final without | µs | Δ vs final µs |
|---|---:|---:|
| plain weight loads (`nt` weights back) | 28.115 | +1.547 (+1.449 to +1.645) |
| `output-store-hint` (plain stores) | 27.352 | +0.810 (+0.769 to +0.860) |
| `load-spread` and `weight-refill-spread` (copies and weights issued after the barrier) | 27.144 | +0.582 (+0.512 to +0.584) |
| `wide-row-activation-copies` (8 rows × 128 B copies, 5 stages, 2-tile grouped issue; = `k3` + weight spread) | 26.858 | +0.301 (+0.276 to +0.391) |
| `AIHPBLAS-5999-compact-scales` (expanded weight-scale panels) | 26.741 | +0.159 (+0.120 to +0.263) |
| `tail-overlap` | 26.655 | +0.073 (+0.027 to +0.103) |

`grouped-activation-prefetch` has no separate leave-one-out at the final: with `wide-row-activation-copies` every copy instruction carries two K tiles, so the 2-tile grouping is part of the copy shape. On `k3` (before the wide rows) removing the grouping cost +1.15 (+0.89 to +1.30) ([F2048-*](results/F2048-fwd.json)).

## Chain, M=5120 N=128 K=2048

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (TensileLite StreamK kernel, DTL A/B) | shipped library | 12.929 | |
| coverage g64xb (`c0`): m1792n512 generator, 160 workgroups of 64 rows × 64 tokens (FlyDSL's `t64x64` tile, 4 waves of 16 rows), weights to registers 2 ahead (plain), 6-stage activation ring (64 rows × 256 B), whole-K scale panels, `lds-read-prefetch`, loads spread between MFMAs (reads, copies, weights), `nt` LDS-staged stores, per-XCD block 10 weight tiles × 2 token tiles | hand-written assembly (`gen64.py`) | 6.865 | |
| + [`nontemporal-weights`](#nontemporal-weights): `nt` weight loads (`g7`) | hand-written assembly | 6.457 | −0.408 (−0.437 to −0.287) |
| + [`prefetch-lookahead`](#prefetch-lookahead): weights 3 K tiles ahead (`h1`) | hand-written assembly | 6.245 | −0.211 (−0.224 to −0.206) |
| + [`lds-ring`](#lds-ring): 7 activation stages (`h4`) | hand-written assembly | 6.163 | −0.084 (−0.084 to −0.080) |
| + [`copy-issue-order`](#copy-issue-order): copies, then weight refill, then next-tile LDS reads between the MFMAs (`i1`, **final**) | hand-written assembly | **6.054** | −0.108 (−0.111 to −0.100) |
| FlyDSL best `t64x64x256_w1x4_nb4_sk1_bd2` (same buffers) | AITER `78f41670` | 7.241 | final − this: −1.192 (−1.200 to −1.178) |
| FlyDSL tuned `t64x64x128_w2x2_nb5_sk1_xcd` | AITER | 7.339 | final − this: −1.285 (−1.290 to −1.252) |

Leave-one-out at the final:

| Final without | µs | Δ vs final µs |
|---|---:|---:|
| `nontemporal-weights` (plain weight loads) | 6.536 | +0.488 (+0.321 to +0.517) |
| `prefetch-lookahead` (weights 2 ahead) | 6.226 | +0.170 (+0.158 to +0.173) |
| `copy-issue-order` (coverage order: reads, copies, weights) | 6.163 | +0.108 (+0.100 to +0.111) |
| `lds-ring` (6 stages) | 6.130 | +0.075 (+0.072 to +0.079) |

## Steps

FlyDSL references: [bmm_a8w8_mxscale_gfx950.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) at AITER `78f41670`. Naming there: A = tokens (`tile_m`), B = weights (`tile_n`); `bd<n>` = weights straight to registers n K tiles ahead (L304, L803–L809, L931–L950), `nb` = LDS stages, `_nt` = non-temporal weight loads (L489–L491), `_sps` = per-stage scales instead of `scale_preload` (L308, L389–L390), `_xcd` = `xcd_order` (L424–L431), per-tile issue order in `step` (L928–L948), stores through LDS `c_rows` rows at a time with the default cache policy (L970–L1010).

Review of the starting kernels (as the brief asks): both coverage kernels already had FlyDSL's structural steps (preshuffled weights straight to registers as FlyDSL `bd`, an LDS ring, `scale_preload`, LDS-read prefetch, LDS-staged whole-line stores) plus steps beyond FlyDSL (`kernarg-preload-loads`, weight-sharing XCD blocks, `nt` stores at N=128). Nothing FlyDSL's best configs do was missing, but two choices were the opposite of FlyDSL's: the M=1792 N=2048 kernel loaded weights `nt` (FlyDSL's tuned config uses the default policy) and stored plain; the M=5120 N=128 kernel kept 2 weight tiles ahead. Both were fixed first.

### `nontemporal-weights`

Per shape, as m4096mid found: at M=1792 N=2048 K=5120 the plain policy (FlyDSL's tuned config, no `_nt`) is −1.73 in the chain and +1.55 when `nt` is put back; at M=5120 N=128 K=2048 `nt` is −0.41 in the chain and +0.49 when removed (FlyDSL's best config there loads plain; its `_nt_xcd` neighbour is +0.5 slower than its tuned call). At N=2048 every weight tile is read by the 4 token tiles of its XCD block, at N=128 by the 2 token tiles of one XCD.

### `output-store-hint`

`nt` output stores (beyond FlyDSL, which stores with the default policy, L1006–L1010): −1.43 in the chain, +0.81 at the final. The output is 7.3 MB per call. `nt sc0` is ±0.05 (`f6`, screening). At N=128 the coverage kernel already stored `nt`; plain stores there are +0.07 (screening `g1`, `h6`).

### `grouped-activation-prefetch`

round8/rotgap's step (beyond FlyDSL; FlyDSL issues one K tile of copies per `step`, L928–L948): the activation copies of two K tiles are issued together every other K tile, as late as the ring allows (`BPAIR=2` in `gen128.py`, `nextb` scheduling as rotgap's `gen64.py`). −1.05 in the chain; groups of 3 (+0.26) and 4 (+0.19) are worse (screening, [se1](results/se1.json), [sc1](results/sc1.json)). The copies read fresh activation rows from HBM under full rotation; grouping halves the number of copy bursts per tile and their issue-stall episodes. At N=128 it is ±0.03 (`g2`, `h5`, `i7`: +0.10 at the final).

### `load-spread`

The activation copies placed one by one between the tile's MFMAs (after the LDS reads) instead of right after the barrier (FlyDSL's compiled loop spreads its loads between MFMAs, L928–L948). −0.07 in the chain (within run variation), but removing all spreading from the final costs +0.58. At N=128 the coverage kernel already spread reads, copies and weights.

### `tail-overlap`

big8k's step (beyond FlyDSL), as generalized by m4096mid: the last 2 K tiles are computed for token half 0 in the K loop, then the half-1 MFMAs run with half 0's conversion, LDS staging and stores spread over them. −0.16 in the chain, +0.07 at the final; 3 tail tiles are +0.13 (screening `m5`).

### `AIHPBLAS-5999-compact-scales`

Weight scales read from FlyDSL's compact 32×32 tensor (`CS=1` in `gen128.py`, new here for this generator): each wave's 32-row group is one compact row of K/32 = 160 bytes, loaded with one dword LDS-DMA (256 B) instead of five 1 KB chunks of the expanded panel, and each K tile reads its scale with one `ds_read_u8` at byte 8·(t/2) + 4·(t%2) + lane/16 (op_sel byte 0 for A). Per workgroup the prologue loads 0.6 KB instead of 20 KB of weight scales. −0.34 in the chain, +0.16 at the final. FlyDSL reads exactly this tensor. Streaming the remaining token-scale panel chunks into the loop instead of the prologue (`PSTR=6/12`) is ±0.03.

### `wide-row-activation-copies`

New. The l128 generator copies an activation K tile (128 tokens × 128 B) with 4 LDS-DMA instructions per wave, each covering 8 token rows × 128 B. Token rows are 5 KB apart, so each 1 KB instruction touches 8 rows and up to 8 pages. Our kernels stall on `TCP_UTCL1_STALL_INFLIGHT_MAX` 6–8 times as often as FlyDSL (b0 3.06 M, k3 2.62 M, FlyDSL 0.40 M per call; [pmc](results/pmc)), and a diagnostic that reads the same bytes per tile but 1 KB contiguous of one row per instruction (`DBG=aseq`, wrong output) is 0.61 µs faster than `k3` ([DA](results/DA.json)). `BL=row2` copies two K tiles at once: each instruction covers 4 token rows × 256 B (2 K tiles), the ring holds pairs of K tiles as 128 token rows of 256 B, 16-byte chunk c of row r stored at slot c ⊕ (r mod 16) (so the 16 rows read by one `ds_read_b128` hit 16 different bank groups), 8 copy instructions per wave per pair (as before, 4 per K tile), a pair issued when its pair stage is free (S − 2 tiles of lead). 6 stages (3 pair stages, 96 KB); 4 stages are +0.81 (lead too short). −0.36 in the chain, +0.30 when removed from the final. UTCL1 inflight stalls 2.62 M → 2.42 M. FlyDSL issues its activation copies with different instruction widths (dword and dwordx4 LDS-DMA in its loop); its tuned config shows 0.40 M such stalls. The same 1-KB-contiguous diagnostic at M=5120 N=128 K=2048 (copies already 4 rows × 256 B there) is +0.03, so the step is not applied there ([DIA](results/DIA.json)).

### `weight-refill-spread`

The weight refill (4 dwordx4 per wave per K tile) also placed between the MFMAs, after the copies (`PRE= INTER=RWB`), instead of before the first MFMA. −0.13 in the chain (−0.12 when applied to `k3`: `m1`). Same placement principle as `load-spread`, applied to the second load stream.

### `prefetch-lookahead`

M=5120 N=128 K=2048: weights 3 K tiles ahead (4 register buffers; FlyDSL `bd3` exists, its best config uses `bd2`). 4 ahead +0.04, 5 ahead +0.13 (screening `h2`, `h8`). At M=1792 N=2048 2 ahead stays best (3 ahead +0.19, 1 ahead +0.11).

### `lds-ring`

M=5120 N=128 K=2048: 7 activation stages of 16 KB (of 8 K tiles), FlyDSL `nb4`–`nb6`. 6 stages +0.075 at the final; 5 stages +0.14 against 7 (screening `h3` vs `h4`).

### `copy-issue-order`

M=5120 N=128 K=2048: between the MFMAs of tile t the activation copies come first, then the weight refill, then the LDS reads of tile t+1 (`INTER=BWL`), against coverage's reads → copies → weights. Other orders: weights → copies → reads +0.12, reads → weights → copies +0.25, scale panels after the activation fill (`PRO=WBP`) +0.54 (screening, [si1](results/si1.json)). FlyDSL's order (L928–L948) is weights → reads → copies.

## What is left

Diagnostics at the finals (wrong output by construction, one gated paired run each: [D2048g](results/D2048g.json), [D128](results/D128.json); Δ vs the final in the same run):

| Diagnostic | M=1792 N=2048 K=5120 | M=5120 N=128 K=2048 |
|---|---:|---:|
| final | 26.229 | 6.024 |
| no weight loads | 19.343 (−6.886) | 4.872 (−1.152) |
| no activation copies | 19.163 (−7.066) | 5.391 (−0.633) |
| no loads | 15.876 (−10.353) | 3.886 (−2.138) |
| no MFMAs (tiles 1 … NT−2) | 23.362 (−2.867) | 6.021 (−0.003) |
| no global stores (LDS staging kept) | 25.403 (−0.826) | 5.551 (−0.473) |
| empty kernel (same launch) | 2.030 | 1.881 |

In-kernel timestamps (`TS=1`, 8 graphs × 12 launches, ns from the first wave start, median over waves; these short bursts do not reach the power cap, so the period is shorter than the sustained timing; [T2048g](results/T2048g.json), [T2048](results/T2048.json), [T128](results/T128.json)):

| | M=1792 N=2048 b0pw | M=1792 N=2048 k3 | M=1792 N=2048 final | M=5120 N=128 final |
|---|---:|---:|---:|---:|
| first MFMA | 2785 | 1730 | 1970 | 2190 |
| last MFMA | 23665 | 20620 | 19665 | 4165 |
| wave end (stores acknowledged) | 24875 | 21160 | 20240 | 4625 |
| last wave end → next kernel start | 1880 | 1400 | 1400 | 1230 |
| period | 27680 | 24110 | 23380 | 6220 |

Sustained power and clock (`ptime`: each variant's graph replayed for 3 s, forward and reverse; [P2048](results/P2048.json), [P128](results/P128.json)):

| M | N | K | Kernel | µs | W | GFX MHz | mJ per call |
|---:|---:|---:|---|---:|---:|---:|---:|
| 1792 | 2048 | 5120 | final | 26.45–26.60 | 1000 | 1720–1746 | 26.5–26.6 |
| 1792 | 2048 | 5120 | coverage g128xb | 31.61–31.67 | 1000 | 1792–1802 | 31.6–31.7 |
| 1792 | 2048 | 5120 | FlyDSL tuned (best) | 32.60 | 1000 | 1740–1742 | 32.6 |
| 1792 | 2048 | 5120 | hipbmm default | 37.79–37.89 | 933–943 | 2084–2101 | 35.2–35.7 |
| 5120 | 128 | 2048 | final | 6.05–6.06 | 706–715 | 2155–2157 | 4.27–4.33 |
| 5120 | 128 | 2048 | coverage g64xb | 6.89 | 764–767 | 2193–2199 | 5.27–5.28 |
| 5120 | 128 | 2048 | FlyDSL best | 7.24 | 798–802 | 2196–2197 | 5.78–5.80 |
| 5120 | 128 | 2048 | hipbmm default | 12.89–12.90 | 696–703 | 2194–2196 | 8.97–9.07 |

Thread trace per wave (rocprofv3 ATT, one eager dispatch, ~2.1 GHz, median cycles; ATT staggers wave starts by ~15 µs, so it under-states contention; [att](results/att)):

| Segment | N=2048 coverage b0 | N=2048 final | N=2048 FlyDSL tuned | N=128 coverage c0 | N=128 final | N=128 FlyDSL best |
|---|---:|---:|---:|---:|---:|---:|
| wave start → first load | 156 | 156 | 988 | 152 | 152 | 762 |
| first load → first MFMA | 7512 | 7058 | 4474 | 4432 | 5570 | 4720 |
| first → last MFMA | 42128 | 36696 | 41936 | 5496 | 3950 | 6806 |
| last MFMA → wave end | 2384 | 1292 | 1746 | 926 | 988 | 770 |
| LDS-DMA issue stall cycles | 18298 | 13249 | 2031 | 2507 | 3166 | 3591 |
| weight-load issue stall cycles | 3555 | 5333 | (weights via LDS) | 1016 | 1498 | 1120 |

Counters (rocprofv3, 24 eager launches over the rotating slots, per dispatch; [pmc](results/pmc)):

| M | N | K | Kernel | read beyond L2 (MB) | L2 hit | CU → L2 read requests | CU → L2 latency (cycles) | UTCL1 inflight-max stalls | LDS instructions | VALU instructions |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1792 | 2048 | 5120 | coverage b0 | 59.96 | 0.79 | 2.37 M | 559 | 3.06 M | 685k | 646k |
| 1792 | 2048 | 5120 | k3 | 58.56 | 0.79 | 2.33 M | 475 | 2.62 M | 702k | 652k |
| 1792 | 2048 | 5120 | final r2g | 58.56 | 0.79 | 2.33 M | 476 | 2.42 M | 702k | 706k |
| 1792 | 2048 | 5120 | FlyDSL tuned | 84.33 | 0.71 | 2.33 M | 472 | 0.40 M | 1283k | 2643k |
| 5120 | 128 | 2048 | coverage c0 | 13.02 | 0.70 | 0.34 M | 521 | 0.38 M | 101k | 109k |
| 5120 | 128 | 2048 | final i1 | 13.02 | 0.70 | 0.34 M | 572 | 0.55 M | 101k | 109k |
| 5120 | 128 | 2048 | FlyDSL best | 22.11 | 0.49 | 0.33 M | 588 | 0.10 M | 124k | 246k |

**M=1792 N=2048 K=5120.** The kernel runs at the power cap (1000 W, ~1.74 GHz sustained) and is bound by data delivery: with no loads it takes 15.9 µs (MFMAs at the capped clock, LDS reads, staging and stores), with no MFMAs 23.4 µs, and the final is 26.2 µs in the same run; the two load streams cost ~7 µs each alone and 10.4 µs together on top of the compute. Every workgroup moves 1.28 MB (16 KB of weights and 16 KB of activations per K tile, 40 tiles) through the CU's vector memory path, the same 2.33 M L2 requests per call as FlyDSL's 128×128 tile; the final reads 59 MB beyond L2 (FlyDSL 84 MB: per-XCD block map) with 1.8× fewer LDS and 3.7× fewer VALU instructions, which is why it needs fewer cycles and 6 mJ less per call at the same power. The lead is the load path (plain weights, grouped and wide-row copies, spreading), the store hint, the map, and the instruction count.

**M=5120 N=128 K=2048.** Not power-capped (~710 W). Removing all MFMAs changes nothing (−0.003): the kernel is the load stream of 160 workgroups (each 128 KB of weights from HBM and 128 KB of activations from L2), 2.2 µs of fill before the first MFMA and ~2 µs of loop; stores add 0.47 µs at the end; 1.9 µs is the empty-kernel launch period. Every byte is needed by a 64×64 tile; with 160 tiles of FlyDSL's decomposition 96 CUs stay idle.

Remaining candidates and why they are low value:

- Bigger tiles with a K split at M=1792 N=2048 (fewer bytes per FLOP): 256×128 tiles with 2 splits (224 workgroups) cut the loop by 3.7 µs (diagnostic without exchange, 26.96 vs b0pw 29.91) but the split exchange (64 KB of FP32 partials written and read per workgroup) costs ~4.3 µs after the last MFMA in every protocol tried (data-flag with `sc0 sc1`, `sc1`, `nt` and invalidate-then-plain loads; plain, `sc1` and `sc0 sc1` stores; ready-flag after store acknowledgement): the exchange traffic goes through the same saturated memory path. Final rows: `x5a` +4.76 vs the final ([G2048-*](results/G2048-fwd.json)); timestamps [ts1-ts6](results/ts6.json).
- All 256 CUs at M=5120 N=128 (fewer bytes per CU): a new 80-row tile (`gen80.py`: 5 waves of 16 rows, 64 weight tiles × 2 token tiles × 2 K splits = 256 workgroups, data-flag exchange of 10 KB per workgroup) has a 0.33 µs faster loop than the final (diagnostic without exchange 5.85 vs 6.18) but the exchange costs 0.76 µs of latency: `z2` +0.51 vs the final. The total CU→L2 traffic barely changes (estimated 37.8 vs 42 MB per call), and per-CU delivery falls when all CUs load at once.
- Wider activation copies at M=5120 N=128: the 1-KB-contiguous diagnostic is +0.03 (above).
- 4-tile wide rows at M=1792 N=2048 (2 rows × 512 B per copy): needs 8 stages (128 KB) and leaves no LDS for `tail-overlap`; the 1-row diagnostic bounds the whole remaining copy-shape gain at ~0.25 µs beyond `row2`.
- Ring, lookahead, store-policy, order and map knobs at both finals: all within ±0.1 or worse (tried table).
- Compact weight scales at M=5120 N=128 K=2048: the expanded weight-scale panel is 4 KB of 260 KB per workgroup (1.5 %); not built.

## Tried, not kept (µs)

Δ vs the kernel named, one gated paired screening run unless marked "final runs" (median and range of the three final runs).

| M | N | K | Idea | Δ |
|---:|---:|---:|---|---:|
| 1792 | 2048 | 5120 | 256×128 tiles (FlyDSL's best N=2048 decomposition at m4096mid, `RW=64`), 112 workgroups, whole K (`r64a`/`r64b`) | +10.4 vs `b0` |
| 1792 | 2048 | 5120 | 256×128 tiles, 2 K splits, data-flag exchange through the workspace, best protocol (`x5a`, final runs) | +4.761 (+4.548 to +4.904) vs final |
| 1792 | 2048 | 5120 | same, other cache bits (plain partial stores + `sc1` poll loads = `x3a`): `sc1` stores +0.47, `sc0` stores +0.02, `sc0 sc1` poll loads −0.05 (vs `x3a`); `sc0 sc1` stores and loads +0.80 (vs plain stores, `x2c`); `sc0` poll loads or `buffer_inv sc0` + plain loads fail (stale L1 lines); ready flag after the store acknowledgement (`x5a`) instead of data polling: same exchange time (timestamps) | see text |
| 1792 | 2048 | 5120 | per-XCD block 14 × 2 instead of 7 × 4 (`c10`) | +1.02 vs `c1` |
| 1792 | 2048 | 5120 | weights of two K tiles every other tile (`WPAIR`) with grouped copies (`e1`) / without (`c9`) | +1.19 vs `c2` / −0.27 vs `c1` |
| 1792 | 2048 | 5120 | grouped copies in 3 / 4 tiles (`e5`, `c3`) | +0.26 vs `c2` / +0.19 vs `c1` |
| 1792 | 2048 | 5120 | 4 / 6 stages (`f9`, `f10`, `m3`), weights 1 / 3 ahead (`c7`, `f11`, `m2`) | −0.17 … +0.19 |
| 1792 | 2048 | 5120 | `tail-overlap` with 3 tiles (`f2`, `m5`) | −0.02 / +0.13 |
| 1792 | 2048 | 5120 | scale-panel chunks streamed into the loop (`PSTR`, `k1`, `k2`, `k4`) | −0.03 … +0.01 |
| 1792 | 2048 | 5120 | `nt sc0` output stores (`f6`) | −0.05 vs `e7` |
| 1792 | 2048 | 5120 | wide rows with 4 stages (`r2b`) / weights 3 ahead (`r2h`) | +0.81 / +0.03 vs `r2a` (two runs) |
| 5120 | 128 | 2048 | 80-row tile, 2 K splits, 256 workgroups (`gen80.py`, `z2`: 4 stages, weights 2 ahead; final runs); other depths `z1`/`z3` +0.15/+0.35 vs `z2` | +0.505 (+0.492 to +0.516) vs final |
| 5120 | 128 | 2048 | 80-row tile without split (128 workgroups, `z4`) | +1.33 vs `h4` |
| 5120 | 128 | 2048 | grouped copies (`BPAIR=2`, `i7`, final runs) | +0.095 (+0.095 to +0.112) vs final |
| 5120 | 128 | 2048 | per-XCD block 20 × 1 (`g5`) / FlyDSL grid order (`g6`) | +0.32 / +0.39 vs `c0` |
| 5120 | 128 | 2048 | plain output stores (`g1`, `h6`) | +0.07 / +0.03 |
| 5120 | 128 | 2048 | weights 4 / 5 ahead (`h2`, `h8`); 5 stages (`h3`, `h9`) | +0.04 … +0.13 |

## Files

- Generators: [patches/gen128.py](patches/gen128.py) (m4096mid copy plus `KS` split-K with data-flag / ready-flag exchange, `BPAIR`, `CS` compact weight scales, `PSTR`, `BL=row2` wide-row copies, diagnostics `aseq`, `xack`, `xt2`, `nopoll`), [patches/gen64.py](patches/gen64.py) (coverage copy plus rotgap `BPAIR` and diagnostics `noW/noB/noM/noST/empty/aseq`), [patches/gen80.py](patches/gen80.py) (new 80-row tile, `KS=2` exchange). Every option off reproduces the coverage kernels byte for byte (`b0` `5545f9c1…`, `c0` `0a256303…`).
- Build lists [lists/](lists) (`bld.sh`: generator → `hazfix.py` → `hazscan.py`; `GEN=64|80`), rt.py variant specs [specs/](specs); final kernels `kernels/r2g.s` (sha256 `48040daa…`), `kernels/i1.s` (`10c16247…`), negative builds `neg_r2g.s`, `neg_i1.s` (not committed).
- Harness: [rt.py](patches/rt.py), [pr.sh](patches/pr.sh), [timed.sh](patches/timed.sh), [gate.py](patches/gate.py), [idle.sh](patches/idle.sh), [qchk.sh](patches/qchk.sh), [val.sh](patches/val.sh), [val2.sh](patches/val2.sh), [csum.py](patches/csum.py), [flymid.py](patches/flymid.py), [flysweep.py](patches/flysweep.py), [flybest.py](patches/flybest.py), [tsx.py](patches/tsx.py), [att.sh](patches/att.sh), [pmc.sh](patches/pmc.sh); queues [q1.sh](patches/q1.sh), [q3.sh](patches/q3.sh), [q4.sh](patches/q4.sh).
- Results: final runs `G2048-*`, `F128-*` (and `F2048-*` with `k3` as final), screening `sc1`, `se1`, `sf1`, `sk1/2`, `sm1`, `sr2a/b`, `sg1/2`, `sh1`, `si1`, `sz1/2`, `d2a`–`d4a`, diagnostics `D2048g`, `D2048`, `D128`, `DA`, `DIA`, timestamps `T*`, `ts*`, power `P*`, validation `val*`, `neg*`, `q*`, counters `pmc/`, traces `att/` (summaries).
