# rb4 resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu, physical GPU 3, BDF 0000:75:00.0, KFD topology node 2, logical HIP GPU 0. User authorizes GPUs 3–7 until approximately 2026-12-09 05:30Z. One persistent SSH connection through /tmp/rb4-persistent-%r@%h-%p.

Task-owned container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb4; label task=round8/rb4. Bind roots /dev/shm/rkayaith-rb4-20261208/{workspace,venv,prototypes}; shared read-only assets /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Root free space 341 GiB before creation, minimum 50 GiB enforced throughout. Captures and JIT caches in task-owned tmpfs.

Final state: owned container stopped after the four small chains and independent default-parent correctness probes. results/final-stop-audit.json records the final Docker state. Shared mounts were not changed. Both large-N shapes received no GPU work from rb4.
