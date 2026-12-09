# plsinkeep resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. Physical GPU 5 only, BDF 0000:95:00.0, KFD node 9. User authorization ends 2026-12-09T23:15Z. Relaxed idle/foreign-activity gate required before each workload. Persistent SSH control socket: /tmp/plsinkeep-persistent-%r@%h-%p.

Owned container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-plsinkeep-gpu5, task label round8/plsinkeep/gpu5. Owned remote root: /dev/shm/rkayaith-plsinkeep-gpu5-20261209, separate workspace, venv, cache, captures and prototypes. Container creation and mount ownership audit in workspace/results/container-audit.json. Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; shared read-only /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Initial root free 258 GiB. No GPU 6 or 7 workload or container created.

Final state: owned container stopped after all measurement and validation; `results/final-stop-audit.json` records the stopped state, exact image and root free space (175.9 GiB). Only physical GPU 5 was used. No reservation was created.
