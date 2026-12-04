# m0fix: single-dword M0 → LDS-DMA wait in compact-scale kernels

All dimensions are hipBLASLt descriptor M/N/K.

## What and why

`AIHPBLAS-5999-compact-scales` loads the compact weight-scale panel with `s_add_u32 m0, …` immediately followed by `buffer_load_dword … lds` (0 wait states). LLVM and the CDNA4 ISA require 1. The dwordx4 form of the same rule ships in every production DirectToLds kernel, and the hazoracle microtests never observed a failure, but no shipped kernel uses the single-dword form, so it has no shipped example and an inconclusive measurement. Every kernel behind a reported number in the three studies that use it (s4096b: M=4096 N=32 K=1280; s5120: M=5120 N=32 K=2048; m4096n128: M=4096 N=128 K=1280) was fixed and re-run with the original commands.

## Fix

- One `s_nop 0` before each single-dword M0 → LDS-DMA load (462 kernels, 462 sites). In the same pass, MFMA → `v_accvgpr_read` sites below the LLVM 12-wait rule got `s_nop` padding (22 sites, all in s4096b experimental and timestamp kernels).
- Kernels were identified by the source SHA256 recorded in each historical run record, so every fix applies to the exact bytes that were timed. `host/fix-audit.json` lists original and fixed hashes; `*/diffs/` hold one unified diff per kernel (inserted wait lines only).
- Other hazard classes are unchanged (shipped or measured-safe; see hazmap).

## Re-runs

Same `paired.py` command and manifest as the original run, kernels replaced by the fixed files, GPU 6, relaxed idle gate (foreign VRAM/GFX growth rejects a run):

- timing: s4096b final-r1..3, t6–t11, t13–t17; s5120 final-r4..6, t1–t25; m4096n128 final-r1..3, t1–t12;
- in-kernel timestamps: every original `ts*` manifest with an affected kernel, same mode (`tstamp`/`tstamp2`, graph or eager) and launch count;
- thread traces (`att.sh`) and counters (`pmc.sh`) behind reported numbers: s4096b c8; s5120 final, c6/d6A/dk5g256; m4096n128 y0, g0, final, final/`a_xm` counters.

m4096n128's original captures had been deleted by an earlier disk cleanup; `prod`, `flydsl`, `ga2d256n4` and `gb2d256n4` were re-captured with the study's own scripts from the retained libraries. Every fixed kernel's output is bitwise identical to the output recorded in the original run.

## Validation

`host/validation.txt`: 691 checks across all re-runs, 0 issues: strict FP32 probe on every slot, 20-launch determinism, output hash equal to the original run's, wrong-scale negative control fails.

## Results

Every chain step keeps its sign; most values move by ≤ 0.01–0.02 µs. Timestamp summaries match the originals within one 40–50 ns timer tick (`host/tsdiff.txt`; phase fields of no-load diagnostics are unset in both). Notable changes:

- m4096n128: compact scales −0.036 → −0.009 µs and scale-preload −0.004 → −0.056 µs (sum unchanged); final 4.240 → 4.228 µs; non-temporal 8-byte output stores at the `weight-sharing-xcd-map` row +0.10 → +0.01 µs (t2 and t6, kernels byte-identical to the originals apart from the fix); CU → L2 latency 434 → 424 cycles.
- s5120: final 4.546 → 4.518 µs, final − FlyDSL best −0.063 → −0.074 µs; activation tiles 4 ahead at the final −0.003 → −0.017 µs.
- s4096b: final 3.285 → 3.276 µs; final − FlyDSL best unchanged (−0.28 µs).

## Provenance limits

- s4096b chain-r1..3 and s5120 final-r1..3: most sources were later overwritten (hash differs from the run record); superseded by final-r runs, not re-run.
- s4096b t13–t16: the `c7` baseline file (`c7_fin.s`) no longer exists; the final-r `c7` (`c7_ep.s`) was used instead and times the same (3.38 µs).
- Dropped variants with overwritten sources: s5120 t9 `r_c6`/`r_g4`, t11 `v4`; m4096n128 t3 `d_*`, t4 `dAB`, t5 `k2AB`, t6 `sw`. m4096n128 t2–t4 use the current `y0` baseline (the t5/t6 version).
- Withdrawn from the report: the s5120 1-wave tile +0.328 µs (earlier `d_k5` source overwritten) and activation lookahead "−0.018 one step earlier" (s5120 final-r1..3).

## Files

`host/`: scripts (`m0scan*.py`, `m0prep.py`, `m0man*.py`, `m0run.sh`, queue scripts), `fix-audit.json`, `scan2.json`, logs, `validation.txt`, `tsdiff.txt`. `<study>/man/`: fixed manifests. `<study>/results/`: timing JSONs; `<study>/ts84/`: timestamp JSONs.
