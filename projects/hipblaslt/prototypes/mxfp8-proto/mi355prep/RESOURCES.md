# MI355X preparation resources

All remote resources are on smci355-ccs-aus-n15-17.cs-aus.dcgpu. Only physical GPU 7 (0000:f5:00.0) is used by mi355prep. The user assigned physical GPU 6 independently to mi355gen. Check root free bytes >=53687091200 before every batch.

| Resource | Exact location/name | Purpose | State |
|---|---|---|---|
| Local directory | tmp/gap-prototype-20261201/round8/mi355prep | Drivers, expected rows, evidence and handoff | Created |
| Remote directory | /dev/shm/rkayaith-mi355prep-20261207 | Task assets entirely in executable tmpfs | Created; retained |
| Remote prefix directory | /dev/shm/rkayaith-mi355prep-20261207/rocm | Complete hash-verified CI ROCm installation, mounted read-only at /opt/rocm | Shared immutable asset; preserve for mi355gen |
| Remote sources directory | /dev/shm/rkayaith-mi355prep-20261207/env | Clean pinned AITER sources and pinned TheRock artifact tools | Shared read-only asset; preserve for mi355gen |
| Remote venv directory | /dev/shm/rkayaith-mi355prep-20261207/venv | Python runtime, task-owned captures, caches, downloaded CI archives | Created; preserve pinned archives for mi355gen |
| Remote Python archives | /dev/shm/rkayaith-mi355prep-20261207/venv/archives | Exact hash-checked casefix Python packages | Shared read-only asset; preserve for mi355gen |
| Remote workspace directory | /dev/shm/rkayaith-mi355prep-20261207/workspace | Tooling and remote acceptance evidence | Created; retained |
| Remote prototypes directory | /dev/shm/rkayaith-mi355prep-20261207/prototypes | Exact historical source and required launch ABI captures | Created; only selected historical launch writing Y exported per capture; initial broader preparation included subsequently reassigned shapes |
| Container | rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355prep | Task-owned GPU 7 container, ID 5b54880e26e5e79726ff25cd831c3318dca38b89209c2d945b7a69a01771b540 | Last confirmed running with sleep infinity; stop not possible after SSH failure |
| Image | rkayaith-aiter-custom-hipblaslt-image-mi355prep-base:46930039836 | Slim no-ROCm image with Ubuntu/Python/build prerequisites, ID sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 | Created; shared immutable image; preserve for mi355gen |

No GPU 6 container or directory was created by mi355prep. drivers/start_gpu6.sh is a prepared independent setup script only. No timing batch was started. Pending local SSH/SCP attempts owned by this task were stopped so they cannot issue late commands. All remote evidence and tmpfs assets are retained because access failed; no other user's processes or containers were touched.
