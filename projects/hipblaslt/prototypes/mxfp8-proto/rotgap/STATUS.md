# rotgap status

Done (2026-12-03). Results in [RESULTS.md](RESULTS.md).

- Cause: only fresh activation data (X) costs; it is HBM contention raising per-CU load latency, and our loops are per-CU memory-issue bound with no slack (FlyDSL hides it). Cross-XCD duplicates, maps, scales and TLB are not the cause; time tracks unique HBM bytes.
- Fix: `grouped-activation-prefetch` (new) plus weights-first order (n512c), load spreading over the MFMAs with 4 stages (n2048b), grouped prefetch plus 3-tile weight lookahead (m1792n512). Full rotation: n512c 11.85 → 10.85 (margin vs FlyDSL best −0.54 → −1.54), n2048b 22.96 → 22.40 (−1.96 → −2.45), m1792n512 13.06 → 12.69 (−2.70 → −3.08); shared activations unchanged or better.
- Validated (strict, 20× det, bitwise = production, 300-launch stress, negatives fail); 9 paired runs per binding per shape, gates PASS.
- Remaining n512c full-vs-shared 0.89 µs is the fill's first fetch of the fresh activations (≈ unique bytes at the achieved rate); low value.
- l512 / l128: our kernels are not slower with fresh activations (power-capped shapes); grouped prefetch hurts l128; l512 variant not completed.
- Committed: `b5132675431` "mxfp8-proto: rotgap" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/rotgap/`, no `.s`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap` stopped (retained).
