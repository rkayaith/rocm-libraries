# mt16trim resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. Latest user authorization recorded by the coordinator at 2026-12-09T15:16Z permits physical GPUs 5, 6 and 7 for eight hours, until 23:15Z; no Conductor reservation. Use GPU 5 for hipBLASLt descriptor M=1152, N=32, K=5120 and GPU 6 for M=1792, N=32, K=5120. GPU 7 is unused. Keep the relaxed idle/foreign-activity gate and at least 50 GiB free on root.

Owned root: /dev/shm/rkayaith-mt16trim-20261209/{workspace,venv,prototypes}. Containers: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mt16trim-{cpu,gpu5,gpu6}, labeled workspace=aiter-custom-hipblaslt-image and task=round8/mt16trim. Each GPU container exposes only its physical GPU as logical GPU 0; resource JSON records UUID, BDF, idle state and deadline. Mutable resources are task-owned; CPU and GPU containers intentionally use this task’s environment and artifacts.

Immutable image: sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Shared read-only prefix: /dev/shm/rkayaith-mi355prep-20261207/rocm at /opt/rocm. Shared environment sources and Python archives are mounted read-only. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH.

One persistent SSH PTY uses /tmp/mt16trim-%r@%h-%p; rsync uses the same socket. Stop only the task’s three containers once all owned workloads exit.
