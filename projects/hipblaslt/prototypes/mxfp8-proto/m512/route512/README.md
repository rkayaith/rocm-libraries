# route512: why chain B trailed FlyDSL at M=1152 N=512 K=5120, and the fix

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`, MXFP8 (E4M3, UE8M0 32x32 weight / 1x32 activation scales), BF16 out. hipBLASLt descriptor m=1152 (A = weights), n=512 (B = tokens), k=5120. Chain B = FlyDSL's decomposition on hipBLASLt: TensileLite MT64x48x256 (64 weight rows x 48 tokens), 4 waves, no K split, 198 WGs (round5/tile48).

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, MI350X (gfx950), GPU 3, PCI `0000:78:00.0` (timing and profiling), GPU 7 `0000:f9:00.0` (captures, checks, dumps). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-route512`, image `sha256:df83b293…` (round7/env). hipBLASLt develop e20e1a01 TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), FlyDSL 0.4.0, AITER 78f41670, asmlab harness 62827327. GPU 3 idle (0 %, 283 MB, no processes) before and after every timed run ([idle/](results/idle)); 1000 W power cap: median 780–880 W, max 948 W, shader clock 2180–2200 MHz in every run (telemetry in each timing JSON); no throttling seen.

## Answer

On MI350X the 2.08 µs gap of chain B (R6) to FlyDSL was not the weight stream from memory. FlyDSL reads twice the bytes from beyond L2 at a higher latency. The gap came from three hipBLASLt-side costs:

1. **Start-up (−1.34 µs).** The generic TensileLite prologue runs about 3200 cycles (≈490 instructions: argument handling, WGM/XCC remap with f64 divisions, GSU/MultiGemm paths, SRD and offset setup) before the first global load. FlyDSL issues its first weight loads after about 1000 cycles. Issuing the first two weight K tiles at kernel entry saves 0.54 µs. Replacing the generic prologue with 124 lines of closed-form setup saves another 0.80 µs.
2. **Per-K-tile scale loads (−0.58 µs).** The generated kernel loads the weight and activation scales with two LDS-DMA `dwordx4` loads per wave per K tile, 40 per wave, most lanes out of range. They crowd the same LDS-DMA issue path as the activation loads. Loading the scales once per workgroup into LDS panels (FlyDSL's `scale_preload`) saves 0.58 µs. The reverse test agrees: FlyDSL with per-stage scales (`_sps`) is 1.19 µs slower than FlyDSL with preloaded scales.
3. **Epilogue and loop overhead (−0.36 µs).** Partial-line D stores (−0.16), post-loop path selection and store guards (−0.10), two redundant write-after-read barriers per K tile (−0.08) and dead loop SALU (−0.02).

With all of them, chain B runs **12.13 µs** against FlyDSL's 12.32–12.35 µs in the same process: **0.20 µs faster than FlyDSL** (R6 was 2.08 µs slower).

## Main table (one process per column, all rows paired; [final1.json](results/final1.json), [final2.json](results/final2.json))

Timer: asmlab graph replay with 72 rotating weight slots (405 MiB), 2 traversals, 5 warmups, 30 samples x 5 replays, forward and reverse passes (max order spread 0.15 %). Chain B kernels are launched with the kernarg of a fresh production `hipb_mm` capture, rewritten by argument name (round7/remeasure `launch_bridge.py`, copied with `kernel info0` = 1, see Notes). Every Δ is against the previous row in the same process.

| Row | µs (proc 1 / 2) | Δ µs | Change | Kind |
|---|---:|---:|---|---|
| R4 `t48-dl`, default mapping | 15.62 / 15.60 | | round5/tile48 | asm |
| R5 same code, WGM 6 / WGMXCC 8 | 14.49 / 14.50 | −1.13 / −1.10 | round5/tile48 (MI355X −1.14) | host parameter |
| R6 `t48-d2r3l`: 4-buffer DTV d2 + 3-stage B/scale ring | 14.41 / 14.43 | −0.08 / −0.08 | round5/tile48 (MI355X −0.06) | asm |
| + early weight DTV (`r6-early`) | 13.88 / 13.89 | −0.54 / −0.54 | DTV(0), DTV(1) at kernel entry, tile from the WG id | asm |
| + LDS-staged full-line D stores (`r6-ew`) | 13.72 / 13.72 | −0.16 / −0.16 | FlyDSL's epilogue: tile staged in LDS, 16-byte chunks of whole 128-byte lines | asm |
| + 2 of 4 barriers per K tile removed (`r6-ewb`) | 13.64 / 13.65 | −0.08 / −0.08 | write-after-read barriers redundant with a 3-stage ring | asm |
| + loop SALU trim (`r6-ewbs`) | 13.62 / 13.62 | −0.02 / −0.02 | dead A GR bookkeeping, merged ring counters | asm |
| + specialized prologue (`r6-sp`) | 12.81 / 12.82 | −0.80 / −0.81 | 1130-line generic prologue → 124 lines, register-for-register equal | asm |
| + straight to the lean store (`r6-spp`) | 12.71 / 12.72 | −0.10 / −0.10 | no tail-loop/GSU selection, no run-time store guards | asm |
| + scales preloaded once (`r6-sps`) | **12.13 / 12.13** | −0.58 / −0.58 | whole-K scale panels in LDS, per-tile scale loads removed, vmcnt recounted | asm |
| FlyDSL `t48x64x256_w1x4_nb5_sk1_bd2_xcd` (real call) | 12.32 / 12.33 | | | |
| FlyDSL, replay of its capture | 12.35 / 12.33 | | | |

R6 − FlyDSL: +2.09 / +2.10 µs (MI355X +1.79). `r6-sps` − FlyDSL: −0.19 / −0.20 µs. The same rows timed as separate pairs give the same Δs within 0.03 µs (`h5-*`, `ew-*`, `ewb-*`, `salu-*`, `sp-*`, `spp-*`, `sps-*` JSONs).

## Hypotheses (each a targeted change, paired A/B, 2 processes)

| Hypothesis | Test | Δ µs | Verdict |
|---|---|---:|---|
| The weight stream from memory (latency/bandwidth) limits chain B | rocprofv3 R6 vs FlyDSL: FlyDSL reads 51.8 MB beyond L2 vs 27.6 MB, at 935 vs 805 cycles mean EA read latency (TCP→TCC 532 vs 454), L2 hit 0.55 vs 0.77, same TLB misses (≈200) | — | rejected on MI350X |
| H5: the first weight loads are issued too late (after the generic prologue) | DTV(0), DTV(1) issued at kernel entry | −0.54 | confirmed |
| Generic prologue instruction count bounds the start once the weights go early | early B + scale loads of K tile 0 at entry too (`r6-ewbsb`) | +0.05 | confirmed indirectly: data is not the bound |
| Prologue length itself | specialized prologue (`r6-sp`) | −0.80 | confirmed |
| Partial-line D stores slow the wave end (s_endpgm waits 865 vs 262 cycles) | LDS-staged full-line stores | −0.16 | confirmed |
| Post-loop selection code and guards | direct branch to the lean store | −0.10 | confirmed (small) |
| H4: 4 barriers per K tile vs FlyDSL's 1 | drop the 2 WAR barriers | −0.08 | confirmed (small) |
| Loop SALU (1257 vs 660 SALU per wave) | remove 17 SALU per K tile | −0.02 | rejected as a cause |
| H3: per-tile scale LDS-DMA loads congest the load-issue path | preload whole-K scales once (`r6-sps`) | −0.58 | confirmed |
| H3 from FlyDSL's side | FlyDSL `_sps` (per-stage scales) vs default | +1.19 | confirmed |
| H7: activation ring depth (FlyDSL 5 stages, 4 tiles ahead; chain B 3 stages) | 4-stage ring on `r6-ewb` (`x-d2r4l-ewb`) and on the final kernel (`x-r4-sps`) | +0.39 / +0.39 | rejected for chain B |
| Ring depth from FlyDSL's side | FlyDSL `nb3` vs `nb5` | +1.67 | FlyDSL needs its depth; chain B does not |
| H1: XCD map | not needed: chain B passes FlyDSL with WGM 6 / WGMXCC 8 (FlyDSL's map streams every weight tile on every XCD, 2x the L2 misses) | — | not pursued |
| H2/H6: weight issue distance, SRD word3 | not needed after the above (same per-wave weight addresses and no cache bits in both) | — | not pursued |

Rows from [h5-1/2](results/h5-1.json), [ew-*](results/ew-1.json), [ewb-*](results/ewb-1.json), [salu-*](results/salu-1.json), [eb-*](results/eb-1.json), [sp-*](results/sp-1.json), [spp-*](results/spp-1.json), [sps-*](results/sps-1.json), [r4-*](results/r4-1.json), [xr4-*](results/xr4-1.json), [flyabl1/2](results/flyabl1.json).

## Counters (rocprofv3, GPU 3, eager launches over 72 slots, per-dispatch medians; [pmc/](results/pmc))

| Counter | R6 | `r6-sps` | FlyDSL |
|---|---:|---:|---:|
| EA read requests (128 B) / MB | 216.7k / 27.6 | 215.9k / 27.6 | 405.1k / 51.8 |
| mean EA read latency, cycles (`TCC_EA0_RDREQ_LEVEL / RDREQ`) | 805 | 791 | 935 |
| mean TCP→TCC read latency, cycles | 454 | 466 | 532 |
| L2 hit rate | 0.773 | 0.766 | 0.552 |
| LDS-DMA read wavefronts (per wave) | 99.8k (126) | 70.5k (89) | 54.6k (68) |
| all buffer read wavefronts (per wave) | 169.5k (214) | 140.2k (177) | 118.0k (148) |
| `TA_TA_BUSY` sum | 4.24M | 3.85M | 3.80M |
| UTCL1 in-flight-max stalls | 0.54M | 0.87M | 1.39M |

## Thread trace (ATT, warm dispatch 4, per-wave median cycles at 2.17 GHz; [att/](results/att))

| Kernel | start → first VMEM | → first MFMA | MFMA span | last MFMA → end | wave lifetime |
|---|---:|---:|---:|---:|---:|
| R6 | 3246 | 4332 | 20218 | 1770 | 29430 |
| `r6-sp` | 378 | 4278 | 19902 | 1506 | 26144 |
| `r6-sps` | 374 | 4526 | 18540 | 1284 | 24696 |
| FlyDSL | 1028 | 3890 | 19130 | 790 | 24730 |

R6's start segment is the generic prologue: about 3000 cycles spread over ≈490 instructions, with no single long stall ([segments.txt](results/att/R6/segments.txt), [when.txt](results/att/R6/when.txt)). After the fix, chain B reaches its first MFMA as early as FlyDSL and runs the K loop 590 cycles faster. It still ends 490 cycles later, in the lean store's acc reads and LDS staging. In R6 the waves stalled issuing LDS-DMA loads (4800 cycles per wave) and at barriers (4010). In `r6-sps` the LDS-DMA issue stall drops to 3593 (FlyDSL 3965).

## Why round 5 read it as "weight streaming"

The round-5 hot-weight diagnostic (MT64x64: weights re-read from one K slice, 11.36 µs) removes weight latency at the start as well as in the loop. It therefore shortens the first-data wait that sits behind the long prologue, and it cannot separate start-up latency from load-issue throughput. The MI355X ATT attributed 2.1 µs to the MFMA span of R4, a kernel without the XCD map or ring. On MI350X the R6 span is only 0.5 µs longer than FlyDSL's, and the start and post segments make up the rest.

## Validation

- Every chain and variant row passes the strict probe (rel L2 1.66e-3, every element within bound, all slots) and 20-launch bitwise determinism, and is bitwise-equal to the production capture (`out_sha256 5899032e…`, same as round 5: no split, same K order). See [chk-*.json](results) and the `check` sections of every timing JSON.
- Negative controls fail: with weight scales shifted by one byte, every new row (`r6-early` … `r6-sps`) and R4–R6 give rel L2 1.19 ([neg-new.json](results/neg-new.json), [neg-base.json](results/neg-base.json)).
- The lean store writes D: `diag-nostore` (s_endpgm before its first store) fails, rel L2 1.0 ([diag-nostore.json](results/diag-nostore.json)).
- Specialized prologue: register dumps at PRELOOP start (`patch_dump.py`, all 792 waves) of the generic and specialized prologues agree on every live-in SGPR (54; addresses compared relative to their kernarg bases) and VGPR (v0, v4, v6, v7, v8, v10, v12, v13, v15, v16, v90, v184). Live-in sets come from `live.py`. v1/v2 (tail-loop A loads) and v3/v5 (dead A LR offsets) are not reproduced.
- Scale preload: all `vmcnt` counts after PRELOOP are recomputed by `vmsim.py`, a dynamic simulation of the PRELOOP/loop/NGLL/NLL control flow for loop counts 15–24 (steady-state waits 20 → 16, 19 → 16, NGLL 16 → 12). It reproduces every original count when nothing is removed.

## Notes

- **Launch-specific.** `patch_early`, `patch_earlyb`, `patch_spro` and `patch_post` hard-code this launch: 198 WGs, kernarg WGM word 0x80006 (WGM 6, WGMXCC 8), K = 5120 (scale lane offsets), last token tile 10 (32 rows), beta 0, no bias, scale vectors or activation, ArgType 0, kernarg preload entry. Any other launch fails the strict check. A generator-level version would emit the early weight loads, a compact prologue and the scale preload for exact-size or constant-argument solutions.
- **`launch_bridge` and GSU.** The production capture is MT64x64x256 StreamK with `kernel info0` (GSU | StaggerU << 16) = 0. With 0, the non-StreamK chain B kernels take their GSU != 1 paths, which skip the epilogue argument loads. `t48-fix` then faulted ("write access to a read-only page"). This runner passes `kernel info0` = 1 (`RT_INFO0`), as hipBLASLt does for these solutions. This was reported to the coordinator because round7/remeasure's tile48 rows pass 0.
- FlyDSL variants (`_sps`, `nb3`) are captured with the DSv4.1 tuned CSV with only the T=512 row's kernelName replaced (`patches/fly_abl.sh`, round7/n2048 method). For this the task copy of `asmlab/scripts/env.sh` line 14 takes `ASMLAB_FLY_CSV`, identical to round7/n2048's copy.
- `kernels/dump-e.s` and `kernels/dump-eb.s` are superseded scratch dumps, not produced by the builder and not used for any result.

## Artifacts

- [build.py](build.py) regenerates every timed, rejected and diagnostic kernel from tile48's `t48-gen.s` through tile48's builder. The hashes in [kernel-hashes.txt](results/kernel-hashes.txt) match every `.s` used here. Final kernel `r6-sps.s` sha256 `646a8c7cbf71d551…`.
- Patches ([patches/](patches)), in chain order: `patch_early.py`, `patch_wide48.py`, `patch_bar.py`, `patch_salu.py`, `patch_spro.py`, `patch_post.py`, `patch_spre.py` (with `vmsim.py`). Rejected: `patch_earlyb.py`. Diagnostics: `patch_dump.py`, `diag_nostore.py`.
- Runner: `rt.py` (close512 `chain_replay.py` with launch bridging, FlyDSL capture replay, dump and telemetry), `run.sh`, `in.sh`, `timed.sh`, `idle.sh`, `pmc.sh` / `pmc_sum.py`, `att.sh` with round7/n2048's `att_summary.py` / `att_timeline.py`, `att_seg.py`, `att_when.py`, `live.py`, `fly_abl.sh`, `kword.py`, `dbg_bridge.py`. `launch_bridge.py` is round7/remeasure's (sha256 `b08b2385…`).
- Remote: `/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/route512` (captures `results/cap/{hipbmm,flydsl,fly-*}`, raw ATT and counter output).
