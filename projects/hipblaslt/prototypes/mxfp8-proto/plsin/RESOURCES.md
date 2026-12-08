# plsin resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu, physical GPU5, BDF 0000:95:00.0, KFD node9, logical HIP GPU0. Explicit user authorization until approximately 2026-12-09T05:30Z. One persistent SSH PTY, control socket /tmp/plsin-persistent-%r@%h-%p. Initial GPU5 gate: 0% GFX, baseline 297766912 B VRAM, no owning workload process; host root 356 GiB free.

Own container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-plsin, label task=round8/plsin. Own mutable paths /dev/shm/rkayaith-plsin-20261208/{workspace,venv,prototypes}. Shared immutable image, ROCm prefix, environment and archives are mounted read-only. Copied rb5 generator/patches and sources into own directories for reproduction without entering or changing rb5. No other agent container or process is modified.

All GPU work uses per-workload idle checks and sampled foreign VRAM/GFX growth gates. Container stop and final state are recorded in results/final-stop-audit.json.

Final state: task-owned container stopped at 2026-12-08T23:13:51Z (results/final-stop-audit.json). GPU5 is idle at 0% GFX and baseline 297766912 B VRAM. Mutable task roots and captures remain for reproducibility. Shared read-only prefix, image, environment and all other containers remain untouched.
