# n2048chk status

2026-12-09T21:31Z: Read brief/common/coordinator/fix rules; persistent SSH authenticated. Physical GPU7 idle (297766912-byte driver baseline, no workload PID). Preparing independent container and sources; deadline 23:15Z.
chain-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
chain-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
chain-random-load: {"returncode": 134, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
endpoints-random: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
endpoints-reverse-load: {"returncode": 134, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T21:44Z: Reproduced intermittent strict failure in epilogue_overlap, reverse slots, round4 slot3: 3043 bad elements. All lie in token864:959 / feature960:991 (one wave, full tile). Full preceding rows passed 60 all-slot rounds and 3000 stress per row. Endpoints subsequently passed 300 rounds/50000 stress both random and reverse+own concurrent load. Retained failure output; testing conservative memory completion controls and fitting missing K contributions. Concurrent-load first attempt aborted at daemon thread teardown after passing kernels; thread shutdown fixed and subsequent load run exited cleanly.
race-forward: {"returncode": 1, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
race-reverse: {"returncode": 1, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
race-random-load: {"returncode": 1, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
race-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
race-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
race-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
scale-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
scale-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T22:00:29.045843+00:00: Additional checks rejected original direct_terminal and compact-scale row. Immediate vmcnt(0) after B32 DTL also failed in compact row (reverse round2391 slot2). Ordinary register load + explicit LDS write/publication currently passes all completed 78k-slot-check controls. Testing three orders, then a complete paired safe chain and five new input seeds. Correction: the first endpoint concurrent-load run also returned 134 at old daemon teardown; its checks passed but gate rejected it. Fixed thread shutdown runs exit cleanly.
scale-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
completion-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
completion-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
completion-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T22:11Z: Completion controls rejected both vmcnt(0) and regular SA publication plus vmcnt(0); regular publication is not a validated repair. Coordinator-requested SA byte reads built for compact/fused/direct candidates. The compact byte-read candidate also failed extended strict checks (forward round1640 slot18), so aligned scale reads alone do not explain correctness. Three-order timing and all required short validation are queued after extended byte-read checks.
unaligned-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
unaligned-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
unaligned-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
Failure tensors originally reused per-label names; short wrong-scale probes overwrote those tensor files. Earlier strict JSON rejections and the first locally preserved fused tensor remain intact. Future saved tensors include output-run tags. failure-wave-analysis.json marks overwritten negative tensors.
Measured unaligned-chain: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
drain-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T22:24Z: Complete paired set accepted (3 rotated orders, 26 slots >400MiB, 3s sustained/last2s; strict/determinism/300 stress and negative/head/tail pass for every timed variant). Original direct minus original fused = -0.153us (spread0.035); byte SA reads alone=-0.057us (spread0.020); byte reads plus direct=-0.184us (spread0.033). Original fused minus exact previous final=+0.309us (spread0.037). These remain diagnostic because originals and byte controls failed extended checks. Drain-forward rejected frontier_delay stress and mfma_delay15 strict. More drain orders, 5000-round preceding-row load tests and 5000-round full-LGKM output-frontier controls are queued sequentially.
drain-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
drain-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
