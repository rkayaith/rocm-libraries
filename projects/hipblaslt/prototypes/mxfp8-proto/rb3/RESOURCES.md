# rb3 resources

Host: smci355-ccs-aus-n15-17.cs-aus.dcgpu. User-authorized physical GPU 7, BDF 0000:f5:00.0; logical GPU 0, UUID derived from KFD topology. No Conductor mutations. One persistent SSH control socket: /tmp/rb3-persistent-%r@%h-%p.

Owned container: rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb3, label task=round8/rb3. Owned root: /dev/shm/rkayaith-rb3-20261208, workspace/venv/prototypes isolated. All writable bind mounts are owned; image and /opt/rocm, /env, pinned archives and /legacy-cap are read-only shared assets. Original capture is mounted read-only at /legacy-cap, with no capture copies. Fresh default captures and every generated binary/cache are task-owned tmpfs. Root free space checked >=50 GiB; first probe ~341 GiB.

Local checkout: round8/rb3/checkout, repository root verified before sparse checkout. Remote tracking branch: rkayaith/mxfp8-proto.

Owned container stopped at 2026-12-08T22:11:06.80348385Z; root free 354.3 GiB. Only rb3 resources stopped; shared immutable mounts and other containers untouched. Full audit in results/container-stop-audit.json. Task-owned tmpfs retains exact captures and assembly caches for follow-up.
