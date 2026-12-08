# rb5 resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu, physical GPU 5, BDF 0000:95:00.0, KFD node 9, logical HIP GPU 0. Explicit authorization until approximately 2026-12-09 05:30Z. One persistent SSH PTY through /tmp/rb5-persistent-%r@%h-%p.

Own container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb5; label task=round8/rb5. Own writable roots /dev/shm/rkayaith-rb5-20261208/{workspace,venv,prototypes}. Shared immutable image/prefix/environment/archives are read-only; no other container is entered or modified. Root minimum 50 GiB; foreign GPU activity gates required before each workload and sampled during paired runs.

Final state: own container stopped after all measurements and fresh default-kernel disassembly. Writable rb5 resources retained for reproducibility; shared immutable prefix/image/environment and all other containers untouched.
