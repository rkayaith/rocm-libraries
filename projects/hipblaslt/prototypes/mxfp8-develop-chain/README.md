# MXFP8 assembly optimization chains on develop

These scripts post-process TensileLite-generated gfx950 assembly to measure
individual optimization stages. They preserve the captured hipBLASLt launch
ABI. The edited kernels are assembly prototypes, not native generator output
or a production hipBLASLt library configuration.

The two new adapters support a one-wave MT32×32×512 MXFP8 PGR2 kernel with
two-way StreamK splitting: `patch_tail2.py` issues both partial reloads together,
and `patch_pgr512.py` builds a three-stage LDS ring. The accompanying DU256
scripts provide the corresponding four-way-split comparison.

## Measured result

MI355X gfx950, PyTorch `Y[32,1152] = X[32,5120] @ W[1152,5120].T`;
hipBLASLt descriptor m=1152 (A=weight), n=32, k=5120. Source base:
`e20e1a01de21200e6f926f13deddd8243dcd2d6c`, measured 2026-12-02.

| Stage | DU256/grid144 µs | DU512/grid72 µs |
|---|---:|---:|
| Generated base, USO off | 10.229 | 9.754 |
| Last-arrival split-K | 8.579 | 9.148 |
| Early partial store + parallel reload | 7.590 | 8.611 |
| XCD grouping | 7.442 | 8.524 |
| Fast prologue | 7.069 | 8.151 |
| Three-stage ring | 6.363 | 7.957 |
| Lean epilogue | 5.835 | 7.405 |
| Preshuffled weights | 5.704 | 7.350 |
| Compact scales added | 5.744 | 7.360 |
| Same-process real FlyDSL | 5.369 | 5.379 |

Each column uses one process, 72 rotating weights (405 MiB), two traversals,
five warmups, 30 event samples of five HIP graph replays, forward/reverse
passes, and the median of pass medians. All accepted variants pass the strict
relative-L2/per-element scale probe, checks on every rotated slot, and
20-launch bitwise determinism. Wrong-scale, dropped-partial and wrong-stage
controls fail. The generated baselines were also run through hipBLASLt.

The DU256 chain remains faster despite the DU512 base's lower initial time.
Compact scales add a small regression after preshuffle in both chains; those
rows are retained. The DU512 ring uses 104,448 LDS bytes and keeps the original
16 MFMAs in K order, loading all four K128 subiterations before stage refill.

## Use the adapters

Start from matching generated assembly and an independently captured launch
with USO off and the intended grid. For the DU512 chain after fast-prologue
editing:

```sh
python3 patch_pgr512.py <fast-prologue.s> <ring.s> ring3
python3 patch_tail2.py <ring.s> <lean.s> rtepk
python3 patch_layouts.py <lean.s> <preshuffle.s> p
python3 patch_layouts.py <lean.s> <both-layouts.s> pc
```

`patch_tail2.py` expects a source without an existing reduction patch; use
`rtep` for the early-store/parallel-reload stage and `rtepdk` for the
lean-stage dropped-partial control. `ring3neg2` is the ring's wrong-stage
control. Reassemble and validate each edited kernel with a capture/replay
harness before timing it. The lean paths retain argument guards and do not
weaken memory scope.

Preshuffle requires COL16_4R16 weight bytes, obtainable with AITER
`shuffle_weight(W, (16,16))`. Compact scales require logical row-major
`SW[N/32,K/32]`, with the same group exponents represented by the expanded
baseline. Replacing assembly without replacing these buffers is invalid.

DU512 preshuffle is validated only for this adapted ring. The stock tuned
T=128 DU512 preshuffle and combined-layout candidates fail the strict probe
(relative L2 0.305), so the layout script rejects stock DU512 preshuffle.
T=128 compact scales alone pass. T=512 MT32×64×256 layout variants pass.
These scripts assert the expected source patterns and are intentionally
limited to the validated prototype layouts.
