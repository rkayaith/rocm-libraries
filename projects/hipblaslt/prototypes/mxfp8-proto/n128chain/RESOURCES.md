# n128chain resources

Owned local checkout: round8/n128chain/checkout. Target branch rkayaith/mxfp8-proto in rkayaith/rocm-libraries. All git operations run only there.

Owned GPU6 container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n128chain-gpu6, label round8/n128chain/gpu6. Remote root /dev/shm/rkayaith-n128chain-gpu6-20261209. Host smci355-ccs-aus-n15-17.cs-aus.dcgpu. One persistent SSH socket /tmp/n128chain-persistent-%r@%h-%p. Authorization until 2026-12-09T23:15Z; no reservation. Initial gate: GPU6 GFX 0%, VRAM 297861120 bytes; one idle foreign KFD context with zero VRAM and zero GFX. Root free 176 GiB.

Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and read-only /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. /opt/rocm is the only consumer prefix. Every mutable container mount belongs to this task. GPU5 is authorized but unused.

Final state: the owned GPU6 container is stopped, verified in results/gpu6/final-stop-audit.json. No owned GPU workload remains. GPU5 was unused. All accepted data use physical GPU6.
