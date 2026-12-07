# MI355X generation resources

Applying the Herdr skill for the single final coordinator message and the Conductor ownership rules for the user-selected remote host. Shared immutable image/prefix will be identified by mi355prep/ENV_READY.md; no other agent's container, mutable cache, directory or process will be entered or modified.

| Resource | Location | Purpose | State |
|---|---|---|---|
| Local task directory | tmp/gap-prototype-20261201/round8/mi355gen | Own configs, generator source snapshot, drivers, evidence and results | Created |
| Generator snapshot | mi355gen/generator | Exact Git archive of 0dc576dd7fc, unmodified | Created; text only |
| Remote host | smci355-ccs-aus-n15-17.cs-aus.dcgpu | Physical GPU 6 only; root disk floor 50 GiB | SSH verified; task completed |

ENV_READY accepted. Planned/authorized resources on smci355: /dev/shm/rkayaith-mi355gen-20261207/workspace (task scripts/results), /dev/shm/rkayaith-mi355gen-20261207/venv (separate Python/captures/caches), /dev/shm/rkayaith-mi355gen-20261207/prototypes (frozen own sources), and rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen (GPU 6 only). Reuse immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and read-only ROCm prefix /dev/shm/rkayaith-mi355prep-20261207/rocm. The producer's pinned archives and immutable /env sources are mounted read-only. Start script audits ownership/mounts/devices before start and rejects foreign GPU 6 VRAM before smoke workloads.

Created all planned task-owned resources and started the GPU 6 container; native/source audits and smoke acceptance passed. Captures are under the task-owned /venv/captures tmpfs and are excluded from delivery. The single required historical w2n4 capture was exported read-only from cv350 with its Y-writing launch and required buffers only, transferred as a 26 MiB compressed archive, and extracted into the task-owned /prototypes/round7/s4096/results/cap/w2n4; source hashes are in required-capture-transfer.json. No ROCm payload/image was copied. The persistent smci355 socket /tmp/mi355gen-persistent-%r@%h:%p serves all commands/transfers; the read-only cv350 export used its own transport.

Completion: the corrected batch reported BATCH_DONE 4. The task-owned container is stopped (running=false), verified by final-stop-audit.json; the immutable image and read-only shared ROCm prefix remain available. All three task tmpfs directories are retained for reproducibility; captures, binaries and caches are excluded from the committed delivery. Root free space at stop was 105.268 GiB, above the 50 GiB floor. Static and final GPU 6 clock/power evidence is in results/gpu-static.json.
