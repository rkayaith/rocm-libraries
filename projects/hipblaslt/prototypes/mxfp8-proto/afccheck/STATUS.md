# AFC check status

Measured all 19 requested tuned/generated-base artifacts in three activation modes, across ten paired shape sets. All57 generated variants pass final static gates and full correctness checks. Each set has three accepted orders. Graph-node counts completed. Both containers are stopped. DONE. RESULTS.md and results.json link source/evidence commit 59ac0addfec4b2c8a1aea8548a2bae2933bb0977. Both containers are stopped, and all final checks pass.

The first setup attempts used an insufficient FlyDSL rotation footprint, then exposed a reversed container-label versus physical-GPU mapping. Both selected boards were authorized. All earlier timing files were discarded. Final runs enforce at least400MiB for both sides, correct physical ownership, no foreign activity, and at most2% per-kernel drift. Three current-run drift rejections are retained. Copied runtime sources received comment-only SPDX/header-description updates; measurement logic did not change.

Final pairwise audit rejected two third orders that passed the inherited median-relative drift gate. They were recollected with the stricter every-pair2% bound. All30 accepted orders now satisfy the bound for every timed label, including the sacrificial copies and default. Rejected evidence is retained; sources and correctness checks are unchanged. Both containers were stopped again at 03:48Z.
