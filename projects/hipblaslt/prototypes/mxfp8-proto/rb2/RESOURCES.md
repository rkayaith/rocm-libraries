# RB2 resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. Only physical GPU 5, BDF 0000:95:00.0, KFD node 9, card57/renderD184, exposed as logical HIP GPU 0. User explicitly authorized GPUs 3–7 through approximately 2026-12-09 05:30Z; the relaxed idle/foreign-activity gate remains mandatory. Zero-VRAM stale process entries with no activity do not prevent idle access; timing samples reject any foreign allocated VRAM or increasing compute counters.

Task-owned container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb2. Label task=round8/rb2, workspace=aiter-custom-hipblaslt-image. All writable mounts belong to /dev/shm/rkayaith-rb2-20261208/{workspace,venv,prototypes}. Captures, JIT caches, Python environment, results and generated/ported kernels are independent RB2 state. Container ownership and exact device/mount mappings are retained in results/ownership.json and results/container-audit.json. Initial root free space: 341 GiB; minimum gate: 50 GiB.

Shared immutable assets: image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Shared mounts are read-only; no other task's container is entered. Consumer ROCm prefix is /opt/rocm.

One persistent interactive SSH session is reused for all remote commands. Control socket: /tmp/rb2-persistent-%r@%h-%p. Directory-level rsync transfers reuse this socket. Local delivery checkout: tmp/gap-prototype-20261201/round8/rb2/checkout; remote rkayaith/rocm-libraries, destination rkayaith/mxfp8-proto. Every Git action is scoped to RB2's checkout; repository root is verified before checkout changes.

The RB2 container is stopped after successful measurement and result retrieval. Shared assets and other containers remain available.
