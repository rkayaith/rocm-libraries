# n128chk status

2026-12-09T21:57Z: Read brief/common/rules; preparing isolated final-level feature controls. Physical GPU6 only until 23:15Z. No whole-chain rebuild.
Measured n128chk-128_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.

2026-12-09T22:04Z: DONE measurement and validation. Aligned-scale reversal gains 0.488 µs (spread0.006); PLR reversal costs0.247 (spread0.004). Proposed final keeps PLR and uses unaligned scale windows:5.313 µs, -2.503 vs FlyDSL, -0.050 vs previous. All seven custom variants strictly pass64slots,20xdet,300stress,negative,head/tail; bitwise equal on allslots, hazard0. Three accepted orders; no foreign activity; peak706W. Container stopped and GPU6 returned idle. Preparing scoped commit/push and remote verification.

2026-12-09T22:05Z: Measurement snapshot36796d17d9a5d43c5a1265ba5d1b49097fc95f6d committed. Report links pinned to snapshot kernel bytes. Final report ready; pushing and verifying remote head/content.
