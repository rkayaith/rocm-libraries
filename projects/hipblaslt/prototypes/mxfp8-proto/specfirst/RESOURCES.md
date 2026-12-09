# specfirst resources

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu; opportunistic GPUs 0/2/6/7 authorized to 04:30/08:10/05:30/05:30 UTC 2026-12-09. No Conductor reservation. Actual amd-smi BDF/node pairs: GPU0=0000:05:00.0/node3; GPU2=0000:65:00.0/node4; GPU6=0000:e5:00.0/node8; GPU7=0000:f5:00.0/node6. GPUs3/5 excluded.

Own containers rkayaith-aiter-custom-hipblaslt-image-proto-fullci-specfirst{0,2,6,7}; roots /dev/shm/rkayaith-specfirst{0,2,6,7}-20261209, task label round8/specfirst. Four independent mutable environments/captures/JIT caches. Reuse only immutable shared MI355prep image/prefix/archives/env. SSH control socket /tmp/specfirst-persistent-%r@%h-%p. Every workload gated on idle/foreign-activity, deadline and 50 GiB free root floor.

Final state: all four own containers stopped and verified exited; results/final-stop-audit.json records each immutable image and root free space. Shared read-only resources and foreign containers/processes preserved. Physical GPUs 0/2/6/7 used; GPUs3/5 excluded.
