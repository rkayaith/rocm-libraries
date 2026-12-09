# split5998 resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; physical GPU 7 only, BDF 0000:f5:00.0, KFD node 6. Authorized until about 23:15Z on 2026-12-09 by corrected brief and coordinator. No Conductor reservation. Persistent SSH control socket /tmp/split5998-persistent-%r@%h-%p.

Task-owned container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-split5998, task label round8/split5998; remote root /dev/shm/rkayaith-split5998-20261209 with separate workspace, venv, prototypes, captures and JIT caches. Start script checks container task label and all bind mounts before entering it. Immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; only shared read-only assets from /dev/shm/rkayaith-mi355prep-20261207: ROCm prefix mounted at /opt/rocm, pinned package archives and environment sources. Own container install passed EXACT_ENV_INSTALLED and shim build.

Initial root free space 296 GiB and /dev/shm free space 1189 GiB. GPU 7 initial process snapshot contains one foreign PID with zero VRAM and zero graphics usage. The supervisor enforces relaxed idle/foreign-activity gate, authorization deadline and 50 GiB root floor before every GPU workload. GPUs 5/6 excluded.

Final state: task-owned container stopped after BATCH_DONE 6. Stop audit: results/final-stop-audit.json. All accepted workloads used only physical GPU 7 with zero foreign VRAM or graphics growth. Task-owned captures and legacy ABI assets remain under the recorded remote root for reproduction. Shared containers and assets were left intact.
