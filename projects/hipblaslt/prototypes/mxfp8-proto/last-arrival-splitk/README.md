# last-arrival-splitk MXFP8 prototype

Last-arrival reduction scripts for the one-wave T32 and four-wave T128 kernels, including per-wave counters.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

`patch_tail.py` and `patch_tail2.py` are shared reduction/early-exchange/lean-store scripts and therefore belong to this earliest reduction commit. Later commits document their additional modes. Preserve store-release waits and memory scope. Negative controls: `neg_drop`, `neg_slot`; per-wave counters use optional `neg_drop`.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_reduce.py <base.s> <reduce.s> reduce
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/reduce.py <base.s> <reduce.s> reduce
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/reducew.py <lean.s> <per-wave.s>
```

Source: `rkayaith/mxfp8-proto-splitk-last-arrival` / `0e8b5a6f6a1d85fb7e3ef16bb8e5e522be153488`; `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
