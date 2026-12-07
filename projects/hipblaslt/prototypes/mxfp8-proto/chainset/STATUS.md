# Chainset status

Reading the frozen casefix setup and selecting exact merged-path kernels. No coordinator message sent. No GPU workloads started.

All Python archives passed the original SHA256s and are transferring directly into /venv/wheels. The immutable casefix asmlab fixture and compiled capture shim are selected through /prototypes read-only.
Measured chainset-32_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.
Measured chainset-128_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.
Measured chainset-512_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
Measured chainset-2048_5120_1152: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
Measured chainset-32_5120_1792: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.
Measured chainset-128_1280_4096: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.
Measured chainset-32_2048_5120: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; standard windows.
Measured chainset-32_6144_25600: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.

All eight shapes completed three accepted paired orders and every strict/determinism/stress/negative/head-tail gate. The report is being verified and committed. All exact assembly SHA256s now have committed source paths: 76 existing files plus 46 archived directly as Git objects without kernel file copies in a replay workspace. Five raw final/status SHA mismatches are retained; three are equivalent after stripping wait padding. The two N=32 K=5120 status files also change executable launch guards/work mapping. No coordinator message sent yet.

Independent delivery verification passes all eight shapes, all 122 distinct exact kernel SHA256s, every buffer-rotation and correctness gate, all paired-order safeguards and all reported medians. The FlyDSL source SHA matches the pinned AITER commit. The owned container is stopped and its cleanup audit is retained. Commit/push and the single coordinator DONE message remain.
