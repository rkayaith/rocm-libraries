# n2048: M=1152 N=2048 K=5120 case study (MI350X)

PyTorch `Y[2048,1152] = X[2048,5120] @ W[1152,5120].T` (T=2048, H1=5120, H2=1152), MXFP8 (E4M3, UE8M0 scales), BF16 output. hipBLASLt descriptor dimensions: M=1152 (A = weight), N=2048 (B = activations), K=5120. Kernel names are `MT<M tile>x<N tile>x<DepthU>`; FlyDSL's `t96x128` is 96 tokens × 128 weight rows, i.e. hipBLASLt MT128x96.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing/ATT on physical GPU 6 (PCI `0000:e8:00.0`, logical GPU 0 in the task container), development on shared GPU 7. GPU 6 idle before every timed run (0%, 297,766,912 B, no KFD PIDs; `results/mi350x/idle-*.txt`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-n2048` (round7 env image `sha256:df83b293…`), stopped after the run.

Timer: asmlab graph replay (72 rotating weight slots ≥ 400 MiB, 2 traversals, 5 warmups, 30×5 replays, forward/reverse passes, median of pass medians), `patches/chain_replay.py` (round5/tile48's layout fixture): every row shares X/SX and the rotating W/SW slots in one process; `P` rows get AITER `shuffle_weight(W, (16, 16))` copies of the same weights; FlyDSL is the real AITER call in the same process.

## Chain (one process, [final1.json](results/final1.json); second process [final2.json](results/final2.json) in brackets)

| Kernel | Kind | µs | Δ µs |
|---|---|---:|---:|
| hipbmm default: MT96x128x128, 4 waves (WaveGroup [1,4]), PGR2, StreamK grid 192, no K split (Origami sol 321, captured shipped code) | shipped library | 28.91 [28.94] | |
| `tuned-kernels`: MT128x96x256, 4 waves (MIWaveTile [2,6], WaveGroup [4,1]: each wave owns 32 weight rows, as FlyDSL's `w1x4`), PGR2, grid 198 | TensileLite, existing parameters | 25.71 [25.69] | −3.20 |
| + `preshuffle-to-registers`: COL16_4R16 weights straight to registers, 2 register buffers, iteration j+1 loaded during j (FlyDSL `bd2`) | hand-patched assembly | 25.11 [25.10] | −0.60 |
| + `load-spread` (new): each partition's global loads placed one after each MFMA instead of back to back | hand-patched assembly | 24.96 [24.96] | −0.15 |
| + `lean-epilogue`: guarded full-tile BF16 store straight from the accumulators | hand-patched assembly | 25.00 [24.99] | +0.04 |
| + `wide-output-store`: `v_permlane16_swap` pairs the wave's two 16-row subtiles, 6 × 16-byte stores per lane instead of 12 × 8-byte | hand-patched assembly | **24.31 [24.28]** | −0.69 |
| FlyDSL `t96x128x256_w1x4_nb3_sk1_bd2_xcd` (real call) | | 23.50 [23.44] | |

Final gap 0.81 [0.84] µs = 3.5% of FlyDSL, inside the 5% stop for long kernels. Max forward/reverse order spread 0.10% [0.96%]. hipbmm default vs FlyDSL on MI355X (round6 run, GPU 6 of the old host): 27.82 vs 22.13 µs (gap 5.69); here 28.91 vs 23.50 (5.41 in this process, 5.70 in the first baseline process [base1.json](results/base1.json)). No ranking flip.

Chain A, the production decomposition, same processes:

| Kernel | Kind | µs | Δ µs |
|---|---|---:|---:|
| hipbmm default (above) | shipped library | 28.91 [28.94] | |
| Same kernel regenerated from [cfg/prod.yaml](cfg/prod.yaml) (bitwise-equal output, 28.99 vs 28.99 in [wgm1.json](results/wgm1.json)) + `xcd-grouping` host parameter: kernarg WGM 4 → 8 (Origami already sets WGMXCC 8) | TensileLite + host parameter | 28.48 [28.48] | −0.43 |
| + scale loads moved ahead of the A/B loads (prerequisite of the ring: otherwise the scale wait forces the youngest A/B loads) | hand-patched assembly | 28.18 [28.14] | −0.30 |
| + `lds-ring`: 3 LDS stages, 3 tiles ahead | hand-patched assembly | 26.99 [26.97] | −1.19 |
| + `lean-epilogue` | hand-patched assembly | 26.95 [26.94] | −0.04 |

Chain A ends 2.6 µs slower than chain B: with both operands staged through LDS, each wave issues 327 LDS-DMA loads that stall about 10.5k cycles per wave at issue (ATT `r33l`: 25% of wave time); chain B moves the weights to registers (160 LDS-DMA loads per wave).

Validation: every row passes the strict probe (rel L2 1.66e-3, per-element bound), 20-launch bitwise determinism and is bitwise equal to its capture output (chain B rows equal FlyDSL's output bitwise); wrong-scale controls fail for every row (rel L2 1.22, [final-negative.json](results/final-negative.json)); layout controls fail (`b-dtvil`: weight row groups w, w+4 instead of 2w, 2w+1, rel L2 1.22; `r33lil`: wrong store columns, rel L2 1.23). All timed `.s` are rebuilt byte for byte by [patches/build.py](patches/build.py) from the two generated kernels ([kernel-hashes.txt](results/kernel-hashes.txt)).

## What FlyDSL does and which steps carry over

FlyDSL ablations, captured with edited tuned-CSV rows and timed in one process ([flyabl1.json](results/flyabl1.json), [wgm1.json](results/wgm1.json)); µs:

| FlyDSL config | µs | Reading |
|---|---:|---|
| `t96x128x256_w1x4_nb3_sk1_bd2_xcd` (tuned) | 23.41 | |
| no `_xcd` | 23.73 | XCD-aware tile order worth 0.3 |
| `bd1` (weights to registers, no register prefetch) | 25.47 | register prefetch worth 2.1 |
| `nb2_bd1` | 26.61 | third activation stage worth 1.1 |
| `nb2`, weights through LDS (no `bd`; `nb3` without `bd` overflows LDS) | 31.42 | weights through LDS cost 8 |
| `nb4_bd2_xcd` | 23.43 | deeper ring: no gain |
| `t96x128x128` (DU128) `nb3_bd2_xcd` / no `bd`, no `xcd` | 25.49 / 27.26 | DepthU 256 worth 2.1 |
| hipBLASLt orientation `t128x96x128_w4x1` (both operands through LDS) `nb2` / `nb3` / `nb3_xcd` / `nb4` | 38.87 / 24.51 / 24.73 / 24.03 | ring depth is the lever on the production decomposition |
| `t128x96x256_w4x1_nb2` | 30.21 | |

- `xcd-grouping`: already applied by hipBLASLt here (Origami passes WGMXCC 8 in the kernarg; captured word 0x2004 = WGM 4, WGMXCC 8). Only the WGM group size was tunable: WGM 8 −0.48, WGM 6 −0.34, WGM 1/2/3/12/16 +0.15 to +0.67, WGMXCC 1 −0.11 ([wgm1.json](results/wgm1.json)). NOTE sent.
- Tile orientation and DepthU 256 (`tuned-kernels`): TensileLite generates FlyDSL's tile with existing parameters and passes the strict client probe; it is 3.2 µs faster than the default. A small client sweep (GPU 7, client timer, indicative) ranks it first: MT128x96x256 [2,6] 29.2–29.5, MT96x128x256 30.3, MT128x128x256 33.4–33.8, MT96x128x128 (default) 34.0, MT128x64x256 46.7 ([gen-sweep.log](results/logs/gen-sweep.log)).
- `preshuffle-to-registers` (FlyDSL `bd2`): carries over as on M=1152 N=512 K=5120 chain B; −0.60 here.
- `lds-ring` (FlyDSL `nb3`): −1.19 on chain A; not applied on chain B (stop criterion reached; with the weights out of LDS, three activation stages fit at a 48 KB stride without growing LDS beyond 152 KB).
- 16-byte output stores: `wide-output-store` −0.69. A diagnostic with the stores removed runs 23.19 vs 24.97 µs ([diag-ns.json](results/diag-ns.json)): the 8-byte stores stalled ~85 cycles each at issue.
- Load placement (`load-spread`, new): FlyDSL issues its loads one at a time between MFMAs; the generator issues each partition's B loads back to back after the A loads.
- `lean-epilogue`: no gain on either chain (−0.04, +0.04); the time before the first store is spent in the stock post-loop code ahead of the guard, not in the store path itself.

## ATT (GPU 6, warm iteration 4; [att-phases.txt](results/att-phases.txt))

Median per-wave phases, ns (prologue = start → first LDS-DMA load, first data → first MFMA, MFMA span, post-MFMA = last MFMA → wave end):

| Kernel | prologue | first data | MFMA span | post-MFMA | last wave end |
|---|---:|---:|---:|---:|---:|
| hipbmm default | 1856 | 268 | 23556 | 2452 | 28604 |
| chain A final (`r33l`) | 1844 | 269 | 19851 | 1875 | 25187 |
| tuned MT128x96x256 | 1792 | 783 | 17990 | 2476 | 23762 |
| chain B final (`b-sp-x4`) | 2008 | 459 | 17648 | 1707 | 22587 |
| FlyDSL | 1148 | 2140 | 17553 | 501 | 21928 |

Per-wave timeline of the final kernel vs FlyDSL ([att-bx4-timeline.txt](results/att-bx4-timeline.txt)), ns from the first wave begin: first load 2.0–2.2 µs vs 0.7–1.2; first MFMA 2.4 vs 3.0 (FlyDSL fills three stages first); last MFMA 20.76 vs 20.41; first store 21.61 vs 20.55; last store 21.94 vs 20.72; wave end 22.45 vs 20.89.

## Attribution

FlyDSL's 5.4 µs lead over the default comes from its decomposition (128 weight rows × 96 tokens, each wave owning 32 weight rows, DepthU 256: 3.2 µs, reproduced by an existing TensileLite configuration), weights straight to registers (0.6), and 16-byte output stores (0.7), with load placement 0.15. Of the remaining 0.81 µs, ATT puts ~0.7 µs between the last MFMA and the first store (stock post-loop code and epilogue argument loads that the lean store path still waits behind: 0.85 µs vs FlyDSL's 0.15), ~0.35 µs in the main loop (LDS-DMA activation loads still stall 11.2k cycles per wave at issue vs 1.4k for FlyDSL), and a 1 µs longer prologue to the first load that is mostly hidden because FlyDSL waits longer for its 3-stage fill. Untried: the activation ring on chain B, a lean store entered straight after the last iteration with its guard arguments prefetched, prologue trims.

## Artifacts

- [patches/](patches/): `gen.sh` (develop e20e1a01 TensileLite with a locally built rocisa + client), `import_lib.py` / `mkcap.sh` (private hipBLASLt prefix with one exact-size solution, capture through `hipb_mm`), `wgm_cap.py` (kernarg WGM/WGMXCC rewrite), `patch_ring96.py` (lds-ring, chain A), `patch_lean96.py` (lean store for both tiles, `x4` = wide-output-store), `patch_dtv128.py` (preshuffle-to-registers), `patch_spread.py` (load-spread), `build.py`, `fly_abl.sh` (FlyDSL ablation captures), `chain_replay.py` (round5/tile48 fixture), `replay-diag.py` / `env-diag.sh` (harness copies with the `ASMLAB_DIAG_NOCHECK` diagnostic timing switch and the `ASMLAB_FLY_CSV` override), `att_lines.py`.
- [cfg/](cfg/): `prod.yaml` (default kernel), `f128.yaml` (FlyDSL tile, DU128 and DU256), `sweep.yaml`. [kernels/](kernels/): the two generated base kernels.
- Sources: rocm-libraries develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` TensileLite (round5/rebase `develop-src` export with the strict MX client probe), rocisa and client built in the task workspace (`round7/n2048/tlbuild`, not installed); hipBLASLt TheRock CI `e20e1a01` in `/opt/rocm` (`libhipblaslt.so.1.5` `5a87cb01…`); AITER `78f41670`, FlyDSL 0.4.0, PyTorch 2.13.0+git733fca1; asmlab harness from round7 env (62827327 + round6/s4096 changes) with this task's `ASMLAB_FLY_CSV` and diagnostic switches.
