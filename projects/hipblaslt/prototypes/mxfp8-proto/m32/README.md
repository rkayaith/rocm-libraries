# T32 assembly chain builders

PyTorch `Y[32,1152] = X[32,5120] @ W[1152,5120].T`;
hipBLASLt descriptor m=1152, n=32, k=5120. Build the existing one-wave
DU256/grid144 or DU512/grid72 ladder from matching develop-generated assembly.
The builder extracts the original XCD block into the earlier grouping helper
and resolves shared scripts relative to its own path. Stage text is preserved.

Source: `rkayaith/mxfp8-proto-devchain` /
`924f68bceb5d3983fedbe8c5668852533a81c73c`, plus original
`make_chain.py`/`make_chain512.py` orchestration. Historical d9536a22
DU256 bases/configs retain their exact assembly bytes and SHA256SUMS; use
fresh develop assembly for a develop comparison.

After [asmlab setup](../asmlab/README.md), run from the repository root:

```sh
GENOVERHEAD_FASTPATH=0 TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile projects/hipblaslt/prototypes/mxfp8-proto/m32/asm-base.yaml \
  <generation-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m32/chain.py <du256-base.s> <du256-output-dir> du256
python3 projects/hipblaslt/prototypes/mxfp8-proto/m32/chain.py <du512-base.s> <du512-output-dir> du512
python3 projects/hipblaslt/prototypes/mxfp8-proto/asmlab/scripts/replay.py check "lean=<capture>:<du256-output-dir>/lean.s" --repeat 20
python3 projects/hipblaslt/prototypes/mxfp8-proto/asmlab/scripts/layout_replay.py time <capture> <du256-output-dir>/lean.s \
  --out <timing.json>
```

The ladder is base, serial last-arrival, early store/parallel reload, XCD
grouping, fast prologue, ring, lean epilogue, preshuffle and compact scales.
All shared scripts were introduced by their earliest optimization commits.
Capture with USO off and the matching grid; layout variants also require
the matching packed weight/scale buffers. DU512 adapted ring/lean files use
the original `ring-lean` names. No new GPU timings are asserted here.
