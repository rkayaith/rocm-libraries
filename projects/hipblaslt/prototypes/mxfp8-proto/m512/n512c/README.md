# n512c: M=1152 N=512 K=5120, chain B pushed to 1.7 µs below FlyDSL's best configuration

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T` (T=512, H1=5120, H2=1152), MXFP8 (E4M3, UE8M0 32x32 weight / 1x32 activation scales), BF16 output. hipBLASLt descriptor dimensions: M=1152 (A = weights, preshuffled COL16_4R16, loaded straight to registers), N=512 (B = tokens), K=5120. Chain B = FlyDSL's decomposition on hipBLASLt's kernel: MT64x48x256 (64 weight rows x 48 tokens), 4 waves, no K split, 198 workgroups.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing and profiling on physical GPU 5 (PCI `0000:98:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-n512c` (round7 env image `sha256:df83b293…`; hipBLASLt develop e20e1a01 TheRock CI `libhipblaslt.so` `5a87cb01…`, AITER 78f41670, FlyDSL 0.4.0, asmlab harness 62827327).

## Answer

- Start: route512's chain B final `r6-sps` (12.12 µs) was 0.17 µs faster than FlyDSL's tuned config (12.29-12.32) but only ~0.1 µs faster than FlyDSL's best config on MI350X.
- FlyDSL's best configuration on MI350X is not its tuned one: a 33-config sweep on the same buffers finds deeper activation rings faster: `t48x64x256_w1x4_nb9_sk1_bd2_xcd` 12.02-12.06 µs, `nb12` 12.03-12.05, `nb10` 12.09-12.11, `nb8` 12.14-12.16, tuned `nb5` 12.29-12.32.
- Final kernel (hand-written K loop on route512's prologue and store): **10.30-10.32 µs, 1.70-1.80 µs faster than FlyDSL's best configuration** and 1.97-2.00 µs faster than FlyDSL's tuned one, in 4 repeated paired runs with different compositions.
- The gain over `r6-sps` (−1.81 µs) comes from re-emitting the generated K loop FlyDSL's way and then going deeper than FlyDSL: one barrier per K tile, ghost-free activation loads and LDS-read prefetch (−0.70); a 10-stage activation ring with weights 3 K tiles ahead (−0.88); activation copies issued first after the barrier (−0.08); store addresses computed under the last MFMAs (−0.08); non-temporal output stores (−0.06).
- What is left: the K loop now runs at the per-CU memory-pipeline limit (TA/TD busy ~65-75% of the wave lifetime, memory-instruction issue back-pressure is the largest stall class), the 2.6 µs fill is bounded by the first weight tile from HBM, and ~1.2 µs per call is the gap between one kernel's last wave and the next kernel's first wave, identical for FlyDSL. Every remaining idea tried measured ±0.03 or worse (tables below).

## Chain (4 repeated paired runs; [chain1](results/chain1.json), [chain2](results/chain2.json) (reversed variant order), [chain3](results/chain3.json), [chain4](results/chain4.json) (subsets))

Timer: asmlab graph replay, 72 rotating weight slots (419 MiB; the kernel arguments of every variant carry 72 distinct W and SW pointers, `slot_check` in each JSON; each graph replays every slot twice), 2 traversals, 5 warm-ups, 30 samples x 5 replays, forward and reverse passes (max order spread 0.25 %). hipBLASLt-side kernels are launched with the kernel arguments of a fresh production `hipb_mm` capture rewritten by argument name (route512 launch bridge, `kernel info0` = 1). FlyDSL is the real AITER call (`run_bmm_a8w8_mxfp8` with an explicit kernelName for the non-tuned configs) on the SAME X bytes and the SAME preshuffled W slot tensors (byte equality asserted), with its own scale tensors. Gate PASS for every run (GPU 5 0 % busy and 284 MB VRAM before and after, no foreign VRAM or GFX time during the run; [idle/](results/idle)); power median 829-872 W (1000 W cap), shader clock median 2194-2196 MHz.

| Row | Change | Kind | µs (runs) | Δ µs vs previous row (runs) |
|---|---|---|---:|---:|
| route512 final `r6-sps` (chain B through `scale-preload`) | | hand-patched assembly | 12.12 (12.12 / 12.13 / 12.12 / 12.13) | |
| `c1-lrp` | [`lds-read-prefetch`](#lds-read-prefetch-c1) with the K loop re-emitted the FlyDSL way: one barrier per K tile, LDS reads of tile t+1 during tile t, 3 ghost-free activation LDS-DMA loads per wave per K tile; same depth as before (3 stages, weights 2 ahead) | hand-written loop (assembly) | 11.42 (11.42 / 11.42) | −0.70 (−0.70 / −0.70) |
| `c2-pla` | [`prefetch-lookahead`](#prefetch-lookahead-c2): 10-stage activation ring (loaded 10 K tiles ahead of the MFMAs), weights 3 K tiles ahead in 4 register buffers | hand-written loop | 10.54 (10.54 / 10.54) | −0.89 (−0.89 / −0.88) |
| `c3-cio` | [`copy-issue-order`](#copy-issue-order-c3): per K tile barrier → activation copies → weight refill → LDS reads → MFMAs (FlyDSL: weights first) | hand-written loop | 10.46 (10.46 / 10.46 / 10.46) | −0.08 (−0.08 / −0.08) |
| `c4-epo` | [`epilogue-overlap`](#epilogue-overlap-c4) (new): store addresses computed under the last K tile's MFMAs, no `s_nop 15` pair, first staging barrier dropped | hand-patched assembly | 10.37 (10.37 / 10.37 / 10.37) | −0.08 (−0.08 / −0.08) |
| `c5-nt` | [`output-store-hint`](#output-store-hint-c5) (new): non-temporal (`nt`) output stores | hand-patched assembly | **10.31** (10.30 / 10.32 / 10.32 / 10.30) | −0.06 (−0.07 / −0.05 / −0.07) |
| FlyDSL tuned `t48x64x256_w1x4_nb5_sk1_bd2_xcd` | | | 12.29 / 12.29 / 12.32 / 12.32 | |
| FlyDSL best: `nb9` / `nb12` / `nb10` / `nb11` (same name otherwise) | | | nb9 12.02 / 12.06; nb12 12.03 / 12.05; nb10 12.09 / 12.11; nb11 12.06 | |

`c5-nt` − FlyDSL best in the same run: −1.70 (chain2, vs nb9), −1.78 (chain1, vs nb10), −1.80 (chain3, vs nb10), −1.75 (chain4, vs nb12). `c5-nt` − FlyDSL tuned: −1.97 to −2.00. Every row is bitwise equal to the production `hipb_mm` output (`5899032e…`, no K split, same K order).

Already in the chain from route512 and kept: `kernarg-preload-loads` (round8/m32b's name): route512's `prologue-trim` issues the first two weight K tiles from the preloaded A address and K before the kernel-argument wait. Moving W(1) after the activation fill costs +0.17 to +0.27 ([sw7](results/sw7.json)).

## Steps

All rows come from one emitter, [emit512.py](patches/emit512.py), applied to route512's `r6-sps.s` (sha256 `646a8c7c…`): it replaces the generated PRELOOP, main loop and tail-loop paths with a fully unrolled 20-K-tile loop and branches straight to route512's lean store (or to its own, `EPI=1`). Every `vmcnt` is computed by simulating the per-wave VMEM issue order. [build_chain.sh](patches/build_chain.sh) builds the rows (hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)). Launch-specific like route512's patches (198 workgroups, WGM 6 / WGMXCC 8, K = 5120, beta 0, no bias/activation/scale vector).

### `lds-read-prefetch` (c1)

Review of the route512 chain: its loop was the generated one with patches. Per K tile each wave issued 4 activation LDS-DMA loads, 16 of 64 rows out of range for waves 2 and 3 (the 48-token tile is loaded as 64 rows), and still had 2 barriers per K tile; the generated loop also waits for the LDS reads right before the MFMAs. FlyDSL issues 3 activation copies per wave per K tile and 1 barrier (round5/close512 `fly48.dis`; `step`, [bmm_a8w8_mxscale_gfx950.py#L928-L948](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L928-L948)).

Change: the K loop is re-emitted with one barrier per K tile. Iteration t waits for its own copies of B(t+1) and for the LDS reads of tile t (`lgkmcnt(0)`), realigns the activation scale bytes (`v_perm`, as before), and passes the barrier. It then refills the weights W(t+D), reads tile t+1 from LDS into the second register set, issues the B(t+S) copies into the stage tile t used, waits for W(t) and runs the 6 MFMAs of tile t. The activation loads are 3 LDS-DMA `dwordx4` per wave per K tile, none out of range: load i of wave w covers 8 rows x 128 K bytes (q = w + 4i, K half q // 6, 8-row block q % 6), in the generated LDS layout (128-byte row pitch per K half, the generated 16-byte chunk swizzle), so the generated LDS read offsets are kept. Thread trace vs `r6-sps` (per-wave medians): LDS-DMA instructions 89 → 66, barriers 46 → 22, SALU 796 → 413, `lgkmcnt` waits 2290 → 104 cycles, wave lifetime 25150 → 22892 cycles. Our loop keeps a full tile of LDS reads one tile ahead in a second register set; FlyDSL reads the current tile's LDS interleaved with its MFMAs under partial `lgkmcnt`.

### `prefetch-lookahead` (c2)

FlyDSL's tuned config keeps 5 activation stages (4 tiles ahead) and the weights 2 tiles ahead (`nb5`, `bd2`). With the new loop chain B wants more on both: activation ring depth S (B loaded S tiles before its MFMAs, all S stages filled before the loop) and weight register lookahead D ([sw1](results/sw1.json)-[sw5](results/sw5.json), one paired run each; S10 / S11 needs four LDS read base registers because the ds_read immediate is 16 bits):

| | S2 | S3 | S4 | S5 | S6 | S7 | S8 | S9 | S10 | S11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| D2, FlyDSL order | 16.78 | 11.42 | 11.09 | 11.00 | 10.82 | | 10.73 | | | |
| D2, copies first | | | | 10.86 | 10.78 | 10.72 | 10.66-10.68 | 10.57 | 10.54-10.55 | 10.51 |

Weight lookahead at S10: D2 10.55, **D3 10.45**, D4 10.58, D5 10.73, D6 10.91 (D ≥ 4 raise the VGPR budget above v188); D3 vs D2 at S5 and S8: −0.05..0.00 / −0.04. Filling only F < S stages before the loop and catching up 2-3 tiles per iteration is worse (F 2-6: +0.13 to +0.60, [sw4](results/sw4.json)): the full fill pays even though the first MFMA comes later (thread trace: first MFMA 4050 → 5630 cycles after the first load, MFMA span 17674 → 14056 cycles, `vmcnt` waits 3828 → 722 cycles per wave). FlyDSL also gets faster with depth (nb5 12.30 → nb9 12.02), but less.

### `copy-issue-order` (c3)

Order of the three refills after the barrier (S5 [sw2](results/sw2.json), S8 [sw3](results/sw3.json)): copies → weights → LDS reads (BWL) 10.86 / 10.66; FlyDSL's weights → LDS reads → copies (WLB) 11.00 / 10.73; BLW 10.88; LBW 11.00 / 10.84; WBL 11.16; MFMAs before the refills (BMWL, BWML, MBWL) 10.70-10.82. On this kernel the activation copies first is best (−0.08 in the chain), the opposite of FlyDSL's `step` order and of s25600b's finding (weights first; there the weights stream from HBM and the activations are 32 tokens). Here each K tile's activation copy is 12 KB per workgroup from L2 and the weights are 4 KB per wave.

### `epilogue-overlap` (c4)

New step. route512's lean store waits `s_nop 15` twice after the last MFMA, then computes the LDS staging and D addresses, converts, and stages. Now the address arithmetic runs right after the last K tile's MFMAs are issued (it covers the MFMA → `v_accvgpr_read` wait states), and the first staging barrier is dropped: the staging area is activation stage 0, last read for K tile 10, so every wave has passed it at the K tile 18 barrier. −0.06 for the addresses, −0.02 for the barrier ([sw6](results/sw6.json)). An alpha == 1 fast path behind a runtime guard measured ±0.00 and is not kept. FlyDSL converts and stages its blocks between its last MFMAs; ours keeps the accumulators in AGPRs and converts after them (s25600b measured FlyDSL's placement ±0.04).

### `output-store-hint` (c5)

New step (coordinator A/B request after s4096b, where `nt` output stores cost ~0.2 µs). Our lean store used plain stores. Non-temporal output stores: −0.06 on both epilogues (sw6: 10.44 → 10.38 and 10.37 → 10.30; chain: −0.05 to −0.07). In-kernel timelines show no change of the gap between kernels here (1240 vs 1260 ns, ts2). FlyDSL's stores are plain.

## Tried, not kept (paired, same runs as the compared kernels)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| `load-spread`: half of the weight refill after the K-step-0 MFMAs (FlyDSL places refill loads between MFMAs; s25600b −0.25) | S3 / S5 / S6 / S8 | −0.05 / +0.08 / +0.13 / +0.22..+0.29 | sw1-sw3 |
| Weight lookahead 4 / 5 / 6 instead of 3 | S10 | +0.13 / +0.28 / +0.46 | sw5 |
| Weight tiles 2..D−1 issued after the activation fill | S10 D3 / D4 / D5 | +0.03 / +0.02 / +0.03 | sw5 |
| W(1) issued after the fill's B(0) / B(1) / B(3) / B(9) instead of at kernel entry | final | +0.19 / +0.25 / +0.27 / +0.17 | sw7 |
| Partial fill (F stages before the loop, C tiles per iteration catch-up) | S10, S11 | +0.13..+0.60 | sw4 |
| 11 stages instead of 10 | D2 / D3 with the new epilogue | −0.04 / −0.04 (within run noise; 152 KB LDS) | sw4, sw6 |
| MFMAs before or between the refills | S8 | +0.04..+0.16 | sw3 |
| alpha == 1 fast path (runtime guard) | epilogue-overlap | +0.01 | sw6 |
| Staging barrier kept | epilogue-overlap | +0.02 | sw6 |

## Where the time goes now

In-kernel timelines (s4096b method: every wave records `s_memrealtime` at entry, before its first MFMA, after its last MFMA and after its output stores; diagnostic builds via [tstamp.py](patches/tstamp.py), graph of 148 back-to-back launches over the 72 slots, GPU 5; [ts2.json](results/ts2.json)). FlyDSL nb8's final ISA (dumped with `FLYDSL_DEBUG_DUMP_ASM`) is instrumented the same way and replayed from its capture. The records add ~0.5 µs per call, so compare within the table:

| ns from the first wave start (medians over 144 launches) | `c1` loop | `c4` | `c5` final | FlyDSL nb8 |
|---|---:|---:|---:|---:|
| last workgroup start | 165 | 170 | 170 | 165 |
| first MFMA (wave median) | 1880 | 2580 | 2580 | |
| last MFMA (wave median) | 9460 | 8700 | 8690 | |
| wave lifetime p50 / max | 9880 / 10280 | 9120 / 9480 | 9120 / 9520 | 10600 / 11200 |
| last wave end | 10360 | 9580 | 9570 | 11270 |
| last wave end → next kernel's first wave | 1280 | 1260 | 1240 | 1160 |
| period | 11640 | 10840 | 10820 | 12410 |

- Workgroup start spread (0.17 µs) and the gap between kernels (~1.2 µs, CP end-of-kernel plus next dispatch) are the same for FlyDSL and ours. FlyDSL's 1.7 µs is inside its waves under back-to-back replay. An earlier eager measurement (PMC `SQ_WAVE_CYCLES`, single-dispatch thread trace) shows equal wave lifetimes (21.7k vs 21.9k cycles) and does not reproduce it. Counters point at FlyDSL's memory traffic: it reads 51.8 MB per call from beyond L2 against our 27.6 MB (its `_xcd` order streams every weight tile on every XCD) and is the only kernel with `TCC_EA0_RDREQ_DRAM_CREDIT_STALL` (11.4k vs 0).
- Per XCD the final kernel's waves end within 0.2 µs of each other (medians 9.00-9.38 µs; 24-25 workgroups per XCD).
- Fill: the first MFMA is at 2.58 µs. W(0) comes from HBM in the kernel-start burst of all 198 workgroups (2 weight tiles, 6.3 MB), and the 10-stage activation fill (30 LDS-DMA loads per wave) issues behind it. The shallow fill (`c1`) reaches its first MFMA 0.7 µs earlier but loses 1.5 µs in the loop; every partial fill tried is slower.
- K loop: 6.1 µs for 20 K tiles (~670 cycles per tile). Per CU each K tile moves 28 KB through the texture path (4 waves x 4 KB weights + 12 KB activations); PMC: `TA_TA_BUSY` 13.1k and `TD_TD_BUSY` 15.1k cycles per CU per call (65-75 % of the 20.4k-cycle wave), and memory-instruction issue back-pressure is the largest stall class in the thread trace (LDS-DMA 3853 + weight loads 2684 cycles per wave). MFMA issue is 3364 cycles per wave (16 %). FlyDSL's loop moves the same bytes per CU (its TA/TD busy is 12.4k/14.9k cycles).
- After the last MFMA: 0.43 µs (store drain at `s_endpgm` ~264 cycles, staging barrier ~206 cycles per wave).

Thread trace segments (rocprofv3 ATT, warm dispatch, per-wave median cycles at ~2.17 GHz; [att/](results/att)):

| Kernel | start → first VMEM | → first MFMA | MFMA span | last MFMA → end | lifetime |
|---|---:|---:|---:|---:|---:|
| `r6-sps` | 380 | 4560 | 18896 | 1292 | 25150 |
| `c1-lrp` | 372 | 4050 | 17674 | 1222 | 22892 |
| `c3-cio` | 372 | 5630 | 14056 | 1202 | 21502 |
| `c5-nt` | 380 | 5578 | 13786 | 1014 | 20452 |
| FlyDSL nb9 | 1150 | 4348 | 14368 | 772 | 20630 |

Counters (rocprofv3, 24 eager calls over the 72 slots, per-dispatch medians; [pmc/](results/pmc)):

| | `r6-sps` | final loop and epilogue (`c5` + alpha guard) | FlyDSL nb8 |
|---|---:|---:|---:|
| bytes beyond L2 per call (all DRAM-tagged) | 27.56 MB | 27.55 MB | 51.79 MB |
| L2 hit rate | 0.766 | 0.763 | 0.552 |
| mean EA read latency (cycles) | 798 | 800 | 878 |
| buffer read wavefronts / LDS-DMA wavefronts | 140.2k / 70.5k | 115.6k / 52.3k | 118.0k / 54.6k |
| `TA_TA_BUSY` / `TD_TD_BUSY` (sum) | 3.81M / 4.30M | 3.36M / 3.87M | 3.17M / 3.82M |
| DRAM credit stalls | 0 | 0 | 11.4k |

The final kernel reads the same bytes from beyond L2 as `r6-sps` and the generated kernel (weights 5.9 MB unique per call, 72-slot rotation 419 MiB > 256 MB MALL, every call streams its weights from HBM); the speed-up is not a caching effect.

Remaining ideas and why they are low value: a different tile (64x96 or 128x48) moves more bytes per CU on fewer CUs (the loop is bound by bytes per CU); Stream-K over 256 CUs lost on N=2048 (n2048b: +5.5 µs, L2 sharing lost); the fill is bounded by W(0)'s HBM latency in the start burst; the tail (0.43 µs) is mostly store drain; the inter-kernel gap is the same for every kernel.

## FlyDSL configurations on MI350X (same buffers; [flysweep1](results/flysweep1.json), [flysweep2](results/flysweep2.json), chain runs)

All configs pass the strict check on the same X/W bytes. µs: tuned `t48x64x256_w1x4_nb5_sk1_bd2_xcd` 12.29-12.33; ring depth nb4 12.64, nb6 12.21-12.23, nb7 12.19, nb8 12.14-12.16, **nb9 12.02-12.06**, nb10 12.09-12.11, nb11 12.06, nb12 12.03-12.05; bd3 nb5/nb6/nb7 12.40-12.89; no `_xcd` 12.89; `t48x64x512_w1x4_nb3/nb4` 12.68-12.88; `t48x32x256_w1x2` nb5 xcd 12.70 (nb6/nb8 17.15-17.79, no xcd 15.99); `t64x64x256_w1x4_nb5_sk1_bd2_xcd` 14.39; `t32x64x256_w1x4_nb5_sk1_bd2_xcd` 13.76; `t64x64x256_w4x2_nb4_sk1_xcd` 14.39; `t96x64x256_w2x4_nb3_sk1_xcd` 16.42; bd1, `_nt`, sk2 variants of the tuned tile 16.2-16.4; `t32x64x256_w2x2` 17.53, `t64x32x256_w4x1_nb4_sk2` 20.48, `t32x32x512_w1x2` 21.58.

## Validation

- Every chain row and every tried variant: strict probe on all slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equal to the production capture (`5899032e…`) ([chain-check.json](results/chain-check.json), chk-e*.json, and the `check` section of every timing JSON).
- Negative control (weight scales rolled by one byte) fails for every row (rel L2 1.188) and for FlyDSL (1.172) ([chain-neg.json](results/chain-neg.json)).
- Slot check: 72 distinct W and SW pointers in the kernel arguments of every variant, FlyDSL 72 distinct W/SW tensors (`slot_check` in chain1-4).
- Timing gate: relaxed coordinator gate, PASS in every run used here (`*-gate.txt`).

## Notes

- Bug found while writing the emitter: the accumulator zeroing lived in the generated PRELOOP that the emitter replaces (first builds nondeterministic, rel L2 0.04-4.6); the emitter now zeroes `acc0-11` itself.
- LDS: 10 stages x 12 KB + two 10 KB scale panels = 140 KB (one workgroup per CU, as `r6-sps`). LDS-DMA destinations above 64 KB work (M0 is not limited to 16 bits); ds_read offsets are 16-bit immediates, so stages above 32 KB use extra base registers.
- Launch-specific (as route512): 198 workgroups, WGM 6 / WGMXCC 8 in the kernel arguments, K = 5120, last token tile 32 rows (clipped by the activation SRD), beta 0, alpha read at run time, no bias/activation/scale vector. A generator version would emit the unrolled loop for exact-size solutions.
- FlyDSL's eager single-dispatch measurements (thread trace, PMC) understate its graph-replay time; compare FlyDSL with graph-replay timings or in-kernel timelines only.

## Artifacts

- [patches/](patches): `emit512.py` (loop emitter; options S, D, ORDER, WSPLIT, F/C, WP, W1AT, EPI, ALPHA1, BAR1, STNT), `build_chain.sh` (chain rows), `build1-7.sh` (sweeps), `tstamp.py` (timeline records, ours and FlyDSL), `rt.py` (runner: route512 launch bridge, FlyDSL on the same buffers, `--flyk` kernelName variants, slot check, `tstamp` mode), `in.sh`, `run.sh`, `timed.sh`, `gated.sh`, `idle.sh`, `gate.py`, `att.sh` (+ route512's `att_*.py`), `pmc.sh`/`pmc_sum.py`, `kt.sh`/`kt_sum.py`, `fly_dump.py`, `fly_abl.sh`, `fly_list*.txt`.
- Kernels: input route512 `r6-sps.s` (`646a8c7c…`, rebuilt by route512's build.py on the same branch); rows in [kernels/SHA256SUMS](kernels/SHA256SUMS); final `c5-nt.s` sha256 `d7c6cb9b…`.
- Remote: `round7/n512c` on the MI350X host (captures, raw ATT, counter and trace output).
