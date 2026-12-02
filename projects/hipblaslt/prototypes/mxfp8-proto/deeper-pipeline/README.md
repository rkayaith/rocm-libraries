# deeper-pipeline MXFP8 prototype

Experimental PGR3 generator allowance and separate N-stage LDS ring post-processors for DU256/DU512 and four-wave T128.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

PGR3 still produces incorrect output (36,864/36,864 elements failed in the source validation); no valid PGR3 performance is claimed. The separately validated assembly rings are distinct experiments. DU512 `ring3` uses 104,448 LDS bytes. Wrong-stage controls include `ring3neg2` and T128 `3p2ineg`.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  <config.yaml> <output-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_pgr.py <fast.s> <ring.s> ring3
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_pgr512.py <fast-du512.s> <ring-du512.s> ring3
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/ring.py <m64.s> <ring.s> 3p2i
```

Source: `rkayaith/mxfp8-proto-deeper-pipeline` / `553778820d0c2d956ce62291cc06a5c0e6e4b4cf`; `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
