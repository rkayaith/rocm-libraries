# n128chk resources

Own checkout: round8/n128chk/checkout on branch rkayaith/mxfp8-proto. Initial HEAD 4e29dba8bf2d2bf1af5f8f85ccf304c43aaddaa4. Git runs only there.

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu, persistent SSH socket /tmp/n128chk-persistent-%r@%h-%p. Physical GPU6, BDF 0000:e5:00.0, KFD node8; authorized until 2026-12-09T23:15Z without reservation. Initial GFX0%, VRAM297766912 B, no running processes, root178 GiB free.

Own container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n128chk-gpu6, label round8/n128chk/gpu6; root /dev/shm/rkayaith-n128chk-gpu6-20261209. Own bootstrap /dev/shm/rkayaith-n128chk-bootstrap. Independent workspace, venv, captures and caches. Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and read-only /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Consumer prefix /opt/rocm. start.sh verifies labels and mounts before starting.

Final state 2026-12-09T22:04Z: owned container stopped; no task GPU process remains. Stop audit records GPU6 GFX0%, VRAM297766912 B and no running processes. Shared immutable assets remain available.
