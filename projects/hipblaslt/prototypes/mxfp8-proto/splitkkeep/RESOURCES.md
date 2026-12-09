# splitkkeep resources

Owned checkout: round8/splitkkeep/checkout, branch rkayaith/mxfp8-proto from rkayaith/rocm-libraries. All git operations run there. Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; one persistent SSH ControlMaster socket /tmp/splitkkeep-persistent-%r@%h-%p. GPU authorization expires about 2026-12-09T23:15Z; no Conductor reservation.

Owned GPU6 container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-splitkkeep-gpu6, label round8/splitkkeep/gpu6. Remote root /dev/shm/rkayaith-splitkkeep-gpu6-20261209 with independent workspace, venv, captures, caches and prototypes. GPU6 BDF 0000:e5:00.0, KFD node 8. Initial gate: GFX 0%, VRAM 297766912 bytes, no processes; root free 185 GiB.

Owned GPU7 container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-splitkkeep-gpu7, label round8/splitkkeep/gpu7. Remote root /dev/shm/rkayaith-splitkkeep-gpu7-20261209 with independent workspace, venv, captures, caches and prototypes. GPU7 BDF 0000:f5:00.0, KFD node 6. finalchk2 completed its measurements and stopped its container before GPU7 use; docker inspect confirmed false. Initial gate: GFX 0%, VRAM 298065920 bytes; one idle foreign KFD context with zero VRAM and zero GFX usage. Root free 188 GiB.

Shared immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Shared read-only assets: /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives}. Single consumer ROCm prefix /opt/rocm. Task-owned label and mount audits precede every first container action. At least 50 GiB root free is required by the batch gate.

Final state (2026-12-09T21:50Z): GPU6 container stopped after all three full validations, paired sets and proofs. GPU7 container was stopped immediately on revocation. Both stop audits are retained under results/gpu{6,7}/final-stop-audit.json. No owned GPU workload remains. All accepted data use physical GPU6.
