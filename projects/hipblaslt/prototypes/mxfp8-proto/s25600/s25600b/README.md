# s25600b: M=25600 N=32 K=6144 — the hipBLASLt-based kernel now beats FlyDSL (MI350X)

PyTorch `Y[32,25600] = X[32,6144] · W[25600,6144]ᵀ` (T=32, H1=6144, H2=25600). hipBLASLt problem dimensions: M=25600 (weight rows, A), N=32 (tokens, B), K=6144. MXFP8 E4M3 with UE8M0 scales, BF16 output. The 157 MB weight streams from HBM.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 5 (PCI `0000:98:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-s25600b` (image `df83b293…`, round7/env), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` plus round7 shape fixture and this task's `pair.py`.

## Answer

- The final kernel (hand-patched assembly on the round6/s25600 chain) runs **27.69 µs against FlyDSL's 28.17 µs** on the same weight and scale buffers: **−0.48 µs** (−0.45 to −0.61) in four repeated paired runs of the whole chain. Over all 63 paired runs with the final code (2–16 variants per run) the median is −0.55 µs (−1.06 to +0.27).
- The round6 chain ended at `decoupled-weight-waits`, +2.39 µs behind FlyDSL. Six new steps close and invert that gap: first weight tiles at kernel entry, activation scales preloaded once per workgroup, deeper activation lookahead with shallower weight lookahead, FlyDSL's per-tile copy order, LDS-staged full-line stores, and a specialized prologue. FlyDSL's XCD tile map is added last (±0.0 µs in graph replay, −0.2 µs median in eager runs).
- Why our waves waited at the barrier (round6 kernel): right after a barrier all four waves issue their refill at once. The wave that arrives last at the next barrier has spent ~890 cycles stalled issuing its activation LDS-DMA copy, against 41 cycles for the first-arriving wave. It was not waiting for data (12 cycles on `vmcnt`). The other three waves then wait for it: arrival spread median 1200 cycles. With FlyDSL's per-tile order (weights right after the barrier, activation copies after the LDS reads) and activations 5 tiles ahead the spread is 88–92 cycles (FlyDSL 140–144).
- Caveat (reported as NOTE): in 9 of 63 runs, clustered in time, every kernel that reads the preshuffled weight copies, FlyDSL included, ran 1.6–2.0 µs slower, while kernels reading the original layout did not change. In that state ours equals FlyDSL (−0.14 to +0.27 µs). Section "Slow state" has the evidence; the physical cause is not identified.

## Chain (MI350X, paired, fast state)

asmlab graph replay, 8 rotating weight slots (1.26 GB), two traversals, 5 warm-ups, 30 samples × 5 replays, 10 alternating forward/reverse passes. Every hipBLASLt row replays one capture of the default `hipb_mm` launch (probe data with 32×32-block-constant weight scales) and shares its X/SX and rotating W/SW slots; preshuffled rows use shuffled copies of the same slots, `@pc` rows also the compact 32×32 scales. FlyDSL reads exactly those preshuffled W and compact SW buffers (`@shw`, byte equality asserted). Four repeated runs of all 16 variants ([chainc-1..4.json](results/)); µs is the median over runs, Δ the median of the per-run paired Δ (per-run values in parentheses). Gate PASS in every run (GPU 5 0 % activity and 283 MB VRAM before and after, no foreign VRAM during the run), FlyDSL within 0.6 % between runs, power 988–991 W mean while busy, GFX 1732–1758 MHz mean.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT128x32x256, PGR1, grid 200 | shipped library | 39.54 | |
| `tuned-kernels`: same tile, PGR2 | TensileLite | 32.37 | −7.17 (−7.23, −7.27, −6.93, −7.11) |
| + `lds-ring` (3 stages, 2 ahead) | hand-patched assembly | 32.47 | +0.05 (+0.03, +0.19, −0.12, +0.06) |
| + `AIHPBLAS-5998-preshuffle` | hand-patched assembly | 31.91 | −0.54 (−0.48, −0.61, −0.53, −0.56) |
| + `preshuffle-to-registers` (weights 3 ahead in VGPRs, `bd3`) | hand-patched assembly | 31.02 | −0.89 (−0.94, −0.84, −0.94, −0.84) |
| + `lean-epilogue` | hand-patched assembly | 30.64 | −0.37 (−0.31, −0.41, −0.32, −0.43) |
| + `AIHPBLAS-5999-compact-scales` | hand-patched assembly | 30.25 | −0.40 (−0.44, −0.38, −0.41, −0.39) |
| + `decoupled-weight-waits` (round6 final) | hand-patched assembly | 29.85 | −0.38 (−0.39, −0.43, −0.37, −0.34) |
| + `prologue-trim`: first weight K tiles issued at kernel entry, ahead of the generic prologue | hand-patched assembly | 29.53 | −0.30 (−0.31, −0.26, −0.29, −0.43) |
| + `scale-preload`: whole-K activation-scale panel (6 KB) loaded once per workgroup | hand-patched assembly | 29.68 | +0.14 (+0.16, +0.13, +0.10, +0.17) |
| + `prefetch-lookahead`: activations 5 K tiles ahead in 6 × 8 KB LDS stages, weights 2 ahead (was 3 and 3) | hand-patched assembly | 28.54 | −1.14 (−1.16, −1.13, −1.07, −1.16) |
| + `copy-issue-order` (new): FlyDSL's per-tile order, weights right after the barrier, activation copies after the LDS reads | hand-patched assembly | 28.47 | −0.03 (−0.02, −0.08, −0.02, −0.04) |
| + `wide-output-store`: tile staged in LDS, 16-byte chunks of whole 128-byte lines | hand-patched assembly | 28.08 | −0.44 (−0.41, −0.50, −0.47, −0.36) |
| + `specialized-prologue`: closed-form setup after the early weights, straight to the lean store | hand-patched assembly | 27.71 | −0.38 (−0.41, −0.30, −0.39, −0.37) |
| + `xcd-grouping`: FlyDSL's `_xcd` tile map (tile = (wg % 8)·25 + wg / 8) | hand-patched assembly | **27.69** | −0.02 (+0.04, +0.01, −0.05, −0.04) |
| FlyDSL `t32x128x256_w1x4_nb8_sk1_bd3_nt_xcd`, same W/SW buffers | AITER `78f41670` | 28.17 | |

Final − FlyDSL: −0.48 µs (−0.46, −0.51, −0.45, −0.61); without `xcd-grouping` −0.51 (−0.50, −0.52, −0.40, −0.56).

The upper rows moved since round6 (`preshuffle-to-registers` −0.89 here, +0.44 in round6's final run) because the earlier run was in the slow state described below, where the register-path rows are 1.5–2 µs slower and the raw-layout rows are not. The same chain in the slow state ([chainb-1..3.json](results/), 3 runs): `prologue-trim` −1.13, `scale-preload` +0.08, `prefetch-lookahead` −0.41, `copy-issue-order` +0.01, `wide-output-store` −0.35, `specialized-prologue` −0.35; `specialized-prologue` 30.11 vs FlyDSL 29.85 (+0.18: +0.16, +0.18, +0.27).

`scale-preload` costs +0.14 at its chain position (3+3 lookahead); at the final lookahead, per-tile register scales instead of the panel measured +0.06 (`p2sbv` 28.49 vs 28.43, [e4.json](results/e4.json)). It is kept because it is FlyDSL's scale handling and leaves 2 VMEM instructions per wave per tile, as FlyDSL.

## Why the waves waited at the barrier

Thread trace (ATT, warm dispatch 4, 24–28 traced workgroups each), every per-tile barrier instance, [att_bar.py](patches/att_bar.py): arrival = the wave's `s_barrier` issue, cycles at ~2.18 GHz.

| Kernel | arrival spread median / p90 | mean wait per wave | last-arriving wave since the previous release: activation LDS-DMA issue / weight-load issue / `vmcnt` wait | first-arriving wave, same |
|---|---:|---:|---:|---:|
| round6 final `decoupled-weight-waits` | 1200 / 1643 | 501–643 | 886 / 550 / 12 | 41 / 261 / 8 |
| `specialized-prologue` (P2 A5, FlyDSL order) | 88 / 850 | 126–186 | 213 / 1118 / 53 | 851 / 242 / 9 |
| final (`xcd-grouping`) | 92 / 994 | 129–179 | 218 / 1092 / 51 | 848 / 212 / 8 |
| FlyDSL | 140–144 / 487–539 | 89–109 | 111 / 1005 / 34 | 117 / 825 / 24 |

In the round6 kernel each iteration was barrier → activation copy (2 LDS-DMA loads with an `m0` write between them) → activation scale load → 8 weight loads. All four waves leave the barrier together and compete for the memory pipe. One wave's activation copy stalls ~900 cycles at issue (the `m0` write after the first copy waits for that copy to be accepted). That wave reaches the next barrier last, and the others wait for it. The stalled wave was not waiting for data. FlyDSL issues the weights first and the copies after the LDS reads ([`step`, bmm_a8w8_mxscale_gfx950.py#L928-L948](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L928-L948)), with the activations several tiles ahead. The per-wave issue stall is then spread over the tile.

## Steps (new in this round)

All new kernels come from one generator, [fly.py](patches/fly.py), applied to round6's `k/r3p.s` (preshuffle step), plus [lean8.py](patches/lean8.py) for the epilogue; [chain8.sh](patches/chain8.sh) builds every row and control. All `vmcnt` values come from an in-order simulation of each wave's VMEM issue sequence.

- `prologue-trim` (`early`): at `label_common_kernel_entry` the tile is computed from the workgroup ID with the launch's XCD remap (WGMXCC 2: tile = wg/2 + (wg%2)·100), and the first P weight K tiles go out before the generic prologue runs. The generic prologue does not touch the registers involved (checked by the script). FlyDSL issues its 3 weight tiles first, ~1100 cycles after wave start ([fly.dis](results/fly.dis) lines 129–184; source [#L950-L951](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L950-L951)). Round6 measured our first *LDS-DMA* load earlier than FlyDSL's and concluded the prologue was not on the critical path. FlyDSL's first *weight* load issues at ~1100 cycles; ours issued at ~4370, after the generic prologue (ATT `when` listings).
- `scale-preload` (`spre`): the activation scales of all 24 K tiles (32 tokens × 192 B = 6 KB) are loaded into an LDS panel once per workgroup, each wave 6 dword LDS-DMA loads, and read with one `ds_read_b32` per tile. This is FlyDSL's `scale_preload` ([#L952-L953](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L952-L953); fly.dis lines 194–282: 6 + 1 dword loads). The weight scales were already a once-per-wave compact panel (`AIHPBLAS-5999-compact-scales`). Round6's per-wave variant (24 KB, 4× redundant) measured +0.12.
- `prefetch-lookahead` (`A=5 P=2`): activation lookahead is decoupled from the weight lookahead. Activation stages are 8 KB (the dead weight and scale areas of the old 16 KB stage are dropped): 6 stages, 5 tiles ahead. The weights go 2 tiles ahead into 3 VGPR buffers. FlyDSL: `nb8` (7 ahead) and `bd3` (3 ahead, 4 register sets). On our kernel 2 weight tiles ahead beat 3 by 0.2–0.3 µs (P3 `s37f` 27.80/28.08/27.79 vs P2 `s25f` 27.60/27.76/27.55, [e8-1..3](results/)) and 1 ahead is +0.55. Activation lookahead 3–7 lies within 0.25 µs (A3 27.67/27.88/27.70, A4 27.76/27.98/27.67, A5 27.73/27.97/27.74, A6 27.94/28.11/27.91, A7 27.80/28.01/27.78, all with the specialized prologue, ours order). The weight lookahead of 2 only pays with the early weights: without `prologue-trim` the same kernel measured 30.10 against 28.43 ([e4.json](results/e4.json)).
- `copy-issue-order` (new name; `ord=fly pro=fly`): per tile, barrier → weight refill → LDS reads → activation copies → MFMAs; before the loop, weights, scale panels, then the activation stages. It is FlyDSL's `step` order. Its own Δ is small (−0.03 in the chain, −0.13 to −0.21 at A5 with the specialized prologue in [e8](results/)). It is what removes the barrier wait above.
- `wide-output-store` (`LEAN=wide`): each wave writes its four 16×16 BF16 blocks into an LDS tile (32 rows, 272-byte pitch), one barrier, and every lane stores two 16-byte chunks: each store instruction writes 4 rows × 256 B, whole 128-byte lines. FlyDSL `store_tile` ([#L970-L1009](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L970-L1009)). Counters before this step: our partial-line stores caused 51,200 extra L2 write requests per call.
- `specialized-prologue` (`spro`, `LEAN="wide spp"`): after the early weights, straight-line code sets the fast path's live-in registers (found with [live8.py](patches/live8.py)): tile, LDS write base, activation global-read offsets with the generator's column swizzle, LDS-read offsets, activation and activation-scale buffer descriptors. It then branches into the fast path. The epilogue goes straight to the store with no argument guards. Launch-specific, as route512's: M=25600, N=32, K=6144, 200 WGs, ArgType 0, GEMM only, no fallback. Register dumps at the fast-path entry ([dump8.py](patches/dump8.py), [spro_check.py](patches/spro_check.py)) of the generic and specialized prologues agree for all 800 waves on 28 live-in SGPRs (all but `AddressD`, which is each variant's own output buffer) and on v0, v7, v8, v10.
- `xcd-grouping` (`xcd8`): FlyDSL's `_xcd` map ([#L424-L429](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L424-L429)): each XCD streams 25 consecutive weight tiles. ±0.0 µs in graph replay; −0.2 µs median in eager runs on the same placements (slow-state section).

## Tried, not kept (paired, same runs as the kept rows)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| FlyDSL weight-load order within a tile (`ford`) | early, A7, FlyDSL order, P3 / P2 | −0.06, −0.07 / +0.17 | e3-1/2, e4 |
| Weight waits per K half next to the MFMAs (`fine`, FlyDSL per-MFMA waits) | same, P3 / P2 / final with `bmid` | +0.05, 0.00 / +0.05 / −0.02..+0.04 | e3, e4, bm-1..3 |
| Activation copies between the K-half MFMA groups (`bmid`) | final | +0.01..+0.02 | bm-1..3 |
| Weight lookahead 1 / 3 at the final structure | specialized prologue, A7 / A5 | +0.33 / +0.20..+0.32 | e7-2, e8 |
| Activation lookahead 3, 4, 6, 7 instead of 5 | specialized prologue, ours order | −0.09..+0.21 | e8 |
| Per-tile activation-scale register loads instead of the panel | P2 A7 early | +0.06 | e4 |
| No `s_nop` padding after the MFMAs (`nonop`) | final structure | −0.07..0.00 | e9 |
| Epilogue addresses computed in the last K iteration (`hoist`) | final structure | −0.12..+0.03 | e9 |
| Both | final structure | −0.11..−0.02 | e9 |
| Output stores without `nt` | after `wide-output-store` | +0.03..+0.14 | e5 |
| FlyDSL `_xcd` map on the round6-structure kernel (P3, generic prologue) | early, A7 | +0.05..+0.12 | e3 |

`nonop` and `hoist` are within run-to-run noise (±0.1) and were not taken.

## What is left (thread trace, final vs FlyDSL)

Per-wave median cycles, same session ([att_seg.py](patches/att_seg.py) (route512), [att/](results/att)):

| Kernel | start → first load | → first MFMA | MFMA span | last MFMA → end | total |
|---|---:|---:|---:|---:|---:|
| round6 final | 4076 | 6446 | 43126 | 1338 | 54986 |
| final | 284 | 6330 | 41962 | 1354 | 49930 |
| FlyDSL | 1316 | 8528 | 39810 | 752 | 50406 |

- Our first MFMA is now ~3200 cycles earlier than FlyDSL's: FlyDSL waits for all 3 weight tiles, the scale panels and 7 activation stages before its first barrier (fly.dis line 378, `vmcnt(12)`).
- FlyDSL's MFMA span is ~2150 cycles shorter: it starts its loop with more data resident. In the loop both kernels are issue-bound on a saturated memory pipe: our waves stall 16.5k cycles issuing weight loads and 14.7k issuing activation copies (FlyDSL 26.3k and 5.1k). Moving the copies (`bmid`), finer weight waits (`fine`), FlyDSL's load order (`ford`) and other lookaheads did not change the time.
- Post-MFMA is ~600 cycles longer than FlyDSL's: the LDS-staged store's barrier (~380 cycles of arrival skew) and the address setup. Hoisting the setup measured within noise.
- Counters (rocprofv3, eager, [pmc/](results/pmc)): read traffic is identical to FlyDSL's (159 MB from HBM, 197,600 VMEM instructions, 44,000 LDS-DMA wavefronts, no UTCL1 translation misses).

Remaining candidates, none expected above ~0.1 µs: a lighter store epilogue (FlyDSL stores ≤ 32×32 tiles straight from registers; ours needs the LDS round trip because a wave holds 64-byte row segments), and spreading weight issue over the MFMAs (similar changes measured within noise).

## Slow state (run composition)

[runtable.md](results/runtable.md) lists every paired run with the final code (63 runs). 54 runs show FlyDSL at 27.9–28.7 µs and ours −0.36 to −1.06 µs faster. 9 runs show FlyDSL at 28.95–30.04 µs, and there ours is −0.14 to +0.27 (chain-1..3 and chainb-1..3, the first two sessions of the full chain; env-d; comp-q1; comp-x2/x3).

- Only kernels that read the preshuffled weight copies slow down. In chainb vs chainc, prod/tuned/ring3 (original layout) are equal, preshuffle +0.5, register-path rows and FlyDSL +1.5 to +2.0 µs. This matches round6's "placement sensitivity" (register-path rows 1.1–1.4 µs and FlyDSL 0.8–0.9 µs between processes).
- Eager per-slot traces ([kt-perslot.txt](results/kt-perslot.txt), [ktslot.py](patches/ktslot.py)) show the slow state is per weight slot: in a slow process some of the 8 slots run 2–4.5 µs slower than the rest. With the default allocation (kt-bad, ours and FlyDSL traced in two processes with the same allocation sequence) slots 1–7 are slow for both kernels: ours 28.4–30.5 µs, FlyDSL 28.2–29.7 µs. Slot 0 is 26.2 µs for both. With freshly allocated slots (kt-badw, kt-badw2) 1–4 slots were slow per process. Those kernels ran in separate processes, so their slow slots are different physical placements and are not compared. Five later processes with all three kernels (ours, ours with FlyDSL's tile map, FlyDSL) on the same fresh slots had no slow slot (ks-1..5). Eager means there: ours 26.09–26.35, with FlyDSL's tile map 25.83–26.13, FlyDSL 26.20–26.34 µs.
- Ruled out: allocation padding before the preshuffled slots (0–10.4 GB, ours −0.56 to −0.77 in every run), slot start offset within 2 MiB (0–1.5 MiB, −0.39 to −0.66), number of loaded code objects (12 copies, −0.71), run length and heat (60 passes, no drift), and TLB (UTCL1 no misses, `GRBM_UTCL2_BUSY` ~584 cycles per dispatch on fast and slow slots).
- Run composition alone does not decide it: the same 16-variant chain was slow in 6 of 6 runs in two sessions and fast in 4 of 4 a session later. Every slow run allocated the preshuffled copies before the compact scales, but 10 runs with that order were fast; no run that allocated the compact scales first was slow. Slow runs also show a higher GFX clock (1820–2035 MHz mean while busy against 1550–1810, same 1000 W cap, MCLK 1900 and FCLK 1500 unchanged), which points to less memory throughput per watt rather than a compute limit.
- In the slow state both kernels are bound by the same reduced weight-stream rate, and our earlier start no longer helps (ours +0.3 µs per slot on average in kt-bad).
- `xcd-grouping` is kept for its FlyDSL equivalence and the eager results above (−0.29, +0.04, −0.33, −0.01, −0.42 µs vs the same kernel without it). Its graph-replay Δ is ±0.0. Whether it changes the slow state is not established: no paired slow-state run included it.

## Validation

- Every chain row and FlyDSL: strict probe on all 8 slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equal to the production capture (`out 55da57fba3713183`) ([chain-check.json](results/chain-check.json)). This also holds for every tried variant (c1–c10).
- Negative controls fail: kernel-side weight scales read one byte off for every new row, rel L2 1.17 ([chain-neg.json](results/chain-neg.json)); data-side scales rotated by one byte, rel L2 1.17 ([chain-negdata.json](results/chain-negdata.json)); wide store with two output blocks swapped, rel L2 1.02. The specialized prologue's register dumps match the generic prologue's (above).
- Timing gate (`g-test`, the first relaxed-gate run, failed only because the post check ran before the process had released its VRAM; the check now retries). Until the coordinator relaxed it, runs required no KFD process on GPU 5 (`pre-gate` rows in runtable.md; an idle check only). After another user's tox tests opened idle KFD contexts on all GPUs, runs required GPU 5 at 0 % activity and 283 MB VRAM before and after, and a 2-second process sample showed no foreign VRAM during the run (`*-gate.txt`). Every gated run passed. In the gated chain runs FlyDSL stayed within 0.6 % of its median.

## Provenance and artifacts

- Kernels: round6's `k/r3p.s` (`dbdb0246…`, rebuilt byte-identically by round6 `make_chain.sh`) → [chain8.sh](patches/chain8.sh) `build`. Hashes in [kernel-hashes-all.txt](results/kernel-hashes-all.txt): `prologue-trim` `e03a1d9a…`, `scale-preload` `4d29376e…`, `prefetch-lookahead` `401f42f2…`, `copy-issue-order` `8e36896e…`, `wide-output-store` `7740096c…`, `specialized-prologue` `fa329caf…` (the timed build `91710f5a…` differs only in a comment line), final `xcd-grouping` `0afb6fdc…`.
- Scripts: [fly.py](patches/fly.py), [lean8.py](patches/lean8.py), [gen8.sh](patches/gen8.sh), [chain8.sh](patches/chain8.sh), [t8.sh](patches/t8.sh) (gated paired timing with power/clock log), [pair.py](patches/pair.py) (round6 pair.py + `once`, `dump`, `PAIR_PAD_MB`, `PAIR_W_OFFSET`, `PAIR_ONLY`), [att8.sh](patches/att8.sh), [att_bar.py](patches/att_bar.py), [kt8.sh](patches/kt8.sh), [ktslot.py](patches/ktslot.py), [pmc8.sh](patches/pmc8.sh), [pmcslot.py](patches/pmcslot.py), [dump8.py](patches/dump8.py), [spro_check.py](patches/spro_check.py), [live8.py](patches/live8.py), [runtable.py](patches/runtable.py), [chainsum.py](patches/chainsum.py).
- Remote: `/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/s25600b` (k8/ kernels, raw ATT and traces); captures are round7/s25600's `prodb` and `fly`.
