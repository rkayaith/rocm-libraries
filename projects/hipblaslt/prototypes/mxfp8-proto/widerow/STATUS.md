# widerow status (timing GPU 5 PCI 0000:98:00.0, shared dev GPU 7)

DONE (2026-12-03). Results in [RESULTS.md](RESULTS.md).

Task (round8/widerow.md): carry midgap's load-path steps (wide-row-activation-copies, weight-refill-spread, compact weight scales, plain vs nt weights, grouped prefetch) to the other finals that copy activations by LDS-DMA; measure the UTCL1 in-flight-max stall counter vs FlyDSL first.

- Finals (hand-written assembly, paired runs with sacrificial flanks, gates PASS, validated: strict every slot, 20x det, bitwise = production, 300-launch stress, negatives fail):
  - M=1152 N=16384 K=5120: `p16s` 98.672 vs start 100.290 (−1.614) and FlyDSL best 121.793 (−23.494). New `emitq.py TP=2`: column-staggered token pair regions (wide 4-row x 256 B copies in the same 136 KB LDS; a second pair stage would need 200 KB). Plain pair region (`TP=1`) +3.0 (copy burst); 288x128 tiles +7.5 even with ideal copies.
  - M=1152 N=2048 K=5120: `w1fc` 21.759 vs 22.485 (−0.726) and FlyDSL best 24.694 (−2.935): wide rows −0.25 (`emit2048 WIDE`), weights-first −0.18, compact scales −0.32.
  - M=1152 N=512 K=5120: `w5c` 10.737 vs 10.861 (−0.128); FlyDSL best 12.385 (−1.654).
  - M=1792 N=512 K=5120: `h2c` 12.640 vs 12.725 (compact scales −0.084); FlyDSL best 15.812 (−3.165).
  - M=5120 N=512 K=2048: `ax4` 10.560 vs 11.200 (−0.639); FlyDSL best 13.375 (−2.823).
  - M=8192 N=512 K=1280: `bx6` 9.245 vs 10.215 (−0.970); FlyDSL best 12.411 (−3.166).
  - M=25600 N=128 K=6144 (l128, power-capped, sustained replay): `e3` 39.908 vs 40.584 (−0.655); FlyDSL best 43.457 (−3.514).
- Stops with evidence: l512 (copy-shape bound +0.12, UTCL1 stalls 1/3 of FlyDSL's), bigload M=8192 N=8192 (bound −0.39, 0.4 %; lead), M=1152 N=8192 (bound −0.23).
- NOTE: the UTCL1 counter does not predict the gain (ratio 4.7x with a −0.05 bound; ratio 1.06 with a −2.56 bound). NOTE: packing two scale bytes into one register via ds_read_u8_d16_hi + op_sel_hi gave wrong results; separate byte registers work.
- Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow` (remote round7/widerow) stopped at the end. Local mirror: `./sync.sh` / `./sync.sh pull`, `./rx.sh CMD` / `./rx.sh -h CMD`.
- Committed: [`72efc2640f2`](https://github.com/rkayaith/rocm-libraries/commit/72efc2640f2b61553cb3b8b28cb0002cdb8745f4) "mxfp8-proto: widerow" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/widerow/`, no `.s`).
