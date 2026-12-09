# fixsched resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; user authorized opportunistic physical GPU 2 until 2026-12-09 08:10 UTC, GPU 7 until 2026-12-09 05:30 UTC, no Conductor reservation. Foreign zero-VRAM idle contexts allowed; check idle before each workload and sample foreign activity during timing.

Independent containers rkayaith-aiter-custom-hipblaslt-image-proto-fullci-fixsched2 and rkayaith-aiter-custom-hipblaslt-image-proto-fullci-fixsched7; independent host roots /dev/shm/rkayaith-fixsched{2,7}-20261209, mutable venvs, captures and JIT caches. GPU 2 is BDF 0000:65:00.0 / KFD node 4; GPU 7 is BDF 0000:95:00.0 / KFD node 9. Immutable shared ROCm prefix mounted read-only at /opt/rocm, shared image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8.

Initial root free 353.5 GiB, minimum 50 GiB enforced before each workload. Initial selected-GPU VRAM 297766912 bytes, no foreign workload memory/activity. Persistent SSH control socket /tmp/fixsched-persistent-%r@%h-%p; all command execution reuses one SSH PTY.

Final state: both task containers stopped (docker inspect reports exited and Running=false); each recorded in results/gpu{2,7}/final-stop-audit.json and combined in results/final-stop-audit.json. Shared immutable resources preserved.
