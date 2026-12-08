# Unbundle results

BLOCKED: the current-user active-reservations response and the single smci355-ccs-aus-n15-17/window lookup both return empty complete reservation sets. No SSH session, container or GPU work was started. The approximately 23:30Z reservation described by the brief is not visible in these access checks.

The Conductor skill requires: “If the intended ID and system are absent from the active set, do not use SSH or start a workload.” This is the specific instruction preventing validation and paired timing. Evidence is in [active-reservations.json](evidence/active-reservations.json) and [host-window-reservations.json](evidence/host-window-reservations.json).

Both priority child-source SHA256 values match the frozen mi355prep chain. [bundle-inventory.json](evidence/bundle-inventory.json) records their exact launch specifications, source links, bundle descriptions and embedded fast-path options. These are existing combined kernels, not new intermediates.

| M | N | K | Priority bundle | Child SHA256 | Status |
|---:|---:|---:|---|---|---|
| 4096 | 128 | 1280 | m4096n128_c3_fp | cd65de6466383eff1fabef945d6cc3d6c7bb28e1afa357166b113d11f9d38280 | Source identity checked; split and timing pending |
| 5120 | 32 | 2048 | s5120_c1_fp | 9b0212a6b99ba2cbdddfbe7d35f287d9f5459b1902c3fc47fa9f26bf392e8789 | Source identity checked; split and timing pending |

No new before/after values or per-optimization percentages are available. Existing combined-row deltas cannot establish the individual contributions.

Remaining work, in brief order: diff each generated parent against its combined fast-path child; construct meaningful single-optimization intermediate kernels while preserving the exact final kernel; record each parent SHA and patch; build and perform strict FP32 validation on every rotation slot, 20-run determinism, 300-launch stress, wrong-scale negatives, head/tail guards and hazard scanning; re-time each complete chain on physical GPU 7 with >=400 MiB full rotation, sacrificial copies and three paired orders; use standard windows unless sampled power reaches 1330 W, then use 3-second sustained windows with the last 2 seconds measured; export full continuous chain tables and individual paired deltas with percentages. Smaller bundles remain pending after the two priorities.

Resume requires an active reservation associated with the current user for the specified host and GPU 7, or explicit updated access instructions. Remote cleanup is unnecessary because no task container was created.
