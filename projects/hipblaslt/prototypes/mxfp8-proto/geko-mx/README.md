# geko-mx MXFP8 prototype

Steered GEKO search configurations and seven-point TensileLite comparison; no GEKO source change.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Configurations retain the source search choices (`--search-space subtile`, `MI_FILTER=0`, DepthU 256/512) and rotating-buffer variants 0/512. `split_groups.py` and `reduce_config.py` retain their original command-line interfaces.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  projects/hipblaslt/prototypes/geko-mxfp8-gfx950/compare.yaml <output-dir> --prebuilt-client=<tensilelite-client>
```

Source: `rkayaith/mxfp8-proto-geko-mx` / `44f3616d81e78f3a0bcddf9556ec8aa3328b45ad`.
