# n128chain status

2026-12-09T22:45Z: Read brief, s4common, coordinator rules, FIXLIST and environment handoff. Applying Conductor and Herdr skill instructions for remote ownership checks and final coordinator notification. Authorized physical GPUs 5 and 6 until 23:15Z; no reservation. Rebuilding only M=1152, N=128, K=5120 from frozen splitkkeep sources with PLR and native global spreading retained. No GPU workload started.

2026-12-09T22:51Z: Independent GPU6 container prepared and ownership/mount audit passed. Every transformed row retains the native PLR/global spreading schedule and uses b32 scale scratch with explicit current-tile promotion. Final instruction stream matches n128chk's validated revert_aligned_scales control. All 34 assembly variants pass hazard scanning. Full tail/head/negative validation and three paired orders are running. The original aligned final and previous final are included as comparators.

2026-12-09T22:55Z: Full validation and all three gated paired orders completed on GPU6. Final 5.349 µs versus FlyDSL 7.766 µs (paired −2.417 µs); aligned final cost +0.478 µs, spread 0.007 µs. All 34 assembly scans have zero sites. The owned GPU6 container is stopped; root free-space audit retained. Preparing the source/results delivery and remote verification.
