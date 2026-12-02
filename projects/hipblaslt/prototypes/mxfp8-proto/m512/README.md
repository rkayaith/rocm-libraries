# T512 develop DU128 chain — in progress

This is a snapshot of the current T512 assembly experiments, not
the final T512 result. A follow-up commit will carry the completed source.
The commit preserves the collected scripts. No T512 source branch existed
when this in-progress snapshot was collected.

Base: develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`, MT128×64×128, four waves, PGR2/PLR0 DTL,
PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`;
hipBLASLt descriptor m=1152, n=512, k=5120.

After [asmlab setup](../asmlab/README.md), run from the repository root:

```sh
GENOVERHEAD_FASTPATH=0 TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile projects/hipblaslt/prototypes/mxfp8-proto/m512/dev128.yaml \
  <generation-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m512/chain.py <develop-du128-base.s> <output-dir>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m512/patches/patch_lastarrival.py <base.s> <arrive-first.s> arrive
python3 projects/hipblaslt/prototypes/mxfp8-proto/m512/patches/patch_lastarrival.py <base.s> <loop-end.s> early
python3 projects/hipblaslt/prototypes/mxfp8-proto/m512/patches/patch_prologue.py <base.s> <prologue.s>
```

The builder uses ring `N=4 D=3 nobar`, then the existing `store-first`
last-arrival protocol on stock and ring bases. It also emits the existing
OOB-lane scale-fetch and per-tile USO experiments.
The current last-arrival script uses `buffer_atomic_add_u32` with `sc0 sc1`;
its emitted bytes differ from the earlier retained T512 reduction assembly.
The last-arrival fast path is guarded for three splits; it requires matching
per-tile work assignment. The ring keeps the two-buffer scale scheme and
moves D=3 scale loads one iteration earlier.

`patch_ring.py` retains its historical d9536a22 DU256 base and is not used
by the develop DU128 builder. `patch_scaleexec.py` remains an explicit
diagnostic: it rejects this DU128 base because SCC is live across a scale
load, so the builder does not invoke it. `patch_skscope.py` retains diagnostic modes
`sc0`, `sc1`, and `none`; weaker scopes may hang and are not acceptance
variants. Syntax/byte-generation checks do not establish runtime correctness
or performance of unfinished experiments.
