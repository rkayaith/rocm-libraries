# mx-scale-probe MXFP8 prototype

Strict BF16 tolerance and independent per-row / per-block E8M0 scale probes in the TensileLite client.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Use `TUNE_MX_PROBE=1` for per-row 1×32 scales or `COMPRESS_PROBE=1` for block scales. `COMPRESS_BF16_TOL=0.0078` overrides the permissive default. Compact-scale upload support from the source branch is deferred to `AIHPBLAS-5999-compact-scales`.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  <config.yaml> <output-dir> --prebuilt-client=<tensilelite-client>
```

Source: `rkayaith/mxfp8-proto-mx-scale-probe` / `d5f804b3d8596b9c0b21fed4945ffc748a1c579d`.
