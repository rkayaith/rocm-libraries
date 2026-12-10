# repstep resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu. Physical GPU 5 only, BDF 0000:95:00.0, KFD node 9, logical GPU 0 inside the container. User-authorized use through approximately 2026-12-10 07:10Z; the driver enforces 07:05Z. No Conductor reservation. Each GPU run requires the relaxed idle/foreign-activity gate; zero foreign VRAM and no foreign GFX growth during accepted windows. Other GPUs remain outside this task.

Owned container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-repstep-gpu5, task label round8/repstep/gpu5. Owned root /dev/shm/rkayaith-repstep-gpu5-20261209, with separate workspace, venv, caches, captures and prototypes. Startup script and container audit are retained. Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Shared /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives} mounts are read-only, with the ROCm prefix exposed only at /opt/rocm. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH.

Persistent SSH session and control socket /tmp/repstep-%r@%h-%p reused for commands and rsync. Initial remote root free space 179 GiB; all workloads enforce a 50 GiB floor. Local Git operations are confined to round8/repstep/checkout. Frozen input commits are plsinkeep 9a28bfd4, n128chain eb147c62 and finalchk1 b0fea2c2. The final report records immutable links to the exact rebuilt and timed kernels.

Reviewed follow-up finished on the same owned physical GPU 5. The owned container is stopped; results/stop-audit.json records Running=false and 154.9 GiB root free. No other resource was stopped or changed.

The attribution follow-up reused the owned container and physical GPU 5, copied the pinned generator into the task-owned directory, and stopped the container after validation, three paired orders and graph-node counts. No shared source or other container was changed.
