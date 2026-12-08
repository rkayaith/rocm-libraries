# rb5 status

2026-12-08 21:57Z: Read assigned briefs, common rules, coordinator and fixlist; applying conductor and herdr skills. Waiting for rb4 LARGEN-HANDOFF.md (up to 15 minutes). Preparing independent GPU 5 container and persistent SSH; no investigated rebuilds, no foreign-container changes.

2026-12-08 22:00Z: Received frozen rb4 handoff; own GPU 5 verified idle with no processes, 298 MB driver allocation, node 9/BDF95 mapping, root 338 GiB free. Prepared handoff source/lineage filtered to exactly the two assigned chains; untouched eight-wave GPU6 work.

2026-12-08 22:03Z: Detected handoff inconsistency: generated base sources match branch-default source byte-for-byte before audit, but copied recovered configs and lean re-emission retained obsolete PostLoopStoreInNll=False/WaveTileContiguousA=False overrides. Aborting own preliminary validation, correcting recovered recipes to branch defaults, and re-emitting lean + alpha + all dependent schedule rows. No preliminary measurements accepted.

2026-12-08 22:14Z: Both complete chains pass strict/head-tail/determinism/300-launch stress/wrong-scale checks. M5120/N16384 finished 3 accepted sustained orders. M25600/N8192 is timing and expanded to 6 orders because sacrificial spread exceeded 1 µs. No preliminary faulting-default results will enter the chain tables.

2026-12-08 22:21Z: Completed both full validated chains: 3 accepted sustained orders for M5120/N16384 and 6 for M25600/N8192; all live gates passed. Runtime mapping resolved 6 ROCm dependencies exclusively under /opt/rocm; both fresh default code objects were disassembled and exact hashes recorded. Own container is stopped. Packaging and source/result link verification in progress.
