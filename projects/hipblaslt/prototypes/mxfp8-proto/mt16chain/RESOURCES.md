# mt16chain resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. User-authorized opportunistic use ends 2026-12-09 05:30 UTC. No Conductor reservation; retain relaxed idle/foreign-activity gates and never use a different physical GPU.

Only physical GPU 5, PCI 0000:95:00.0, is exposed as logical GPU 0 in the task GPU container. The exact KFD UUID and devices are recorded in results/gpu5-resource.json and results/container-audit.json. Smalltile GPU5 completed its final worker and stopped at 01:45:49Z; its local STATUS.md records DONE at 01:48:40Z.

Owned root: /dev/shm/rkayaith-mt16chain-20261209, including workspace, venv and prototypes. Containers: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mt16chain-cpu and rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mt16chain-gpu5. Both use task-owned mutable directories. Shared immutable assets are mounted read-only from /dev/shm/rkayaith-mi355prep-20261207: ROCm prefix at /opt/rocm, Python archives and environment sources/tools. Image ID: sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8.

One persistent SSH PTY with ControlMaster/ControlPersist and socket /tmp/mt16chain-%r@%h-%p; rsync reuses that transport for artifact directory transfers. Never stop a foreign process or container. Maintain at least 50 GiB free on root.

Both owned containers are stopped; the final audit in results/stop-audit.json checks their exact labels, mounts, image, GPU visibility and idle sleep processes before stopping. Only the CPU container was briefly restarted for an isolated source rebuild; physical GPU5 was not reused. All 30 supplied source files reproduce byte-for-byte, including tuned and split comparators.
