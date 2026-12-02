# lean-epilogue MXFP8 prototype

Guarded direct BF16 stores from the MFMA layout and bypass of unused bias/scale-vector setup for GEMM-only calls.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

The develop shared tail scripts were introduced in `last-arrival-splitk`; flags `s`/`S` select lean-store variants and `k` skips the unused post-loop setup for the last arrival. Runtime guards and the original fallback remain. Tail negative control: `rtepdk`.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_tail.py <ring.s> <lean.s> rtepk
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_tail2.py <ring-du512.s> <lean.s> rtepk
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/lean.py <parallel.s> <lean.s>
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/lean.py <parallel.s> <negative.s> neg
```

Source: `rkayaith/mxfp8-proto-lean-epilogue` / `0e8b5a6f6a1d85fb7e3ef16bb8e5e522be153488`; `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
