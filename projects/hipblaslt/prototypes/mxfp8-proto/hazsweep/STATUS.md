# hazsweep status

Done (2026-12-03). Results in [RESULTS.md](RESULTS.md).

- Rules and checker: hazscan.py (all gfx950 GCNHazardRecognizer rules, CFG-aware, on disassembly), cross-checked with ROCm 7.2.3 llc (36/37 MIR pairs equal, the 37th main-only).
- 19 finals fixed (s_nop), validated (strict, 20x det, 300-launch bitwise stress, bitwise equal to original, negatives fail) and re-timed with a sacrificial first variant, full rotation (AB/BA where noisy) and shared activations. Fix cost at most +0.06 µs.
- M0 hazard does not manifest (microbenchmark 1.0e12 loads, production 1M-launch stress).
- Timer position effect found (variant after hipbmm inherits its higher clock under full rotation); rule written in RESULTS.
- route512 chain B reads 256 B past X (and SX before r6-sps); fixed with srdbfix.py, re-timed.
- vmcnt store-ordering rule informational only (finding retracted by dec25600; fault-window cross-process corruption documented).
- Remote containers: `rkayaith-aiter-custom-hipblaslt-image-proto-r7-hazsweep` (GPU 5 + 7) to be stopped after commit.
