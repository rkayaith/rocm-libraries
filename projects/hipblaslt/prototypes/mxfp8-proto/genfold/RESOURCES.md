# genfold resources

Own local checkout: round8/genfold/checkout; generator package bytes match d5561bca418204e94cba19b7efee2cf71d275e00 with an empty source.diff. Own venv and cpu-deps reside beside it. Offline CPU tools are read from round8/casefix/environment/rocm-ci. Exact hashes are recorded in evidence. Git alternates read genpilot7 objects; preserve the alternate until this checkout is repacked independently.

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. Persistent SSH socket: /tmp/genfold-persistent-%r@%h-%p. Staging: /dev/shm/rkayaith-genfold-20261210/staging. Owned mutable roots: /dev/shm/rkayaith-genfold-gpu{4,5}-20261210/{workspace,venv,prototypes}. Physical GPU4: BDF 0000:85:00.0, KFD node7. Physical GPU5: BDF 0000:95:00.0, KFD node9. Explicit grant: 2026-12-10T16:47Z–2026-12-11T00:47Z. Both containers are stopped; results/stop-audit.json records their final states.

Owned containers: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genfold-gpu4 (7912bb94bc8c30c8b53a73e0fefa0cf52530b6d161a4f764c2c8fa73a1770aac) and rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genfold-gpu5 (9e1842e519bb7f00c3a92f7dd22eefc8309c3300409719d2c20020cef6d353a7). Task label: round8/genfold. Startup verified labels, image, topology and mount ownership. No foreign container was entered or stopped.

Immutable image: sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Read-only shared assets: /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Consumer prefix: /opt/rocm. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH. Root had 75 GiB free at startup; the enforced floor is 50 GiB. Both shapes passed pinned environment/source audits and every accepted run's idle/foreign-activity gate.
