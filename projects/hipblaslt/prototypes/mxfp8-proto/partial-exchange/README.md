# partial-exchange MXFP8 prototype

Early partial stores and parallel reloads; T128 can move the exchange to loop end after per-wave reduction setup.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Shared tail and T128 reduction scripts were introduced in `last-arrival-splitk`; `rtep` means reduction + early store + parallel reload. The two-split tail adapter is specialized to DU512. Plain-store partial-exchange experiments were invalid; the accepted scripts retain their memory scopes.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_tail.py <base.s> <early.s> rtep
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_tail2.py <du512-base.s> <early.s> rtep
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/reduce.py <ring.s> <parallel.s> preduce
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/earlyk.py <per-wave.s> <loop-end.s>
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/earlyk.py <per-wave.s> <negative.s> neg_drop
```

Source: `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
