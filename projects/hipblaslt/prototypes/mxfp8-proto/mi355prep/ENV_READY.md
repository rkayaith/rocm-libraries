# MI355X environment ready

Task A passed on physical GPU 7. The complete pinned CI installation file/symlink verification, all 14,841 AITER source reference hashes, every frozen chain source hash, Torch GPU/mapped-library/ldd audit and strict hipb_mm/FlyDSL smoke checks pass. Acceptance evidence is in results/full-ci-install-audit.json, results/aiter-source-check.json, results/source-preflight.json, results/torch-smoke.json and results/aiter-smoke.json. The AITER smoke audit now scans the task-owned /venv/cache/aiter path. The prior SSH timeout diagnosis is superseded: the single persistent connection authenticated after the expected SUT delay.

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. Reusable image: rkayaith-aiter-custom-hipblaslt-image-mi355prep-base:46930039836, immutable ID sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. This slim Ubuntu 24.04/Python 3.12/build-tools image contains no ROCm prefix in its layers. The complete immutable ROCm prefix is /dev/shm/rkayaith-mi355prep-20261207/rocm on the host, mounted read-only at /opt/rocm for every consumer.

The environment is ROCm 10.3.0.dev0 from rocm-libraries CI run 46930039836, TheRock 38faae63e02b7050279a6897528409631a50b700, rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c, TheRock torch 2.16.0a0+rocm10.3.0a20261127, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL 0.4.0. Installed-manifest SHA256 is 3194bf2ce49d773db3b1f414ac2cd7214f6aec4913cca535726b1a012dd09aa7. Native wheel ROCm paths are redirected to /opt/rocm, with no alternate ROCm library loaded.

To start an independent second container on physical GPU 6, run the exact drivers/start_gpu6.sh script on the host. The host copy is /dev/shm/rkayaith-mi355prep-20261207/workspace/drivers/start_gpu6.sh. It creates /dev/shm/rkayaith-mi355gen-20261207/{workspace,venv,prototypes} and container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen from the immutable image ID. It exposes only GPU 6 card49/renderD176 plus /dev/kfd, derives GPU 6's ROCR UUID from KFD topology node 8 after checking BDF 0000:e5:00.0, and sets HIP_VISIBLE_DEVICES=0. The GPU 6 container has separate workspace, venv, captures, JIT caches and results; /prototypes uses its own directory. It borrows only the ROCm prefix, pinned Python archives at /dev/shm/rkayaith-mi355prep-20261207/venv/archives, and immutable /env sources/tools read-only. It verifies all files, installs its own pinned Python environment and rebuilds its own extensions. It never enters or changes the mi355prep container.

Execute on the host after checking GPU 6 has no foreign activity and after recording the new resource paths in mi355gen's resource ledger:

```bash
bash /dev/shm/rkayaith-mi355prep-20261207/workspace/drivers/start_gpu6.sh
```

The start script rejects pre-existing task directories or a pre-existing mi355gen container rather than modifying them. If mi355gen already prepared its own resources, reuse only the immutable image/prefix and adapt its own container mounts. Do not rerun this script over its existing state. Keep all shared read-only assets and the reusable image available until mi355gen finishes; stop only the owning task container. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH is set.

Use one persistent SSH connection and reuse its control socket for transfers. The mi355prep connection uses ControlMaster=auto, ControlPersist=yes and /tmp/mi355prep-persistent-%r@%h-%p, with no short timeouts. Let initial SUT authorization finish.
