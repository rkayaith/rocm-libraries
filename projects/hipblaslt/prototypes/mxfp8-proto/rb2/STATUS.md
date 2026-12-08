# RB2 rebuild status

Reading common instructions; scope is hipBLASLt M=1152 N=128 K=5120, physical GPU 5 on smci355-ccs-aus-n15-17. Authorized GPU access through approximately 2026-12-09 05:30Z. Will create isolated RB2 container, directories, checkout and caches; shared assets read-only.

Conductor and Herdr skills read. HERDR_ENV=1 verified. No subagents or inter-agent messages.

User scope change: second priority dropped entirely. No Investigated without gain variants will be rebuilt or timed. SSH authenticated using the RB2 persistent session. GPU 5 verified as BDF 0000:95:00.0, KFD node 9, card57/renderD184; idle with no running processes. Root free 341 GiB. RB2 resources recorded: /dev/shm/rkayaith-rb2-20261208/{workspace,venv,prototypes}, container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb2, task label round8/rb2. Shared immutable ROCm /dev/shm/rkayaith-mi355prep-20261207/rocm and environment /env sources mounted read-only.

All 28 new kernels assembled; hazard scanner clean. GPU 5 idle gate passed; pinned PyTorch/AITER and unchanged FlyDSL configuration smoke checks passed. Starting the full main-chain paired set.
Measured rb2-128_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.

All main-chain GPU validation and timing completed: 3 accepted standard orders, 64-slot full rotation, all strict FP32/determinism/300-stress checks, negative/head/tail guards and foreign-activity/drift gates passed. No default-settings failure or fallback; all 26 patches ported. Container stopped, root free space above 50 GiB. Source commit 30ed037982f4f09b63547cd8b477308aa51eac40 pushed after rebasing on remote head. RESULTS.md/results.json generated; verifying every immutable kernel link before final result publication.

All 29 immutable kernel links and the pinned FlyDSL source return HTTP 200. Committed source bytes match every recorded SHA256. RESULTS.md and results.json are complete, including default/tuned/final paired deltas, noise, per-row provenance and all accepted validation/timing artifacts. Only the main chain was rebuilt; no Investigated without gain variants. Final delivery contains no captures, native binaries or duplicated environment sources.
