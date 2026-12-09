# sepopt resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; physical GPUs 5/6/7 (BDF 95/e5/f5, KFD nodes 9/8/6), logical GPU 0 in independent containers. Authorization until 2026-12-09 23:15Z, no Conductor reservation; relaxed idle/foreign-activity gate required before every workload. Persistent SSH control socket /tmp/sepopt-persistent-%r@%h-%p.

Task containers rkayaith-aiter-custom-hipblaslt-image-proto-fullci-sepopt-gpu{5,6,7}, labels round8/sepopt/gpu{5,6,7}; remote roots /dev/shm/rkayaith-sepopt-gpu{5,6,7}-20261209. Each has separate writable workspace, venv/captures/cache and prototypes. Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and read-only /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Initial root free 295.81 GiB; /dev/shm free 1172.76 GiB. Own-container labels and mounts checked before entry.

Final state: all three task containers are stopped. Stop audits are in results/gpu{5,6,7}/final-stop-audit.json. Own mutable remote roots and immutable ABI capture remain at the recorded locations for reproduction; shared read-only image/prefix/environment remain available.
