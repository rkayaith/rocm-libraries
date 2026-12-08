# s4trace resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; user authorization permits physical GPU6 (BDF 0000:e5:00.0, card49/renderD176) until about 2026-12-09T05:30Z (extended by the user at 2026-12-08T21:38Z) despite absent Conductor reservation. GPU7 belongs to unbundle. Before every GPU action, the host driver checks GPU6 busy=0, baseline VRAM below 400 MB, and zero foreign workload VRAM; accepted runs also require no foreign GFX counter growth. Initial live GPU6 VRAM was 297766912 B with 0% busy. Remote root had 362 GiB available; all work is in tmpfs and the root floor is 50 GiB.

Task-owned container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4trace has separate /workspace, /venv, JIT caches and /prototypes rooted in /dev/shm/rkayaith-s4trace-20261208. Immutable shared image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 and /dev/shm/rkayaith-mi355prep-20261207/{rocm,env,venv/archives} are mounted read-only. No mutable s4eight resource is reused. Persistent SSH ControlPath /tmp/s4trace-persistent-%r@%h-%p is reused for transfers and all commands; slow SUT authorization resolved normally.

Source inherited from immutable s4eight kernel commit 48fa7f34a80d76750f82847e876caf2ae9ecbe8f; matching local bytes are in specs/manifest.json and inherited source audits. Delivery checkout is s4trace/delivery-rocm, with sparse checkout restricted to the new task directory. All Git commands run within that checkout.

2026-12-08T23:18:08Z: User-stop complete. Task-owned container stopped; own GPU/queue processes terminated. GPU6 idle at 297766912 B baseline VRAM; root free 380551348224 B. Remote task tmpfs retained as evidence. No GPU work will resume under this task.
