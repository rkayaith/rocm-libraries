# tuned-kernels MXFP8 prototype

Small-token-count configurations using existing Solution parameters.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

The shared strict client probe is already in `mx-scale-probe`. `lib-best.yaml` uses k=10240 as a library coexistence key; the measured k=5120 call selected the solution explicitly. Build rocisa and expose its module before invoking TensileLite.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  projects/hipblaslt/prototypes/mxfp8-small-t-tuning/lib-best.yaml <output-dir> --prebuilt-client=<tensilelite-client>
```

Source: `rkayaith/mxfp8-proto-tuned-small-t` / `25e30ac6bb1798fe20b322ebd2034df58028fb6e`.
