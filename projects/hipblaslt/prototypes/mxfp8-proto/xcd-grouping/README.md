# xcd-grouping MXFP8 prototype

Group the splits of each StreamK tile on one XCD while preserving the original remap assembly.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

`patch_xcd.py` extracts the existing chain builder block without changing the emitted text. The shared `patch_pro.py` scripts contain both grouping (`g`) and fast-prologue modes; this is their earliest owning commit. `g` requires a grid divisible by eight.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_xcd.py <base.s> <xcd-base.s>
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_tail.py <xcd-base.s> <xcd.s> rtep
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_pro.py <base.s> <fast-grouped.s> fplcwg
```

Source: `rkayaith/mxfp8-proto-splitk-last-arrival` / `0e8b5a6f6a1d85fb7e3ef16bb8e5e522be153488`; `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; local `round5/devchain/patches/make_chain.py`.
