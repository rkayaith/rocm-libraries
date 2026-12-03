# s4096: M=4096 N=32 K=1280 case study

PyTorch `Y[32,4096] = X[32,1280] @ W[4096,1280].T` (MXFP8, BF16 out); hipBLASLt descriptor m=4096 (A = weight), n=32, k=1280. Measured on MI350X (`cv350-tnndh2-b04-2`, GPU 4) with develop `e20e1a01` (TheRock CI run 46930039836, `libhipblaslt.so.1.5` `5a87cb01`), AITER `78f41670`, FlyDSL 0.4.0. All chain kernels after the generated rows are asm prototypes.

Timer: [asmlab](../asmlab/README.md) graph replay, 80 rotating weight slots (400 MiB), every row in one process on the same X/SX and W/SW buffers (preshuffled rows bind `shuffle_weight(W,(16,16))` of the same weights, [patches/layout_replay.py](patches/layout_replay.py)), FlyDSL's real tuned call on the same logical data. Two processes agree within 0.01 µs.

| Kernel | Produced by | µs | Δ µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, 4 waves, PGR1, grid 64, no split) | shipped library | 9.118 | |
| tuned-kernels: MT32x32x256, 1 wave, PGR2, NTA4, grid 128 | TensileLite | 6.803 | −2.315 |
| 2-wave tile (FlyDSL `w1x2`: MIWaveTile [1,2], MIWaveGroup [2,1]) | TensileLite + waves lift | 6.770 | −0.033 |
| + preshuffle-to-registers 3 K-tiles ahead + all 5 activation K-tiles in a 5-stage LDS ring | asm | 5.803 | −0.967 |
| + lean-epilogue (whole tile, 8-byte stores) | asm | 5.244 | −0.559 |
| + specialized-prologue (launch-guarded fast path from kernel entry) | asm | 4.561 | −0.683 |
| + per-lane setup before the kernarg wait | asm | 4.445 | −0.116 |
| + lean-epilogue setup hoisted into the prologue | asm | 4.276 | −0.169 |
| + lds-read-prefetch (next K-tile's local reads overlap the MFMAs) | asm | 4.259 | −0.017 |
| + first weight tiles issued right after the kernarg wait | asm | 4.104 | −0.155 |
| + remaining per-lane setup under the first weight loads | asm | **3.867** | −0.237 |
| FlyDSL `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` | | 3.673 | |

1-wave chain on the tuned kernel, same process: uniform summation order off 6.690, prologue-trim 6.290, 3-stage LDS ring 5.469, whole-tile lean epilogue 4.821, preshuffle through LDS 4.818, hoisted lean setup 4.741. Split-K steps do not apply (no split). Remaining 0.19 µs (ATT): first data (activation LDS loads start ~600 cycles after the first weight loads) and MFMA span (full wait + barrier per K-tile; FlyDSL interleaves single `ds_read`s with MFMAs and accumulates in VGPRs).

Validation: strict all-slot probe, 20-launch bitwise determinism and bitwise equality with production for every row; wrong-scale, swapped-K-half, wrong-stage, rotated-accumulator and poisoned-store controls fail; the fast path passes a trap-on-fallback build, a forced-fallback build, and a register-state dump against the generic path.

## Build

```sh
python3 projects/hipblaslt/prototypes/mxfp8-proto/s4096/patches/chain.py <outdir>   # w1/*.s and w2/*.s from kernels/*.s
```

- `kernels/d256p2n4.s`: TensileLite develop, [cfg/sweep.yaml](cfg/sweep.yaml) (MT32x32x256, PGR2, NTA4). `kernels/w2n4.s`: [cfg/w2.yaml](cfg/w2.yaml) with the waves lift (round5/close512 `waves-tensilelite.diff`: even-`MIWaveTile` rule lifted for MX subtile).
- [patches/patch_dtv_w2.py](patches/patch_dtv_w2.py): 2-wave FlyDSL-route schedule (`d<P>` register-weight lookahead), lean store (`l`), specialized prologue (`f`, `e`, `a`, `b`), hoisted fast epilogue (`h`), LDS-read prefetch (`r`); controls `neg1`, `N`, `W`, `g`, `F`. [patches/patch_ring_w2.py](patches/patch_ring_w2.py): plain N-stage ring for the 2-wave kernel. [patches/patch_tail_dp.py](patches/patch_tail_dp.py): lean-epilogue `patch_tail.py` plus whole-tile modes `w` and `h`.
- Captures: [patches/import_lib.py](patches/import_lib.py) / [patches/mkcap.sh](patches/mkcap.sh) put one generated kernel into a private copy of the installed library (Equality on 4096,32,1,1280) and capture `hipb_mm`; [patches/derive_cap.py](patches/derive_cap.py) derives a capture from a fresh production capture plus another capture's non-pointer kernarg words. Harness changes (shape from `ASMLAB_T/H1/H2`, content-keyed input sharing across captures): [patches/asmlab-s4096.diff](patches/asmlab-s4096.diff).
- Replay: `LAYOUT_FEATURES=base python3 patches/layout_replay.py time <w2n4 capture> kernels/w2n4.s --context final=<w2n4 capture>:<outdir>/w2/d3lfehrab.s@p --out t.json`.
