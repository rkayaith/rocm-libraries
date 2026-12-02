# MXFP8 layout assembly prototypes

This script adds COL16_4R16 weight reads (`p`), compact row-major 32×32 weight
scales (`c`), or both (`pc`) to gfx950 subtile assembly with hipBLASLt descriptor
m=1152, n=T, k=5120. The weight is descriptor A; PyTorch computes
`Y[T,1152] = X[T,5120] @ W[1152,5120].T`.

The base is rocm-libraries `d9536a22d464fc5629dd456d5794012403ce7e6a`.
The script accepts MT32×32×256 and MT32×64×256 emissions, plus compact scales
on MT32×32×512. It also accepts the corresponding T=32 assembly prototype
with a three-stage LDS ring. Kernarg ABI, LDS stage reservations, accumulator
allocation and workgroup geometry are preserved. These are hand-edited
assembly prototypes, not native generator features.

```sh
python3 patch_layouts.py plain.s preshuffled.s p
python3 patch_layouts.py plain.s compact.s c
python3 patch_layouts.py plain.s both.s pc
```

The launch fixture must supply matching bytes. Preshuffled W uses
`shuffle_weight(W, (16,16))`, equivalent to COL16_4R16. Compact scales are
UE8M0 `Sw[1152/32,5120/32]` with one exponent per 32×32 block, uploaded in
plain row-major order. Expand those same exponents over 32 rows and apply
the existing 32×8 scale shuffle for a fair plain baseline. Activation scales
retain the existing per-row 1×32 layout. The reference must use the original
logical weights and the same exponent blocks.

All accepted layouts were checked against a strict FP32 reference with
independent activation-row and weight-block exponents, a wrong-scale negative
control and 20-launch bitwise determinism. The T=32 final chain and T=512
MT32×64×256 variants agree bitwise with their plain baselines.

`SwizzleTensorA` caps DepthU at 256 in the generator. DU512 preshuffle assembly
attempts failed: rows `n % 32 < 16` were wrong. That path is rejected here;
its performance delta is unmeasured. The DU256 variants provide a layout A/B
at matching output tiles and grids, with the tuned DU512 plain kernel retained
as context.

This fixed-shape script is a research artifact. It does not cover K tails,
other weight dimensions, FP4, the host API or production layout selection.
