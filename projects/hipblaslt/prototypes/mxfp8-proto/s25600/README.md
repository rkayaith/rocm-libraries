# s25600: M=25600 N=32 K=6144 chain (MI350X)

PyTorch `Y[32,25600] = X[32,6144] · W[25600,6144]ᵀ`; hipBLASLt M=25600 (weights, A), N=32 (tokens, B), K=6144. MXFP8 (E4M3, UE8M0), BF16 output. The 157 MB weight is streamed from HBM, so this shape is about weight bandwidth per CU.

Measured on `cv350-tnndh2-b04-2` (MI350X, 1000 W cap), physical GPU 5, with the asmlab graph replay (8 rotating weight slots, 10 forward/reverse passes), all rows and FlyDSL in one process, three processes. µs is the median over processes; Δ is the median of the per-process paired differences.

| Kernel | Produced by | µs | Δ µs |
|---|---|---:|---:|
| hipbmm default: MT128x32x256, 4 waves, PGR1, NTA4, grid 200 (no K split) | shipped library (develop `e20e1a01`, TheRock CI) | 39.35 | |
| `tuned-kernels`: same tile, PGR2 ([cfg/sweep.yaml](cfg/sweep.yaml)) | TensileLite, existing parameters | 32.81 | −6.44 |
| + `lds-ring`: 3 stages, 2 tiles ahead ([ring.py](patches/ring.py)) | hand-patched assembly | 32.39 | −0.45 |
| + `AIHPBLAS-5998-preshuffle` ([preshuffle.py](patches/preshuffle.py)) | hand-patched assembly | 32.17 | −0.16 |
| + `preshuffle-to-registers`: weights to VGPRs 3 tiles ahead (FlyDSL `bd3`) ([dtv.py](patches/dtv.py)) | hand-patched assembly | 31.95 | −0.22 |
| + `lean-epilogue` ([lean.py](patches/lean.py)) | hand-patched assembly | 31.43 | −0.53 |
| + `AIHPBLAS-5999-compact-scales`: 32×32 weight scales from an LDS panel (`dtv.py cs`) | hand-patched assembly | **31.39** | −0.04 |
| FlyDSL `t32x128x256_w1x4_nb8_sk1_bd3_nt_xcd` | AITER `78f41670` | 28.59 | |

On MI355X (1400 W) the first rows were 38.86 → 31.51 (−7.35) → 30.88 (−0.66) with FlyDSL at 26.60. On MI350X the GPU sits at its power cap during timing (GFX 1.69–2.0 GHz), and the faster kernels show 1.5–5% pass spread, so the `pre`, `dtv3` and `cs` deltas are within run-to-run noise. The final gap to FlyDSL is 2.8 µs with 8 variants per process and 1.4–1.7 µs with 3.

Attribution (ATT): FlyDSL's advantage over the default is prefetch depth (three 32 KB weight tiles in flight per CU against one); PGR2 plus the ring and register path recover ~7.3 µs of the ~10.8 µs gap. What remains is slower and less even weight streaming across CUs: the main loop is +2.7 µs and our last wave ends 5.4 µs after the median wave (FlyDSL: 0.9 µs). The first MFMA is +0.6 µs late and the epilogue +0.3 µs. Tried without gain: FlyDSL-like XCD tile grouping (WGMXCC 8), lookahead 2 and 4, loading scales only where read, per-K-half waits, and issuing refill loads between the MFMA halves.

## Rebuild and replay

- [kernels/gen-pgr2.s](kernels/gen-pgr2.s): develop `e20e1a01` TensileLite output of [cfg/sweep.yaml](cfg/sweep.yaml) (MT128x32x256 PGR2 NTA4); [kernels/gen-prod.s](kernels/gen-prod.s) from [cfg/prod.yaml](cfg/prod.yaml) is bitwise equal to the shipped default. [gen.sh](patches/gen.sh) and [mkcfg.py](patches/mkcfg.py) drive the generator.
- [make_chain.sh](patches/make_chain.sh) `KDIR PATCHDIR` builds every chain kernel, the negative controls and the tried variants from `gen-pgr2.s`.
- Replay uses the asmlab harness with `ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600`. Capture the default `hipb_mm` launch with `ASMLAB_WROWS=32` (32×32-block-constant probe weight scales, [fixture-wrows.diff](patches/fixture-wrows.diff)) and FlyDSL, then run [final.sh](patches/final.sh). [pair.py](patches/pair.py) shares X/SX and the rotating W/SW slots across variants of one capture; `@p` = preshuffled weights, `@pc` = preshuffled + compact scales, `@own` = the capture's own inputs, `%OFF=VAL` overwrites a kernarg dword.
- Every chain kernel passes the strict probe on all slots, 20-launch bitwise determinism and bitwise equality with the production output; the wrong-scale, swapped-block and shifted-compact-scale controls fail.
