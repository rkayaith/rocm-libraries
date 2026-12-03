# s25600: M=25600 N=32 K=6144 chain (MI350X)

PyTorch `Y[32,25600] = X[32,6144] · W[25600,6144]ᵀ`; hipBLASLt M=25600 (weights, A), N=32 (tokens, B), K=6144. MXFP8 (E4M3, UE8M0), BF16 output. The 157 MB weight is streamed from HBM, so this shape is about weight bandwidth per CU.

Measured on `cv350-tnndh2-b04-2` (MI350X, 1000 W cap), physical GPU 5, with the asmlab graph replay (8 rotating weight slots, 10 forward/reverse passes), all rows and FlyDSL in one process, three processes. µs is the median over processes; Δ is the median of the per-process paired differences.

| Kernel | Produced by | µs | Δ µs |
|---|---|---:|---:|
| hipbmm default: MT128x32x256, 4 waves, PGR1, NTA4, grid 200 (no K split) | shipped library (develop `e20e1a01`, TheRock CI) | 39.31 | |
| `tuned-kernels`: same tile, PGR2 ([cfg/sweep.yaml](cfg/sweep.yaml)) | TensileLite, existing parameters | 32.78 | −6.58 |
| + `lds-ring`: 3 stages, 2 tiles ahead ([ring.py](patches/ring.py)) | hand-patched assembly | 32.42 | −0.20 |
| + `AIHPBLAS-5998-preshuffle` ([preshuffle.py](patches/preshuffle.py)) | hand-patched assembly | 32.61 | +0.03 |
| + `preshuffle-to-registers`: weights to VGPRs 3 tiles ahead (FlyDSL `bd3`) ([dtv.py](patches/dtv.py)) | hand-patched assembly | 33.06 | +0.44 |
| + `lean-epilogue` ([lean.py](patches/lean.py)) | hand-patched assembly | 32.57 | −0.55 |
| + `AIHPBLAS-5999-compact-scales`: 32×32 weight scales from an LDS panel (`dtv.py cs`) | hand-patched assembly | 32.49 | −0.08 |
| + `decoupled-weight-waits`: barrier waits only for activations, weights per wave, activation scales to a VGPR (`dtv.py cs dec sbv`) | hand-patched assembly | **32.40** | −0.09 |
| FlyDSL `t32x128x256_w1x4_nb8_sk1_bd3_nt_xcd`, reading the same W/SW buffers | AITER `78f41670` | 30.00 | |

The register-path rows are placement-sensitive: one of the three processes ran them 1.1–1.4 µs faster (FlyDSL 0.8 µs faster), so `preshuffle-to-registers` ranges from +0.02 to +0.73 µs. An earlier 3-process run gave 39.35 → 32.81 → 32.39 → 32.17 → 31.95 → 31.43 → 31.39 with FlyDSL at 28.59.

On MI355X (1400 W) the first rows were 38.86 → 31.51 (−7.35) → 30.88 (−0.66) with FlyDSL at 26.60. On MI350X the GPU sits at its power cap during timing (GFX 1.69–2.0 GHz), and the faster kernels show 1.5–5% pass spread, so the `pre`, `dtv3` and `cs` deltas are within run-to-run noise. The final gap to FlyDSL is 2.8 µs with 8 variants per process and 1.4–1.7 µs with 3.

Attribution: FlyDSL's advantage over the default is prefetch depth (three 32 KB weight tiles in flight per CU against one); PGR2 plus the ring and register path recover most of it. What remains (~2 µs) is a uniform ~9% lower weight-streaming rate in every workgroup at the same shader clock, measured with per-wave timestamps written by the kernels ([instrument.py](patches/instrument.py), `pair.py rec`, [recstats.py](patches/recstats.py)); there is no slow subset of workgroups, XCDs or address ranges (the ATT tail seen earlier was a tracing artifact). ATT shows our waves spending a quarter of their time at the per-tile barrier against 5% for FlyDSL. Tried without gain: removing the per-tile barrier with wave-private activation tiles (`nobar`, +1.6 µs: 17 instead of 11 memory instructions per wave and tile), one barrier per two K tiles with a 5-stage ring (`bar2`, +0.07), activation scales preloaded once per wave (`spre`, +0.12), FlyDSL's `_xcd` tile mapping (WGMXCC 8), FlyDSL's weight-load order, lookahead 2 and 4, loading scales only where read, per-K-half waits, and issuing refill loads between the MFMA halves; FlyDSL timed on our exact buffers is unchanged.

## Rebuild and replay

- [kernels/gen-pgr2.s](kernels/gen-pgr2.s): develop `e20e1a01` TensileLite output of [cfg/sweep.yaml](cfg/sweep.yaml) (MT128x32x256 PGR2 NTA4); [kernels/gen-prod.s](kernels/gen-prod.s) from [cfg/prod.yaml](cfg/prod.yaml) is bitwise equal to the shipped default. [gen.sh](patches/gen.sh) and [mkcfg.py](patches/mkcfg.py) drive the generator.
- [make_chain.sh](patches/make_chain.sh) `KDIR PATCHDIR` builds every chain kernel, the negative controls and the tried variants from `gen-pgr2.s`.
- Replay uses the asmlab harness with `ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600`. Capture the default `hipb_mm` launch with `ASMLAB_WROWS=32` (32×32-block-constant probe weight scales, [fixture-wrows.diff](patches/fixture-wrows.diff)) and FlyDSL, then run [final.sh](patches/final.sh). [pair.py](patches/pair.py) shares X/SX and the rotating W/SW slots across variants of one capture; `@p` = preshuffled weights, `@pc` = preshuffled + compact scales, `@own` = the capture's own inputs, `%OFF=VAL` overwrites a kernarg dword.
- Every chain kernel passes the strict probe on all slots, 20-launch bitwise determinism and bitwise equality with the production output; the wrong-scale, swapped-block and shifted-compact-scale controls fail.
