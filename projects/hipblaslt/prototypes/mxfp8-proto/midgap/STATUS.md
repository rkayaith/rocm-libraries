# midgap status (M=1792 N=2048 K=5120 and M=5120 N=128 K=2048; timing GPU 5 PCI 0000:98:00.0, shared dev GPU 7)

DONE (2026-12-03). Results in [RESULTS.md](RESULTS.md).

- M=1792 N=2048 K=5120: final `r2g` (hand-written, `gen128.py`) 26.582 µs vs FlyDSL best (tuned `t128x128x128_w4x2_nb3_sk1`, 84-config sweep) 32.552: −5.999 (−6.082 to −5.905); coverage start −0.62. Chain: plain weight loads −1.73, `nt` output stores −1.43, grouped-activation-prefetch −1.05, load-spread −0.07, tail-overlap −0.16, compact weight scales −0.34, wide-row activation copies (new) −0.36, weight refill spread −0.13. Power-capped (1000 W, ~1.74 GHz): 26.5 vs 32.6 mJ per call.
- M=5120 N=128 K=2048: final `i1` (hand-written, `gen64.py`) 6.054 µs vs FlyDSL best `t64x64x256_w1x4_nb4_sk1_bd2` (132-config sweep) 7.241: −1.192 (−1.200 to −1.178); coverage start −0.43. Chain: `nt` weights −0.41, weights 3 ahead −0.21, 7 stages −0.08, copy-issue-order −0.11.
- Three gated paired runs per shape (forward, reversed, shuffled; sacrificial copies flank production), FlyDSL best in every run. Validation: strict probe on every slot, 20× determinism, bitwise equal to production, 300-launch stress 0 mismatches, rolled-scale and `NEG=1` controls fail; hazard-clean.
- Not kept (measured): 256×128 tiles with a 2-way K split and workspace exchange at N=2048 (+4.76; exchange ~4.3 µs), a new 80-row tile with a 2-way split filling all 256 CUs at N=128 (+0.51; exchange 0.76 µs vs loop −0.33), wide-row copies at N=128 (diagnostic +0.03), knob sweeps (±0.1).
- Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-midgap` (remote round7/midgap, `round7/env/start_container.sh midgap 5 7`); stopped at the end. Local mirror round8/midgap: `./sync.sh` / `./sync.sh pull`, `./rx.sh CMD` (container) / `./rx.sh -h CMD` (host).
- Incident: one memory-access fault on shared GPU 7 at ~17:19Z from an unvalidated split-exchange check (flag SRD base off by the slot offset; NOTE sent); afterwards every unvalidated/diagnostic kernel ran on GPU 5 only.
- Prototype commit: see the last line.
