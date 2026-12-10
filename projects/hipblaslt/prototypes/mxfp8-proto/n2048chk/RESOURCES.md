# n2048chk resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. User-authorized physical GPU7 only, BDF 0000:f5:00.0, logical GPU0, through 2026-12-10 07:10Z (user extension). No Conductor reservation. Relaxed gate requires zero foreign workload VRAM and GFX growth; idle driver baseline is 297766912 bytes.

Owned container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu7. Owned root: /dev/shm/rkayaith-n2048chk-gpu7-20261209, with independent workspace, venv, captures, caches and prototypes. Container task label is round8/n2048chk/gpu7. Reused immutable image 04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and shared read-only /opt/rocm, /env and Python archives. Stop evidence goes in results/final-stop-audit.json.

Stopped the owned container at2026-12-09T23:09Z. Final GPU release audit records busy0 and297832448 bytes of driver VRAM. Task artifacts, captures and tagged rejected-output tensors remain in the owned task root; tagged tensors are also backed up locally and excluded from Git. No reservation was created or modified.

Restarted the owned container at2026-12-09T23:11Z for the extended root-cause investigation. The first stop/release audits are historical; they will be replaced after the final stop.

2026-12-10T00:27:53.640922+00:00: Final task completion: all owned GPU supervisors exited; container stopped; GPU7 busy0, driver VRAM 297766912 bytes. The earlier23:09Z audit remains historical. Authorization extension through07:10Z was not exhausted.
