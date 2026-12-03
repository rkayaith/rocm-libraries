# s4096b: M=4096 N=32 K=1280 beats FlyDSL's best MI350X config by 0.28 µs

PyTorch `Y[32,4096] = X[32,1280] @ W[4096,1280].T` (T=32, H1=1280, H2=4096), MXFP8 (E4M3, UE8M0 1×32 activation scales, 32×32 weight scales), BF16 out. hipBLASLt descriptor dimensions: M = H2 = 4096 (A = weights), N = T = 32, K = H1 = 1280. Tile names below give weight rows × tokens.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs), timing on physical GPU 6 (PCI `0000:e8:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-s4096b` (round7 env image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, asmlab `62827327` with the round-6 shape-configurable fixture.

## Result

| Kernel | µs, median of 3 repeated paired runs (per run) |
|---|---:|
| Round-7 chain final (`d3lfehrab`, 128 two-wave workgroups) | 3.861 (3.870, 3.861, 3.856) |
| **Final (`c8_fin`, 256 one-wave workgroups)** | **3.285** (3.288, 3.285, 3.285) |
| FlyDSL best config on MI350X, `t32x16x256_w1x1_nb6_sk1_bd3_nt_sps` | 3.570 (3.575, 3.569, 3.570) |
| FlyDSL tuned config (production call), `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` | 3.667 (3.674, 3.667, 3.664) |

Final − FlyDSL best: −0.284 µs (−0.286 to −0.284). Final − FlyDSL tuned: −0.382 µs (−0.385 to −0.378). Δ values are medians (ranges) of the per-run paired differences ([final-r1](results/runs/final-r1.json), [final-r2](results/runs/final-r2.json), [final-r3](results/runs/final-r3.json); summary by [chainsum.py](patches/chainsum.py)).

All kernels after the round-7 row are hand-patched assembly produced by one emitter, [patches/fast.py](patches/fast.py), from round 7's `w2/d3.s` (the generated 2-wave kernel `w2n4.s` with round 7's preshuffle-to-registers schedule behind the generic prologue); [patches/chain.sh](patches/chain.sh) builds every row, ablation, control and diagnostic (hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)).

Timer: asmlab graph replay through the m32b paired harness ([patches/paired.py](patches/paired.py)): 80 rotating weight slots (400 MiB), two traversals, five warm-ups, 30 samples × 5 replays, forward and reverse passes, median of pass medians (max forward/reverse spread 0.71%). Every variant replays the round-7 `hipb_mm` capture of the 2-wave kernel (`w2n4`) and shares one X/SX allocation and the same preshuffled W slots; rows marked `pc` bind the compact SW slots FlyDSL reads. FlyDSL tuned is the real AITER call and FlyDSL best is the same call with `kernel_name`, both on exactly the same X, preshuffled W and compact SW buffers. The 1-wave launches use block 64, grid 256 and kernel arguments `numWG = skGrid = skTiles = 256` (what an MT16x32 solution would pass); everything else is the captured launch.

## Chain

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| Round-7 chain final: FlyDSL `w1x2` decomposition, `preshuffle-to-registers` 3 tiles ahead, 5-stage `lds-ring`, `lean-epilogue`, `specialized-prologue`, `lds-read-prefetch`, `prologue-trim` | hand-patched assembly | 3.861 | |
| Same schedule re-emitted by `fast.py` as a fast path at the kernel-argument-preload entry (code offset 0x100), weight tiles right after the kernel-argument wait as in round 7 (`c1_reemit`; the base of the new emitter, not an optimization) | hand-patched assembly | 3.884 | +0.022 (+0.019 to +0.025) |
| + [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): the first 3 weight K tiles issued from the preloaded weight address before the kernel-argument wait | hand-patched assembly | 3.760 | −0.123 (−0.126 to −0.122) |
| + [`all-cu-tile`](#all-cu-tile) (new name): FlyDSL's best MI350X config `t32x16x256_w1x1`, 256 workgroups of one wave, 16 weight rows × 32 tokens each | hand-patched assembly | 3.682 | −0.078 (−0.080 to −0.077) |
| + [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor, one 40-byte LDS panel per workgroup | hand-patched assembly | 3.671 | −0.011 (−0.016 to −0.011) |
| + [`scale-preload`](#scale-preload): whole-K token-scale panel (1280 B) in two LDS-DMA loads instead of one per K tile | hand-patched assembly | 3.655 | −0.017 (−0.019 to −0.010) |
| + [`cached-output-stores`](#cached-output-stores) (new name): BF16 output stored without `nt` | hand-patched assembly | 3.437 | −0.218 (−0.219 to −0.216) |
| + [`epilogue-trim`](#epilogue-trim) (new name): alpha = 1 launch guard (no multiply, no `+0.0`), accumulators in VGPRs, no extra wait states | hand-patched assembly | 3.385 | −0.052 (−0.053 to −0.052) |
| + [`prefetch-lookahead`](#prefetch-lookahead): weight K tiles 3 and 4 issued in the prologue, each just before the activation tile of the same index | hand-patched assembly | **3.285** | −0.098 (−0.100 to −0.098) |
| FlyDSL best `t32x16x256_w1x1_nb6_sk1_bd3_nt_sps` (same buffers) | AITER `78f41670` | 3.570 | |
| FlyDSL tuned `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` (same buffers) | AITER `78f41670` | 3.667 | |

Every row is bitwise equal to the production `hipb_mm` output (`c3443f7d6b373bbe`).

### Leave-one-out at the final kernel (same three runs)

| Final kernel without | µs | Δ vs final µs |
|---|---:|---:|
| `cached-output-stores` (output stores `nt`) | 3.512 | +0.227 (+0.224 to +0.227) |
| `all-cu-tile` (128 two-wave workgroups, same schedule otherwise) | 3.743 | +0.457 (+0.451 to +0.458) |
| `kernarg-preload-loads` (3 weight tiles right after the kernel-argument wait) | 3.506 | +0.221 (+0.218 to +0.221) |
| `AIHPBLAS-5999-compact-scales` | 3.300 | +0.015 (+0.011 to +0.016) |
| `scale-preload` | 3.296 | +0.011 (+0.007 to +0.011) |
| `epilogue-trim` | 3.340 | +0.055 (+0.053 to +0.055) |
| `prefetch-lookahead` (row 8 → row 7) | 3.385 | +0.098 (+0.098 to +0.100) |

## FlyDSL configs on MI350X

FlyDSL's tuned row for this shape (`dsv41` CSV, `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`) is not its fastest kernel on MI350X. Ablation on FlyDSL's own fixture, graph timer, gate PASS ([flyabl1.json](results/runs/flyabl1.json), [patches/fly_abl.py](patches/fly_abl.py)):

| FlyDSL kernelName (prefix `flydsl_bmm_mxfp8_mfma_`) | µs |
|---|---:|
| `t32x16x256_w1x1_nb6_sk1_bd3_nt_sps` | **3.570** |
| `t32x16x256_w1x1_nb6_sk1_bd3_nt` (scale preload) | 3.609 |
| `t32x16x256_w1x1_nb6_sk1_bd2_nt_sps` | 3.617 |
| `t32x16x256_w2x1_nb6_sk1_bd3_nt_sps` | 3.633 |
| tuned `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` (production call: 3.670) | 3.670 |
| `t32x32x256_w1x2_nb6_sk1_bd2_nt_sps` / `nb5` / `nb4` | 3.702 / 3.722 / 3.926 |
| `t32x16x128_w1x1_nb10_sk1_bd4_nt_sps` | 3.766 |
| `t32x32x256_w1x2_nb6_sk1_bd3_nt_xcd_sps` / without `nt` / with scale preload | 3.785 / 3.798 / 3.830 |
| `t32x32x256_w1x2_nb6_sk1_bd4_nt_sps` / `bd5` / no `bd` | 3.878 / 3.974 / 3.952 |
| `t32x32x256_w2x2_nb6_sk1_nt_sps`, `t32x32x128_w1x2_nb8_sk1_bd3_nt_sps` | 3.966, 3.972 |
| `t32x32x256_w2x1_…`, `t16x32x256_w1x2_…`, `t32x32x128_w1x2_nb8_sk1_xcd_sps`, `t32x64x256_w1x4_…` | 4.134, 4.142, 4.265, 4.326 |

The best config was then timed on the paired buffers in every run (3.562–3.576 µs).

## Steps

### `kernarg-preload-loads`

Beyond FlyDSL (m32b's step): FlyDSL's first instructions load its kernel arguments and wait for them (`s_load_dwordx8 …; s_waitcnt lgkmcnt(0)`, ISA lines 2–10 of `t32x16x256_w1x1`). The generated hipBLASLt kernel preloads 11 dwords of kernel arguments into SGPRs (sizes and the weight address `s[10:11]`), so the fast path at the preload entry checks the preloaded arguments (one GEMM, M=4096, N=32, batch 1, K=1280, WGM word, workgroup count), builds a bounded weight buffer descriptor (records ≤ M·K from the workgroup's first row) and issues the first 3 weight K tiles before the `s_waitcnt` for the remaining kernel arguments. Late guards (strides, beta, K iterations, grid, epilogue pointers, alpha, activation type) follow the wait; a failing guard runs the generic code (2-wave expanded-scale builds) or traps (builds without a generic path). In-kernel timestamps put the kernel-argument wait at ~320 ns after wave start, while the weight requests leave at the first instructions.

The preload itself costs launch latency: empty kernels (`s_endpgm` at the entry) measured 1.719 µs without preload and 1.771 / 1.789 / 1.808 / 1.826 / 1.840 µs with 1 / 4 / 8 / 11 / 14 preloaded dwords (FlyDSL's kernel with an added preload, [t3](results/runs/t3.json), [t4](results/runs/t4.json)); our kernel's descriptor without preload measured the same as FlyDSL's (1.705–1.712 µs). The loads it enables are worth more: the same 1-wave kernel without preload, loading all kernel arguments first, measured 3.868 vs 3.680 µs ([t5](results/runs/t5.json)).

### `all-cu-tile`

New name. Goal: use all 256 CUs. FlyDSL's fastest MI350X config `t32x16x256_w1x1` launches 256 workgroups of one wave (grid (1, 256, 1)), each wave 16 weight rows × 32 tokens; its tuned `t32x32x256_w1x2` launches 128 workgroups of two waves that share the activation tile through LDS. Here each workgroup is one wave of the 2-wave hipBLASLt kernel: it computes the 16-row half `wg % 2` of 32-row tile `wg / 2` (same weight lane offsets, LDS read offsets and wave scale byte as that wave), and issues both waves' activation DTL loads itself (the generated per-lane offset formulas for wave roles 0 and 1), so no `s_barrier` remains. Workgroups that fail the guards trap: the generic 2-wave code cannot run on a 64-thread launch. Production needs a generated MT16x32 1-wave kernel; TensileLite rejects it (`UseSubtileImpl=1 with MX datatype requires even MIWaveTile`), and the round-5 waves lift only allows `MIWaveTile` 1 when an even number of waves share a 32-row scale group, so the generator also needs the half-scale-group byte selection used here.

At the final kernel, two waves per workgroup cost +0.457 µs. Each 1-wave workgroup reads the whole 40 KB activation tile (10 MB of L2 reads per call instead of 5 MB), but the weight stream per CU halves.

### `AIHPBLAS-5999-compact-scales`

The expanded weight-scale layout (aiter `shuffle_scale`, chunk (group, K tile) byte = 64·kb_lo + 4·r_lo + 2·kb_hi + r_hi, derived from the source and confirmed on probe data by [patches/scale_map.py](patches/scale_map.py)) puts 1280 bytes per 32-row group in HBM; with 32×32 blocks every row of a group carries the same bytes. The final kernel reads the compact `SW[M/32, K/32]` tensor FlyDSL reads: one dword LDS-DMA load (10 lanes, 40 bytes) per workgroup, and per K tile one unaligned `ds_read_b64` at `8t + lane/16`, whose bytes 0 and 4 are the two K halves' scales (MFMA `op_sel` byte 0 of each dword). FlyDSL reads the same tensor with `ds_read_u8` per MFMA. Before this step our kernel read ~290 KB more from DRAM per call than FlyDSL (2240 more 128-byte requests, [pmc](results/pmc)), consistent with each 32-row group's 1280 expanded bytes being fetched by both workgroups that share it, which sit on different XCDs. Small Δ (−0.011 µs): the scale loads were not on the critical path.

### `scale-preload`

FlyDSL's default `scale_preload`: each workgroup loads its whole-K scale panel once. Here the token scales (1280 B for 32 tokens) go to LDS in two `dwordx4` LDS-DMA loads at the start (64 lanes + 16 lanes) instead of one load per K tile, and each K tile reads `ds_read_b32` at `256t + 4·lane`. With both panels each 1-wave workgroup issues 63 VMEM instructions in total (20 weight, 40 activation, 3 panel), which fits the 6-bit `vmcnt`. FlyDSL's fastest config uses per-stage scales (`_sps`); its scale-preload variant is 0.04 µs slower there. Δ −0.017 µs.

### `cached-output-stores`

New name. The generated kernel stores D with `nt` (`NonTemporalD` 4), and every round-6/7 lean store kept it. FlyDSL stores without `nt` (`buffer_store_dwordx4 v[6:9], v0, s[0:3], 0 offen`). Plain stores: −0.218 µs; adding `nt` to FlyDSL's best kernel (assembly replay): +0.052 µs ([t7](results/runs/t7.json)). In-kernel timestamps in graph replay ([ts3](results/ts/ts3.json)) show where it goes: the time from the last wave's end (after its stores are acknowledged) to the next kernel's first wave start grows from 1090 to 1360 ns for our kernel and from 1080 to 1360 ns for FlyDSL's with `nt`; the kernel bodies do not grow. Weight loads still use `nt` (removing it costs +0.33 µs) and activation loads must not (`nt` on them costs +0.63 µs: the 40 KB activation tile is read by all 256 workgroups from L2).

### `epilogue-trim`

New name, three FlyDSL-equivalent removals after the last MFMA: alpha = 1.0 joins the launch guards (`hipb_mm` passes 1.0; the generic code handles other values) so the store skips the alpha multiply and the `+0.0`, −0.020 µs; accumulators in VGPRs with the first MFMAs taking C = 0 (FlyDSL `v_mfma … v[6:9], …, 0`), −0.007; one `s_nop 7` + `s_nop 3` before the conversion instead of round 7's three `s_nop`s, −0.020 ([t8](results/runs/t8.json), [t9](results/runs/t9.json), [t11](results/runs/t11.json)). The output stays bitwise equal to production.

### `prefetch-lookahead`

FlyDSL (`bd3`) and the round-7 chain request weight tile t+3 at the wait for tile t, so tiles 3 and 4 leave only when tiles 0 and 1 have landed. `vmcnt` retires in issue order, so a weight tile issued before an activation tile makes that activation tile's wait include it. The final order is: weight tiles 0–2 before the kernel-argument wait; after it, scale panels, activation tiles 0, 1, 2, weight tile 3, activation tile 3, weight tile 4, activation tile 4. Each K tile's wait then covers exactly its own data and everything is requested in the prologue. This goes beyond FlyDSL. Orders measured at the same kernel, paired ([t13](results/runs/t13.json)–[t16](results/runs/t16.json)):

| Order after the kernel-argument wait (weight tiles 0–2 before it) | µs |
|---|---:|
| round 7 / FlyDSL: P B0 B1 B2 B3 B4, A3 at tile 0's wait, A4 at tile 1's | 3.381–3.386 |
| **P B0 B1 B2 A3 B3 A4 B4** (final) | **3.284–3.286** |
| B0 P B1 B2 A3 B3 A4 B4 | 3.284 |
| P B0 B1 B2 B3 A3 A4 B4 / P B0 B1 B2 B3 A3 B4 A4 | 3.315 / 3.315 |
| P B0 B1 B2 A3 A4 B3 B4 | 3.330 |
| P B0 B1 A3 B2 B3 A4 B4 / P B0 B1 A3 B2 A4 B3 B4 | 3.338 / 3.349 |
| B0 P B1 A3 B2 A4 B3 B4 / B0 B1 B2 P A3 B3 A4 B4 | 3.348 / 3.346 |
| P B0 A3 B1 B2 A4 B3 B4 / P B0 A3 B1 A4 B2 B3 B4 | 3.359 / 3.418 |
| B0 P B1 B2 B3 B4, A3 and A4 in the loop | 3.379 |
| weight tiles 0–1 before the wait, then P B0 B1 B2 A2 B3 A3 A4 B4 / P B0 B1 A2 B2 A3 B3 A4 B4 | 3.342 / 3.398 |
| P A3 A4 B0 … B4 | 3.432 |
| weight tiles 0–3 before the wait, then P B0 B1 B2 B3 A4 B4 | 3.384 |
| P B0 A3 B1 B2 B3 B4, A4 at tile 0's wait | 3.394 |
| P B0 B1 A3 B2 B3 B4, A4 at tile 0's wait / … B4 A4 | 3.505 / 3.505 |

(A = weight K tile, B = activation K tile, P = scale panels.)

## What is left

In-kernel timestamps (`s_memrealtime` at the first instruction and after the output stores are acknowledged, plus phase stamps; [patches/tstamp_asm.py](patches/tstamp_asm.py), `paired.py --mode tstamp --graph`: 84 launches captured in one CUDA graph, per-workgroup records decoded from the output; wrong output by design). Medians over 80 graph launches, ns ([ts6](results/ts/ts6.json)):

| | Final | FlyDSL best (assembly replay) |
|---|---:|---:|
| first → last workgroup start | 160 | 160 |
| wave lifetime median / p90 / max | 2040 / 2120 / 2240 | 2240 / 2400 / 2560 |
| first wave start → last wave end | 2320 | 2630 |
| last wave end → next kernel's first wave start | 1120 | 1080 |
| first wave start → next kernel's first wave start | 3440 | 3710 |

Final kernel, median wave, ns after its start: kernel arguments in at 320; weight tile 0 landed at 1000; all of K tile 0 (activations and scale panels) at 1040; K tile 4 at 1680; last MFMA (plus wait states) at 1840; stores acknowledged at 2040.

Load-removal diagnostics at the final kernel (wrong output, paired in the final runs):

| Diagnostic | µs | Δ vs final µs |
|---|---:|---:|
| no weight or activation/scale loads (launch, kernel-argument wait, 20 MFMAs, store, next launch) | 2.372 | −0.916 |
| no weight loads | 2.706 | −0.579 |
| no activation/scale loads | 3.084 | −0.203 |

So of the final 3.285 µs, 2.37 µs remains with no data movement (about 1.1 µs of it between kernels), the weight stream adds 0.72 µs (5.2 MB from HBM, ~0.95 µs from first to last weight data in the timestamps), and the activation traffic adds 0.20 µs on top of it (10 MB of L2→CU reads competing at the texture-address units, 40 KB per CU). The MFMA chain after the last data (160 ns) and the store acknowledgement (200 ns) are fixed latencies. Remaining candidates and why they are low value:

- Activations: the only reduction is fewer bytes per CU, which is the 2-wave tile (+0.457 µs at the final). Issuing activation tiles before the early weight tiles (14-dword preload exposes the activation address at entry) costs +0.139 to +0.199 µs; activation tile 0 before the wait with the early weights first ±0.00, tiles 0–1 +0.046 ([t10](results/runs/t10.json)).
- Weight stream: cache-policy variants on the weight loads (`nt sc0`, `nt sc1`, `sc0 sc1 nt`) ±0.004 µs; more weight tiles before the kernel-argument wait +0.07 to +0.10 µs (they delay the activation tiles in the in-order `vmcnt`).
- Launch: the kernel-argument preload costs ~0.1 µs of launch latency in empty kernels but the loads it enables are worth 0.22 µs; 10 instead of 11 preloaded dwords would save ~0.006 µs.
- Tail: 200 ns of store acknowledgement and 160 ns of last-tile MFMAs; an LDS-staged 16-byte store (FlyDSL `store_tile`) costs +0.037 µs here (one wave, a 32-byte token row is already written by one instruction).
- Thread trace (rocprofv3 ATT, [att](results/att)) agrees on the instruction mix (final: 805 cycles waiting `lgkmcnt`, 796 issuing LDS-DMA loads, 237 waiting `vmcnt` per wave) but staggers wave starts over ~16k cycles, so it under-states contention; the timestamps above come from the graph-replay launches themselves.

## Tried, not kept (paired, µs)

| Idea | At | Δ |
|---|---|---:|
| LDS-staged output, one 16-byte store per lane (FlyDSL `store_tile`) | after epilogue trim parts | +0.037 |
| Weight loads without `nt` | same | +0.332 |
| Activation LDS-DMA loads with `nt` / with `sc1` | same | +0.627 / +0.004 |
| Weight load policy `nt sc1`, `sc0 sc1 nt`, `nt sc0` | same | +0.002 to +0.004 |
| Weight lookahead 2 / 4 / 5 (all before the wait) tiles vs 3 (round-7 order) | after cached-output-stores | +0.296 / +0.003 / +0.074 |
| 2 instead of 3 weight tiles before the kernel-argument wait | same | +0.037 |
| Weight tile t+3 issued before vs after tile t's wait | same | −0.001 |
| 14-dword kernel-argument preload (activation address at entry), alone / + activation tile 0 / tiles 0–1 before the wait / activations ahead of the early weights | after epilogue trim (alpha guard) | +0.003 / −0.004 / +0.046 / +0.139, +0.199 |
| No kernel-argument preload (all kernel arguments loaded and waited for at entry) | 1-wave, expanded scales, `nt` stores | +0.188 |
| Two waves per workgroup with plain stores (before `prefetch-lookahead`) | after cached-output-stores | +0.249 |

## Validation

Per round5/README, on GPU 7 ([checks/chk2.json](results/checks/chk2.json)) and again in every timed run on all 80 slots: every chain row, ablation and both FlyDSL calls pass the strict FP32 probe (relative L2 0.00166, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)), are bitwise deterministic over 20 launches, and are bitwise equal to the production `hipb_mm` output (`c3443f7d6b373bbe`); the wrong-weight-scale control (scales rolled by one byte) fails for every row (relative L2 0.84 expanded, 1.18 compact). Controls on the final kernel: rotated accumulators fail (relative L2 1.41), a poisoned store fails (NaN), and the strict build (any guard failure traps) passes, so the fast path ran for all 256 workgroups. The forced-fallback build of the 2-wave expanded-scale kernel (`n_w2_F`: early weight loads issued, then every launch guard fails into the generic code) passes. Builds that use compact scales or the 1-wave launch have no generic path and trap on a guard failure.

## Timing gate

GPU 6 at 0% GFX activity and 283 MB (297,766,912 B) VRAM before and after every run; `amd-smi process` sampled every 2 s during each run, with foreign VRAM 0 and foreign GFX time growth 0 in every run (idle foreign KFD contexts 0–2; [idle](results/idle)). FlyDSL tuned 3.664–3.674 µs across all runs (max step between runs 0.3%). Power 557–570 W median in the chain runs (1000 W cap), shader clock median 2188–2193 MHz.

## Files

- [patches/fast.py](patches/fast.py): fast-path emitter (all options documented in its docstring); [patches/chain.sh](patches/chain.sh): chain rows, ablations, controls, diagnostics; input `k/w2/d3.s` = round 7's `d3` (`6b76fa41…`; rebuilt by the round-6/7 `chain.py` on `rkayaith/mxfp8-proto` `e0593049` except for one unreferenced label).
- Harness: [patches/paired.py](patches/paired.py) (m32b's, plus `expect_fail` negatives, `fly_names` FlyDSL configs on the same buffers, `tstamp` mode), [patches/mk.py](patches/mk.py) (manifests; flags `w1`, `fly`, `neg`, `diag`), [patches/launch_bridge.py](patches/launch_bridge.py) (FlyDSL kernels with unnamed arguments), [patches/timed.sh](patches/timed.sh), [patches/gate.py](patches/gate.py), [patches/idle.sh](patches/idle.sh), [patches/gated.sh](patches/gated.sh).
- Diagnostics: [patches/diag_empty.py](patches/diag_empty.py) (empty kernels, preload lengths), [patches/tstamp_asm.py](patches/tstamp_asm.py), [patches/fly_abl.py](patches/fly_abl.py), [patches/fly_dump.py](patches/fly_dump.py) (FlyDSL ISA via `FLYDSL_DUMP_IR`), [patches/scale_map.py](patches/scale_map.py), [patches/att.sh](patches/att.sh), [patches/pmc.sh](patches/pmc.sh), [patches/chainsum.py](patches/chainsum.py).
- Results: [results/runs](results/runs) (timing JSONs: base1, flyabl1, t1–t17, chain-r1–3, final-r1–3), [results/ts](results/ts), [results/checks](results/checks), [results/att](results/att), [results/pmc](results/pmc), [results/flyasm](results/flyasm) (FlyDSL `t32x16x256_w1x1` ISA dumped with `FLYDSL_DUMP_IR`, and its `nt`-store and empty variants).
