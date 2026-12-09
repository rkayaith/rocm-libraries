# genpilot3 resources

Host `smci355-ccs-aus-n15-17.cs-aus.dcgpu`; physical GPU 7 only, BDF `0000:f5:00.0`, logical HIP GPU 0. User authorization ends about 2026-12-09 05:30Z; no Conductor reservation. Every GPU batch checks zero foreign workload VRAM/compute and idle GPU; driver allocation below 400 MB is allowed. Root free-space floor is 50 GiB.

Own container `rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genpilot3`, labels `workspace=aiter-custom-hipblaslt-image`, `task=round8/genpilot3`; verified exited at 2026-12-09 00:50:47Z. Own remote roots `/dev/shm/rkayaith-genpilot3-20261208/{workspace,venv,prototypes}`. Own local checkout `round8/genpilot3/checkout`; all git commands use this checkout explicitly. Persistent SSH ControlPath `/tmp/genpilot3-persistent-%r@%h-%p`.

Shared immutable image `sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8`; shared `/dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}` mounts read-only at `/opt/rocm`, `/env`, and `/venv/archives`. Own captures, JIT builds, venv and generated kernels remain separate. The own container was stopped after final validation and three timing orders. Root free at shutdown: 379755233280 bytes (353.7 GiB). Artifacts and all shared assets are retained; no foreign container was touched.
