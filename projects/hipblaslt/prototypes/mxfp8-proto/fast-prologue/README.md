# fast-prologue MXFP8 prototype

Guarded straight-line GEMM-only prologue, with the original automatic post-generation hook and four-wave adapter.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

The hook defaults to enabled (`GENOVERHEAD_FASTPATH=1`), with mode `fplce`; use `GENOVERHEAD_FASTPATH=0` to generate stock assembly for manual chain editing. The shared T32 `patch_pro.py` is in `xcd-grouping`. The hook keeps its original guards and fallbacks.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
GENOVERHEAD_FASTPATH=1 GENOVERHEAD_FASTPATH_MODE=fplce TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  <config.yaml> <output-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_pro.py <base.s> <fast.s> fplcwg
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/fastpro.py <ring.s> <fast.s> xml
```

Source: `rkayaith/mxfp8-proto-fast-prologue` / `f6055e6a1650f3d01ea8f10c3279bdc8659ac29f`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
