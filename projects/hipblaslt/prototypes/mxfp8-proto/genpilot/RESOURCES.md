# genpilot resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; physical GPU 7 only, BDF 0000:f5:00.0, KFD node 6. Task-owned root /dev/shm/rkayaith-genpilot-20261208; container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genpilot; mounts workspace, venv and prototypes under that root. Shared mi355prep ROCm prefix, env and Python archives are read-only. SSH control socket /tmp/genpilot-persistent-%r@%h-%p.

Final status: owned container stopped after the three accepted standard GPU7 paired orders. Shared immutable image, ROCm prefix, env and Python archives remain untouched. Root free space remained approximately 356 GiB.
