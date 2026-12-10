# n2048chk resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. User-authorized physical GPU7 only, BDF 0000:f5:00.0, logical GPU0, through 2026-12-10 07:10Z (user extension). No Conductor reservation. Relaxed gate requires zero foreign workload VRAM and GFX growth; idle driver baseline is 297766912 bytes.

Owned container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu7. Owned root: /dev/shm/rkayaith-n2048chk-gpu7-20261209, with independent workspace, venv, captures, caches and prototypes. Container task label is round8/n2048chk/gpu7. Reused immutable image 04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and shared read-only /opt/rocm, /env and Python archives. Stop evidence goes in results/final-stop-audit.json.

Stopped the owned container at2026-12-09T23:09Z. Final GPU release audit records busy0 and297832448 bytes of driver VRAM. Task artifacts, captures and tagged rejected-output tensors remain in the owned task root; tagged tensors are also backed up locally and excluded from Git. No reservation was created or modified.

Restarted the owned container at2026-12-09T23:11Z for the extended root-cause investigation. The first stop/release audits are historical; they will be replaced after the final stop.

2026-12-10T00:27:53.640922+00:00: Final task completion: all owned GPU supervisors exited; container stopped; GPU7 busy0, driver VRAM 297766912 bytes. The earlier23:09Z audit remains historical. Authorization extension through07:10Z was not exhausted.

2026-12-10T00:35:14.933995+00:00: Reopened coordinator review; same task-owned container restarted under renewed GPU7 authorization through2026-12-10T07:10Z. The00:27 stop audit is historical until this review finishes.
2026-12-10T01:30:29.597610+00:00: Final reviewed direct_entry_trim_byte passes all three reordered paired orders,624k strict checks/300k stress, five seeds and corrected active positive/negative route probes. Final18.674us; paired-3.497us versus FlyDSL,-0.103us versus corrected previous direct,-0.208us versus current fused. Retain faster hand SA byte reads and lean direct store. Provenance audit reconstructs and hashes the pre-scan parent epoch; kernel bytes are unchanged. All own supervisors exited; owned container stopped; GPU7 busy0 and297766912 driver bytes. Source/evidence and report publication pending.
