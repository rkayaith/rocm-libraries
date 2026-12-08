# s4large2 status

2026-12-08T17:17Z: Read brief, common rules, coordinator, FIXLIST R1–R10, and workspace instructions. Applying conductor and herdr skills for persistent SSH, task ownership, GPU gates and the required completion notification. Reuse pinned immutable environment; create separate s4large2 container and mutable paths. GPU-free porting first.
2026-12-08T17:20Z: Four new kernels assembled and passed clean full hazard/VMEM-order scans, strict FP32, 20x determinism, 300 stress, wrong-scale negatives and head/tail guards. Sustained paired chainset in progress on GPU 7.
Measured s4large2: 6 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.

2026-12-08T17:31Z: DONE GPU work: six accepted sustained paired orders. Final 1016.137 µs vs FlyDSL 999.350 µs, paired Δ +17.214 µs. Final vs inherited -10.277 µs, paired spread 13.404 µs. All validation/source/runtime/occupancy checks pass; owned container stopped, root 383 GiB free. Preparing committed artifacts and exact GitHub links.

2026-12-08T17:33Z: Artifact commit ebb089dea74bd02b8e7296a128e975b5d2ccba12 and results commit 72f96061d8f pushed to rkayaith/rocm-libraries branch rkayaith/mxfp8-proto after rebasing on the remote head. Every exact kernel link, section anchor and immediate parent/output SHA validates. Final remains +17.214 µs vs FlyDSL; final vs inherited -10.277 µs, with 13.404 µs paired spread (six orders). New step deltas: -7.664, +7.177, -10.154, +1.314 µs. Full LDS drains per tile: 6 -> 1; one partial wait per tile; barriers 3 -> 2.
