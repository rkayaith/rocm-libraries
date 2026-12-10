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
2026-12-09T22:30Z: Preceding random-load controls started; prod and generated tuned base each passed130k strict +50k stress. All drain orders completed; MFMA delay15 and per-LDS-read drains rejected. MFMA delay31 passed156k strict +60k stress so far, without a proven mechanism. To preserve deadline time for a complete paired repair set if found, fullwait controls will use3000 rounds/order (234k strict total/candidate) plus50k stress/order. MFMA delay31 extension runs afterward only if no fullwait survivor.
preceding-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
panel-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
panel-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T22:45Z: Preceding controls completed: earliest observed rejection is wide-row-activation-copies (widerow-JN-fwd_w1), random-load round435 slot1,3015 bad elements. Every earlier chain row, next weights-first row, and exact previous final passed130k strict +50k stress each. Thus aligned compact scales and terminal store are not the first failing stage. Fullwait supervisor had already started the prepared ordinary-SA/SB publication controls before the lifetime-driver edit; panel-forward passed52k strict +20k stress per fused/direct candidate. It continues three panel orders, then fullwait orders. Surviving panel controls are eligible for the final paired validation set; prepared SRD/M0 lifetime controls run only if no survivor. No repair is accepted yet.
panel-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
fullwait-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
fullwait-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
fullwait-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T22:58Z: Fullwait completed. Only epilogue_overlap_both0 passed all3 orders:234k strict +150k stress. Both single-fence variants and direct_terminal_both0 rejected. Complete paired validation is running for the conservative fused control; its first sustained order is about25.8us, +6.6us over original fused and slower than FlyDSL. This preserves correctness evidence but does not meet the performance target. SRD/M0 lifetime tests are queued after that paired set; endpoint timing only if they survive and deadline time remains. No practical final is promoted.
2026-12-09T23:00Z: Lifetime sources now start from epilogue_overlap_lgkm0, then add waits before SRD or m0 changes. This holds output completion fixed and tests input-resource lifetime. Sources were rebuilt and statically scanned before their pending GPU tests. The conservative fused timing set remains a supplementary diagnostic control, because it is slower than FlyDSL; original chain attribution is unchanged.
Measured survivor-chain: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
lifetime-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
lifetime-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
lifetime-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
acc-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
acc-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
acc-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T23:09Z: BLOCKED on a practical fast correction. Earliest observed failure is wide-row-activation-copies. All original/byte/store candidates reject extended checks. Conservative fused complete waits passed234k strict+150k stress and3 paired orders, but cost+6.705us over original and+3.599us over FlyDSL. SRD/M0 lifetime controls and64-state terminal accumulator padding also rejected; the SRD control fails initial strict validation and cannot isolate the intermittent cause. The owned container is stopped; GPU release {"busy": 0, "vram_bytes": 297832448}. Report/publication pending.
2026-12-09T23:12Z: Coordinator relayed user extension: physical GPU7 authorized through about2026-12-10T07:10Z. Continuing the same task. New final constraint: keep the fused store; aim at or below18.767us prior direct final. Conservative slower-than-FlyDSL control remains ineligible. Restarting the owned container and proceeding to root-cause instrumentation. The23:09 stop audit is a completed first-epoch checkpoint, not the final task state.
2026-12-09T23:20Z: Root-cause lead found: preloop W(1) loads target v160:191, then activation/address setup writes v191 as scratch while that load is pending. W(1) completion can corrupt the scratch reads or later scratch writes can corrupt W(1). v194 is free during this setup. Minimal scratch-rename control and forced early W(1)-completion old/fixed controls are built; strict/determinism/stress tests are running sequentially on GPU7 under the extended authorization through2026-12-10T07:10Z.
v191-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
v191-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-09T23:21Z: Causal experiment confirmed the scratch alias. Forcing W(1) completion before old v191 scratch produces450482 bad elements deterministically at the first check; the identical forced completion with v194 scratch passes78k strict and50k stress in forward/reverse/random-load orders. The minimal fused repair passes the same checks so far; direct repair also tested. The repair changes16 preloop operands only, preserves native waits/PLR/fused terminal store. Corrected wide-row and descendants plus conservative fused-store optimizations are rebuilt and hazard-clean; full3-order paired chain is queued after the proof checks.
v191-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
Measured fixed-chain: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
collision-replay: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
Measured fused-tuning: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
Measured operand-priority: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
deferred-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
deferred-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
2026-12-09T23:41:40.595066+00:00: Root-cause proof passes for both fused scratch-repair and fused forced-completion repair:234k strict +150k stress each, three orders; original forced completion fails450482 elements at round0 in every order. The direct-only early source-scan synchronization race is recorded and excluded from this proof; both exact source epochs are preserved. Corrected full chain passed all3 paired sustained orders. Fused terminal address/pack tuning reaches19.003us versus22.097us FlyDSL; final candidate selection and strong varied-input validation remain pending.
deferred-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
collision-write-replay: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
Measured memory-tuning: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
Measured fused-tail: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
repair-forward: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
2026-12-09T23:58:12.713883+00:00: Masked fused-tail store passed complete three-order strict/determinism/stress/negative/head-tail paired set; it saves0.124us versus the fused address/pack parent. Only the eligibility compare changes21 to22; the existing dynamic D SRD clips the last32 token rows. Selected final fused_tail is undergoing three extended orders and five new input seeds. An independent terminal VGPR accumulator-handoff candidate is prepared and will run only after this full validation ends, to test the remaining gap to18.767us.
repair-reverse: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
2026-12-10T00:05Z: Audited generated seed supervisor and fixed its obsolete-wait splice before execution; manifest loading and idle checks now remain intact. Root-cause proof now checks the independent schedule-only repair at exact source SHA for all three orders. Static scratch audit covers the final chain (zero overlaps). Collision tensor analysis rerun successfully with strict JSON and explicit nonmatching first-failure bit patterns.
repair-random-load: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-seed1: {"seed": 1, "returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-seed7: {"seed": 7, "returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-seed31: {"seed": 31, "returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-seed123: {"seed": 123, "returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-seed2048: {"seed": 2048, "returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
Measured final-chain: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
final-route: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": true}
final-route-negative: {"returncode": 0, "foreign_vram_max": 0, "foreign_gfx_ns_growth": 0, "pass_": false}
2026-12-10T00:25Z: Selected fused_tail passed all three extended repair orders, five independent seeds, full three-order paired final path, and positive/negative active route guards. Final path median18.867us versus22.173us FlyDSL; corrected previous direct control18.766us. Terminal VGPR handoff benchmark is running sequentially, after final validation; no new final selected yet.
Measured vgpr-handoff: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
2026-12-10T00:27:53.640922+00:00: Final fused_tail retained. Terminal VGPR postcopy loses0.0136us (spread0.0038); overlapped handoff gives+0.0078us (spread0.0326), so neither improves the final. All owned GPU supervisors finished; owned container stopped and physical GPU7 released. Source/evidence and report publication pending.
