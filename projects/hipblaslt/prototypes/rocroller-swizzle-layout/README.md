# rocRoller MXFP8 swizzleA layout probe

`swizzle_layout_probe.py` prints the relative L2 error of hipBLASLt's
rocRoller MXFP8 `swizzleA` path (AITER `hipb_mm`, `bpreshuffle=True`,
`VEC32_UE8M0` scales) for several host layouts of the same weight.

```sh
python3 swizzle_layout_probe.py
```

Expected with the bug present: the documented `HIPBLASLT_ORDER_COL16_4R16`
layout gives relative L2 ≈ 1.4; only "16x32 tiles, row-major" matches the
unshuffled result.

> [!NOTE]
> This script is a self-contained condensation of the scripts that produced the
> reported numbers (same `hipb_mm` call, same candidate layouts, different random
> weight generator). It has not itself been run.
