# hazsweep: gfx950 software-managed hazards in the round-8 finals and in production

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs). Timing on physical GPU 5 (PCI `0000:98:00.0`, dedicated, relaxed idle gate per run); correctness checks, stress tests and microbenchmarks on shared dev GPU 7 (`0000:f9:00.0`); guard-buffer fault tests on GPU 5 only after 10:45 UTC (see [Cross-process corruption](#cross-process-corruption-during-fault-tests)). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-hazsweep` (round7 env image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, ROCm 7.2.3 LLVM (`roc-7.2.3 f58b06dc`). hipBLASLt problem dimensions throughout: M = H2 (weight rows), N = T (tokens), K = H1.

## Summary

- Rules: llc pads M0 → LDS-DMA (1 wait state) and a dozen other gfx950 hazards ([section 1](#1-the-llvm-rules-and-what-llc-does-that-our-assembly-does-not)). [hazscan.py](patches/hazscan.py) implements them on disassembly with the CFG and agrees with ROCm 7.2.3 llc on 36 of 37 MIR test pairs (the 37th is a newer main-only rule). LLVM-compiled FlyDSL code is clean.
- Sites: 12 of 19 finals have M0 → LDS-DMA sites (4-204), and the hand-patched TensileLite-based ones also have `v_cmp` → `v_cndmask`, `v_cmpx` → `v_readfirstlane`, VALU → `v_permlane*_swap` and VALU → MFMA sites, mostly in generated paths our launches do not take. Every production DTL kernel of the 48 epic shapes has 32-60 M0 sites and 23-83 others; the shipped skinny decode kernels 16-32.
- The M0 hazard did not manifest: 1.0e12 wave-level LDS-DMA loads issued right after an SALU M0 write (MUBUF and global forms, dword and dwordx4) in a microbenchmark with a failing stale-M0 control, 0 mismatches; unmodified production `hipb_mm` 1,000,000 launches each at M=1152 N=32/128/512 K=5120 plus 50k-200k at four more shapes and contention runs, 0 bitwise mismatches. The big8k one-off failure is not explained by it.
- Fix cost (all rules, s_nop; strict, 20× deterministic, 300-launch stress, bitwise equal to the original, negatives fail): at most +0.06 µs (n512c `c6-asr` +0.05, l512 +0.06-0.08, m4096n128 +0.014, s25600b +0.07 full rotation / +0.008 shared), everything else −0.04 to +0.01. Production with the fix: −0.16 to +0.29 µs, within noise.
- Full rotation (activations and scales per slot) changes the margins vs FlyDSL best where activations are large: n512c −1.81 → −0.54 µs, n2048b −3.11 → −1.79, m1792n512 −3.64 → −2.68, l512 −10.1 → −8.7, l128 −2.69 → −2.34; route512 chain B −0.06 → +0.91 (behind). [Table](#2-finals-fixed-re-validated-and-re-timed).
- Timer artifact: under full rotation the variant directly after hipbmm inherits hipbmm's below-cap clock (hipbmm 830-850 W at 2197 MHz vs ours/FlyDSL 1000 W at ~2060) and runs up to 0.5 µs faster at power-capped shapes. It made the fix look like +0.49 µs at n2048b/s25600b and biases coverage-style tables (`prod`, then ours) toward ours. Rule: sacrificial variant after hipbmm or AB/BA order, plus a duplicate as a check ([details](#paired-timer-position-effect)).
- Out-of-bounds reads: route512 chain B from R6 `t48-d2r3l` on reads 256 B past the activation buffer (last-iteration prefetch of the non-existent K tile 20 with a bound that does not follow the advancing SRD base), and 256 B past the activation scales until `r6-sps`; `r6-sps`/`r6-asr` (12.13 / 12.02 µs) were timed with it. Outputs bitwise correct; [srdbfix.py](patches/srdbfix.py) fixes it at −0.015 / −0.005 µs. All other finals, n512c rows and production kernels at 27 shapes are clean.
- Fault tests on a shared GPU corrupt other processes' kernels: a production check of mine ran wrong (NaNs, nondeterministic) during my own fault window and is clean outside it; dec25600's vmcnt store-ordering failure fell in the same window and was retracted. The vmcnt store-counting rule is reported for information only (the ISA and LLVM document in-order completion).

## 1. The LLVM rules and what llc does that our assembly does not

### Rules (llvm-project main `ee2a053d`, 2026-12-03)

All software-managed wait states for gfx950 come from [GCNHazardRecognizer.cpp](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp); gfx950 is generation GFX9 with `HasGFX940Insts` and `HasGFX950Insts` ([GCNSubtarget.h](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNSubtarget.h)). A wait state is one instruction; `s_nop N` counts N + 1. The rules that can fire in our kernels:

| Rule (hazscan name) | Producer → consumer | Wait states | LLVM source | CDNA4 ISA Table 11 |
|---|---|---:|---|---|
| `m0-ldsdma` | SALU writes M0 → LDS-DMA load (`buffer_load … lds`, `global_load_lds_*`), also `s_sendmsg`, `s_movrel*`, `ds_*addtid` | 1 | [checkReadM0Hazards L1927-L1933](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1927-L1933), called at [L606-L614](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L606-L614) / [L767-L775](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L767-L775) when [hasReadM0LdsDmaHazard (GFX9) GCNSubtarget.h L603-L605](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNSubtarget.h#L603-L605); `isLdsDma` covers MUBUF and global/scratch LDS loads | "SALU writes M0 → LDS add-TID instruction, buffer_store_LDS_dword, scratch or global with LDS = 1: 1" (MUBUF `buffer_load … lds` is not listed) |
| `valu-sgpr-vmem` | VALU writes an SGPR → VMEM reads it (SRD, soffset) | 5 | [checkVMEMHazards L1397-L1419](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1397-L1419) | 5 |
| `valu-sgpr-valu` | VALU writes an SGPR/VCC (v_cmp, v_readfirstlane, carry-out) → VALU reads it | 2 | [checkVALUHazards L1756-L1790](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1756-L1790) (`hasVDecCoExecHazard` = GFX940) | 2 as a constant, 0 as carry-in (LLVM also pads carry-in reads of VCC) |
| `valu-vgpr-readlane` | VALU writes a VGPR → `v_readlane`/`v_readfirstlane` reads it | 1 | [L1792-L1809](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1792-L1809) | 1 |
| `valu-exec-rwlane` | VALU writes EXEC (v_cmpx) → `v_readlane`/`v_readfirstlane`/`v_writelane` | 4 | [L1792-L1809](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1792-L1809) | 4 |
| `valu-sgpr-lanesel` | VALU writes the lane-select SGPR → `v_readlane`/`v_writelane` | 4 | [checkRWLaneHazards L1890-L1910](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1890-L1910) | 4 |
| `trans-use`, `dstsel-fwd` | TRANS result → non-TRANS VALU; SDWA / op_sel-hi / FP8 / FP4 conversion result → VALU | 1 | [L1703-L1755](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1703-L1755) | 1 |
| `store-war` | wide VMEM store (> 64 bits of data) → VALU overwrites its data VGPRs | 2 (BUF with SGPR soffset: 1) | [createsVALUHazard L1492](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1492), [SOFFSET window L1563](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L1563); SGPR-soffset case added by [62b7cf96](https://github.com/llvm/llvm-project/commit/62b7cf9623fc310525f39ed69aaecc318a909731) (gfx950 data corruption repro; ROCm 7.2.3 llc inserts 0) | 1 / 2, "BUFFER_STORE_* that use an SGPR for offset do not require any wait states" |
| `valu-mfma-src`, `valu-exec-mfma` | legacy VALU writes a VGPR → MFMA reads it (A, B, C or a scale operand); VALU writes EXEC → MFMA | 2; 4 | [checkMAIHazards90A L3551-L3610](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L3551-L3610) | ISA MFMA dependency tables |
| `mfma-mfma-srcab`, `mfma-mfma-srcc` | XDL MFMA writes → MFMA reads as A/B; as C (same opcode, full overlap: 0) | passes + 3 + 1 (16x16x128 f8: 12; 32x32x64 f8: 20); passes + 2 | [L3354-L3400](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L3354-L3400), [L3466-L3549](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L3466-L3549) | |
| `mfma-raw`, `mfma-waw`, `mfma-srcc-war` | XDL MFMA writes → VALU / VMEM / DS reads (incl. `v_accvgpr_read`) or writes; MFMA reads C → VALU writes it | 12 / 20 (8 / 16 passes); WAR 7 / 15 | [checkMAIVALUHazards L3736-L4036](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L3736-L4036) | |
| `valu-permlane` | VALU writes a VGPR → `v_permlane16/32_swap` reads it; v_cmpx → permlane | 2; 4 | [checkPermlaneHazards L3660-L3698](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/GCNHazardRecognizer.cpp#L3660-L3698) (`hasPermlaneForwardingHazard` = gfx950) | "VALU writes vdst → V_PERMLANE* reads vdst: 2" |

Also on gfx950 (not a wait state): `v_pk_add_f32` / `v_pk_mul_f32` with `op_sel:[0,1]` and `v_pk_fma_f32` with op_sel on src1/src2 are invalid encodings ([cfc479d8](https://github.com/llvm/llvm-project/commit/cfc479d87d4e)); none of our kernels uses them. ISA reference: AMD Instinct CDNA4 ISA, section 4.5 "Manually Inserted Wait States (NOPs)", Table 11 (pages 20-21 of 600).

### Checker and fixer, cross-checked against llc

[patches/hazscan.py](patches/hazscan.py) assembles a kernel (or takes a code object; `HZ_SYM` restricts it to one kernel of a library), disassembles it with `llvm-objdump -l`, builds the control-flow graph (labels, branch offsets) and applies every rule above, searching producers backwards over all predecessor paths like `getWaitStatesSince`. `fix` inserts `s_nop` before the consumer's source line (line table from `clang -g`) and rescans until clean.

Cross-check ([llc/mk_mir.py](llc/mk_mir.py), [llc/crosscheck.sh](llc/crosscheck.sh)): 37 producer → consumer pairs written as MIR with no wait states between, run through ROCm 7.2.3 `llc -mcpu=gfx950 -run-pass=post-RA-hazard-rec`; hazscan computes the same number of wait states for 36 of 37. The one difference is `store-war` with an SGPR soffset (llc 0, hazscan 1), which is main's rule from 62b7cf96, newer than ROCm 7.2.3. Selected rows: M0 → LDS-DMA 1; v_readfirstlane → buffer soffset 5; VALU → MFMA scale operand 2; MFMA 16x16x128 f8 → `v_accvgpr_read` 12, 32x32x64 f8 → 20; v_cmp → v_cndmask 2; VALU → `v_permlane16_swap` 2; `v_cvt_pk_bf16_f32` → VALU 0; SDWA WORD_1 → VALU 1.

LLVM-compiled code as a control: the 8 FlyDSL final ISAs dumped by earlier case studies have 0 sites, except 4 MFMA srcC partial-overlap windows that only main's per-producer window ([1c694b9a](https://github.com/llvm/llvm-project/commit/1c694b9a7163)) counts. So llc (7.2.3) satisfies every rule except those main-only refinements, and anything hazscan reports in our code is something llc would have padded.

### What our assembly and TensileLite output lack

Sites per rule (before fixing; [results/scan-orig.json](results/scan-orig.json), production from [results/prodscan.json](results/prodscan.json)):

| Kernel | `m0-ldsdma` | `valu-sgpr-valu` | `valu-exec-rwlane` | `valu-mfma-src` | `valu-permlane` | `mfma-raw` | `valu-sgpr-vmem` | `valu-vgpr-readlane` | total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| big16k-c10 (final) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| l128-c6-sp (final) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| l512-c6 (final) | 64 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 64 |
| m128b-wd (final) | 132 | 44 | 13 | 4 | 4 | 0 | 0 | 0 | 197 |
| m128c-pq (final) | 123 | 42 | 13 | 4 | 4 | 0 | 0 | 0 | 186 |
| m1792n512-c10-asr (final) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| m32b-prsL (final) | 204 | 40 | 12 | 4 | 6 | 0 | 0 | 0 | 266 |
| m32b-s5ds (final) | 196 | 40 | 12 | 4 | 6 | 0 | 0 | 0 | 258 |
| m4096n128-c12_fin (final) | 112 | 40 | 15 | 2 | 4 | 0 | 0 | 0 | 173 |
| n2048b-e3ws (final) | 109 | 4 | 3 | 0 | 4 | 0 | 0 | 0 | 120 |
| n512c-c6-asr (final) | 4 | 5 | 1 | 1 | 8 | 9 | 0 | 0 | 28 |
| route512-r6-asr (final) | 32 | 5 | 1 | 1 | 8 | 0 | 0 | 0 | 47 |
| s25600b-r8y-l (final) | 144 | 40 | 15 | 52 | 4 | 0 | 0 | 0 | 255 |
| s4096b-c8_fin (final) | 123 | 40 | 15 | 4 | 4 | 0 | 0 | 0 | 186 |
| s5120-c8_fin (final) | 84 | 40 | 15 | 4 | 4 | 0 | 0 | 0 | 147 |
| skinny-m1152_n1 (final) | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| skinny-m1152_n4 (final) | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| skinny-m4096_n1 (final) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| skinny-m4096_n4 (final) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| production MT64x64x256 (9 shapes, M×N×K: 4096×32×1280, 8192×32×1280, 5120×32×2048 …) | 40 | 40 | 15 | 4 | 24 | 0 | 0 | 0 | 123 |
| production MT32x128x256 (1 shape, M×N×K: 8192×128×1280) | 48 | 40 | 15 | 4 | 24 | 0 | 0 | 0 | 131 |
| production MT128x128x128 (1 shape, M×N×K: 25600×128×6144) | 37 | 39 | 14 | 0 | 8 | 0 | 0 | 0 | 98 |
| production MT256x256x128 (8 shapes, M×N×K: 8192×2048×1280, 4096×8192×1280, 8192×8192×1280 …) | 58 | 39 | 14 | 0 | 16 | 0 | 0 | 0 | 127 |
| production MT128x320x128 (2 shapes, M×N×K: 1152×8192×5120, 1152×16384×5120) | 49 | 3 | 14 | 0 | 12 | 0 | 0 | 0 | 78 |
| production MT224x256x128 (3 shapes, M×N×K: 5120×8192×2048, 1792×8192×5120, 1792×16384×5120) | 60 | 3 | 14 | 1 | 16 | 0 | 0 | 0 | 94 |
| production skinny `gemm_BM16_TN2_LANES` (6 shapes, M×N×K: 4096×1×1280, 8192×1×1280, 5120×1×2048 …) | 0 | 32 | 0 | 0 | 0 | 0 | 0 | 0 | 32 |
| production skinny `gemm_BM16_TN1_LANES` (5 shapes, M×N×K: 1152×1×5120, 1792×1×5120, 1152×4×5120 …) | 0 | 16 | 0 | 0 | 0 | 0 | 0 | 0 | 16 |
| production skinny `gemm_BM1_TN1_LANES` (1 shape, M×N×K: 25600×1×6144) | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| production MT256x128x128 (1 shape, M×N×K: 4096×2048×1280) | 54 | 39 | 14 | 1 | 8 | 0 | 0 | 0 | 116 |
| production MT160x256x128 (2 shapes, M×N×K: 5120×2048×2048, 25600×2048×6144) | 55 | 3 | 14 | 1 | 16 | 0 | 0 | 0 | 89 |
| production MT96x128x128 (2 shapes, M×N×K: 5120×512×2048, 1152×2048×5120) | 33 | 3 | 14 | 2 | 4 | 0 | 0 | 0 | 56 |
| production MT128x128x128 (2 shapes, M×N×K: 8192×512×1280, 1792×2048×5120) | 37 | 39 | 14 | 0 | 8 | 0 | 0 | 0 | 98 |
| production MT128x32x256 (1 shape, M×N×K: 25600×32×6144) | 48 | 40 | 15 | 4 | 24 | 0 | 0 | 0 | 131 |
| production MT128x64x128 (1 shape, M×N×K: 4096×512×1280) | 32 | 39 | 14 | 2 | 4 | 0 | 0 | 0 | 91 |
| production MT64x64x256 (2 shapes, M×N×K: 1152×512×5120, 1792×512×5120) | 40 | 40 | 15 | 4 | 24 | 0 | 0 | 0 | 123 |
| production MT224x256x128 (1 shape, M×N×K: 25600×512×6144) | 60 | 3 | 14 | 1 | 16 | 0 | 0 | 0 | 94 |

- Hand-written emitters that already pad M0 (big16k `emitq`, m1792n512 `gen64`, l128 `gen.py`, skinny `gen3`) have no M0 sites; every TensileLite-derived kernel has them, in our hand-patched fast paths and in the generated code.
- The other rules fire almost only in TensileLite-generated code paths that our launches do not execute (StreamK fixup `v_cmpx` → `v_readfirstlane`, wave-search `v_cmp` → `v_cndmask`, GSU/beta store paths, activation `v_permlane*_swap`). Production kernels carry the same sites: every production MXFP8 DTL kernel of the 48 epic shapes has 32-60 M0 sites and 23-83 other sites; the shipped skinny decode kernels (`gemm_BM16_…`) have 16-32 `v_cmp` → `v_cndmask` sites.
- Executed sites in our fast paths beyond M0: s25600b's per-K-tile scale dword (`v_lshl_or_b32 v87` → first two MFMAs, 2 + 1 wait states, 48 sites); n512c `c6-asr` `v_accvgpr_read` 5-7 wait states after an MFMA (needs 12) is only reachable from the generic GSU tail path; skinny M=1152 has 2 `v_cmp` → `v_cndmask` sites in the fast path.

### Does the M0 hazard manifest?

No, not on this MI350X with these instruction forms, in three independent tests:

1. Microbenchmark [micro/m0dma.cpp](micro/m0dma.cpp) (inline asm, so llc does not pad inside it; [micro/build.sh](micro/build.sh)): each wave issues 32 `s_add_u32 m0, base, j*SLOT` immediately followed by an LDS-DMA load, each to its own LDS slot, then checks all slots against the source. 2048 workgroups × 4 waves per launch, every CU fully occupied. Negative control (load 5 uses the previous slot's M0, as a stale M0 would) fails every round (20,971,520 / 83,886,080 mismatched dwords in 10 launches); with the hazard pattern: `buffer_load_dword … lds` 3.4e11 wave-level loads, `buffer_load_dwordx4 … lds` 1.7e11, `global_load_lds_dword` 3.4e11, `global_load_lds_dwordx4` 1.7e11, all 0 mismatched dwords ([results/m0dma.log](results/m0dma.log)). The ISA table lists only the global/scratch LDS forms; they did not fail either.
2. Unmodified production `hipb_mm` (default solution, real API; each kernel has 37-60 M0 sites): [patches/prodstress.py](patches/prodstress.py) builds 4-16 distinct input sets (strict-probe data from different seeds; each set's first output validated with the strict FP32 probe and kept as its fixed reference), then launches in CUDA-graph replays of 8 × sets back-to-back launches plus 10 % eager launches, comparing every output bitwise. M=1152 N=32/128/512 K=5120: 1,000,000 launches each; M=1152 N=2048 K=5120: 200,000; M=25600 N=32 K=6144 and M=25600 N=512 K=6144: 100,000; M=5120 N=16384 K=2048: 50,000; with a BF16 matmul loop on a second stream (contention): 200,000 (N=32/128/512) and 20,000 (M=25600 N=512). 0 mismatches.
3. Every validation run of this sweep (300-launch bitwise stress of all 19 original finals, full rotation) passes, as in the case studies.

So the big8k one-off strict failure is not explained by this hazard. The fixes below are still what LLVM and the ISA require.

## 2. Finals: fixed, re-validated and re-timed

Method. For each final: `orig` = the case study's final assembly as committed (hashes [kernels/orig/SHA256SUMS](kernels/orig/SHA256SUMS)); `m0` = coverage's `hazfix.py` (M0 → LDS-DMA only); `hz` = `hazscan.py fix` (all rules). Harness: coverage's `rt.py` (big16k lineage) with the production capture of the shape and each kernel launched with the case study's launch (grid, WGM word, StreamK fields; [specs/](specs)). FlyDSL: the tuned production call plus the best configurations coverage and the case studies found, on the same buffers. Two bindings, each paired over all variants: full rotation (`RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales; ≥ 400 MiB, more than the 256 MB MALL) and shared activations (weights and weight scales rotate over 72 slots, activations shared: the case studies' original binding). Each run has 4 forward/reverse passes; first pass 5 runs per binding ([summary.txt](results/summary.txt), biased by the position effect below), final pass as described under the table; gate PASS in every run (GPU 5 idle before/after, no foreign VRAM or GFX activity sampled). µs = median over runs; Δ = median (min to max) of per-run paired differences.

Validation ([patches/valsum.py](patches/valsum.py), [results/valsum.json](results/valsum.json)): every orig/m0/hz kernel passes the strict probe on all slots (full rotation), is bitwise deterministic over 20 launches, passes a 300-launch bitwise stress (vs production where the kernel is bitwise equal to it, else vs its own first output), is bitwise equal to its original (all fixed outputs equal the original outputs), and fails the rolled-weight-scale negative control.

Final numbers ([results/table-z.md](results/table-z.md), [results/summary-z.txt](results/summary-z.txt)): every spec re-timed with a sacrificial copy of the original as the first variant after hipbmm (`zz`, see [Paired-timer position effect](#paired-timer-position-effect)); full rotation 3 runs in the order original, M0-only, fixed, plus for s25600b, n2048b, n512c, l512 and m4096n128 3 runs in the reverse order (fixed first), pooled (AB/BA); shared activations 3 runs. "Recorded final" is the case study's published number (shared activations, except big16k). Fixed = all rules.

| Case study | M | N | K | Sites fixed: M0→LDS-DMA / other rules | Recorded final µs | Shared activations: original / fixed µs | Δ fixed − original | Full rotation: original / fixed µs | Δ fixed − original | M0-only fix Δ (full rotation) | Runs (shared / full) |
|---|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---|
| m32b | 1152 | 32 | 5120 | 196 / 62 | 4.513 | 4.509 / 4.524 | -0.007 (-0.022 to +0.031) | 4.617 / 4.610 | +0.002 (-0.010 to +0.003) | +0.006 (-0.004 to +0.010) | 3 / 3 |
| m32b | 1792 | 32 | 5120 | 204 / 62 | 5.052 | 5.026 / 5.039 | +0.013 (-0.010 to +0.020) | 5.128 / 5.130 | +0.002 (-0.078 to +0.090) | -0.043 (-0.047 to +0.051) | 3 / 3 |
| m128b | 1152 | 128 | 5120 | 132 / 65 | 6.404 | 6.367 / 6.355 | -0.038 (-0.097 to -0.012) | 6.607 / 6.587 | -0.016 (-0.074 to +0.078) | +0.022 (-0.090 to +0.062) | 3 / 3 |
| m128c | 1152 | 128 | 5120 | 123 / 63 | 5.52 | 5.511 / 5.472 | -0.034 (-0.038 to -0.033) | 5.712 / 5.690 | -0.021 (-0.023 to -0.021) | -0.028 (-0.029 to -0.019) | 3 / 3 |
| s25600b | 25600 | 32 | 6144 | 144 / 111 | 27.34 | 27.230 / 27.239 | +0.008 (-0.011 to +0.044) | 26.979 / 27.173 | +0.066 (-0.279 to +0.700) | +0.246 (-0.124 to +0.337) | 3 / 6 |
| n2048b | 1152 | 2048 | 5120 | 109 / 11 | 20.78 | 20.807 / 20.855 | +0.007 (+0.004 to +0.052) | 22.932 / 22.877 | -0.055 (-0.137 to +0.012) | +0.011 (-0.012 to +0.059) | 3 / 6 |
| s4096b | 4096 | 32 | 1280 | 123 / 63 | 3.285 | 3.292 / 3.293 | +0.000 (-0.002 to +0.002) | 3.322 / 3.323 | +0.001 (-0.001 to +0.004) | +0.001 (-0.001 to +0.002) | 3 / 3 |
| n512c + align512 | 1152 | 512 | 5120 | 4 / 24 | 10.190 | 10.148 / 10.206 | +0.059 (+0.058 to +0.063) | 11.804 / 11.844 | +0.047 (+0.034 to +0.057) | -0.004 (-0.040 to +0.019) | 3 / 6 |
| route512 chain B + align512 | 1152 | 512 | 5120 | 32 / 15 | 12.019 | 11.964 / 11.950 | -0.014 (-0.024 to -0.013) | — | — | — | 3 / 0 |
| skinny | 1152 | 1 | 5120 | 0 / 2 | 3.045 | 3.035 / 3.035 | +0.001 (-0.002 to +0.001) | 3.039 / 3.039 | +0.001 (+0.001 to +0.002) | — | 3 / 3 |
| skinny | 1152 | 4 | 5120 | 0 / 2 | 3.421 | 3.405 / 3.403 | -0.001 (-0.004 to +0.001) | 3.424 / 3.425 | +0.002 (-0.000 to +0.002) | — | 3 / 3 |
| skinny | 4096 | 1 | 1280 | 0 / 0 | 2.780 | 2.780 / (no site) | 0 | 2.776 / (no site) | 0 | — | 3 / 3 |
| skinny | 4096 | 4 | 1280 | 0 / 0 | 2.851 | 2.843 / (no site) | 0 | 2.843 / (no site) | 0 | — | 3 / 3 |
| s5120 | 5120 | 32 | 2048 | 84 / 63 | 4.546 | 4.511 / 4.509 | -0.003 (-0.004 to -0.002) | 4.598 / 4.596 | -0.003 (-0.006 to -0.003) | -0.003 (-0.003 to -0.003) | 3 / 3 |
| l128 | 25600 | 128 | 6144 | 0 / 0 | 39.60 | 40.131 / (no site) | 0 | 40.188 / (no site) | 0 | — | 3 / 3 |
| l512 | 25600 | 512 | 6144 | 64 / 0 | 85.50 | 86.491 / 86.649 | +0.060 (+0.006 to +0.158) | 85.225 / 85.385 | +0.079 (-0.077 to +0.375) | +0.021 (-0.124 to +0.093) | 3 / 6 |
| m4096n128 | 4096 | 128 | 1280 | 112 / 61 | 4.240 | 4.211 / 4.219 | +0.008 (+0.006 to +0.013) | 4.259 / 4.272 | +0.014 (+0.010 to +0.021) | +0.014 (+0.011 to +0.017) | 3 / 6 |
| m1792n512 | 1792 | 512 | 5120 | 0 / 0 | 11.91 | 11.894 / (no site) | 0 | 13.071 / (no site) | 0 | — | 3 / 3 |
| big16k | 5120 | 16384 | 2048 | 0 / 0 | 163.96 (full rotation) | 162.268 / (no site) | 0 | 162.119 / (no site) | 0 | — | 3 / 3 |

Ours (the fixed kernel where it has sites) against FlyDSL's best configuration on the same buffers and against hipbmm, both bindings; these replace the shared-activation margins of the case studies:

| Case study | M | N | K | Ours (fixed) − FlyDSL best, shared activations | Ours (fixed) − FlyDSL best, full rotation | FlyDSL best µs (shared / full) | hipbmm µs (shared / full) | Ours (fixed) − hipbmm, full rotation |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| m32b | 1152 | 32 | 5120 | -0.924 (-0.959 to -0.916) | -0.909 (-0.911 to -0.904) | 5.457 / 5.514 | 16.381 / 16.577 | -11.958 (-12.043 to -11.936) |
| m32b | 1792 | 32 | 5120 | -0.954 (-1.003 to -0.951) | -0.926 (-0.956 to -0.893) | 5.994 / 6.060 | 16.551 / 16.645 | -11.483 (-11.550 to -11.468) |
| m128b | 1152 | 128 | 5120 | -1.280 (-1.353 to -1.257) | -1.219 (-1.249 to -1.124) | 7.635 / 7.809 | 17.639 / 18.714 | -12.129 (-12.134 to -11.955) |
| m128c | 1152 | 128 | 5120 | -2.168 (-2.193 to -2.139) | -2.122 (-2.132 to -2.119) | 7.635 / 7.809 | 17.639 / 18.714 | -13.017 (-13.032 to -12.950) |
| s25600b | 25600 | 32 | 6144 | -0.794 (-0.799 to -0.726) | -0.875 (-1.243 to -0.595) | 28.032 / 28.105 | 39.495 / 40.064 | -12.934 (-13.582 to -12.506) |
| n2048b | 1152 | 2048 | 5120 | -3.110 (-3.118 to -3.050) | -1.813 (-2.131 to -1.545) | 23.970 / 24.671 | 28.791 / 33.067 | -10.194 (-10.323 to -10.036) |
| s4096b | 4096 | 32 | 1280 | -0.263 (-0.265 to -0.261) | -0.278 (-0.278 to -0.276) | 3.557 / 3.599 | 9.086 / 9.135 | -5.812 (-5.813 to -5.808) |
| n512c + align512 | 1152 | 512 | 5120 | -1.805 (-1.809 to -1.798) | -0.531 (-0.543 to -0.522) | 12.011 / 12.379 | 24.146 / 25.700 | -13.847 (-13.885 to -13.831) |
| route512 chain B + align512 | 1152 | 512 | 5120 | -0.060 (-0.061 to -0.056) | — | 12.011 / — | 24.146 / — | — |
| skinny | 1152 | 1 | 5120 | -1.594 (-1.594 to -1.578) | -1.576 (-1.596 to -1.565) | 4.629 / 4.616 | 5.077 / 5.111 | -2.071 (-2.076 to -2.070) |
| skinny | 1152 | 4 | 5120 | -1.423 (-1.425 to -1.419) | -1.431 (-1.433 to -1.428) | 4.827 / 4.855 | 5.357 / 5.376 | -1.951 (-1.956 to -1.950) |
| skinny | 4096 | 1 | 1280 | -0.110 (-0.118 to -0.108) | -0.113 (-0.116 to -0.111) | 2.893 / 2.887 | 3.990 / 3.988 | -1.213 (-1.219 to -1.211) |
| skinny | 4096 | 4 | 1280 | -0.162 (-0.182 to -0.094) | -0.204 (-0.205 to -0.201) | 3.006 / 3.048 | 4.023 / 4.034 | -1.193 (-1.194 to -1.178) |
| s5120 | 5120 | 32 | 2048 | -0.048 (-0.048 to -0.046) | -0.022 (-0.023 to -0.016) | 4.556 / 4.616 | 11.948 / 11.994 | -7.399 (-7.402 to -7.398) |
| l128 | 25600 | 128 | 6144 | -2.686 (-2.791 to -2.644) | -2.336 (-3.303 to -2.194) | 42.802 / 42.525 | 52.951 / 47.291 | -7.115 (-8.425 to -6.886) |
| l512 | 25600 | 512 | 6144 | -10.087 (-10.486 to -9.251) | -8.885 (-9.312 to -8.585) | 96.736 / 94.302 | 103.121 / 99.642 | -14.415 (-14.754 to -13.946) |
| m4096n128 | 4096 | 128 | 1280 | -0.767 (-0.772 to -0.756) | -0.825 (-0.833 to -0.819) | 4.986 / 5.100 | 9.988 / 10.123 | -5.847 (-5.859 to -5.842) |
| m1792n512 | 1792 | 512 | 5120 | -3.636 (-3.737 to -3.633) | -2.678 (-2.682 to -2.661) | 15.549 / 15.737 | 24.572 / 26.018 | -12.961 (-12.978 to -12.947) |
| big16k | 5120 | 16384 | 2048 | -34.186 (-34.394 to -34.033) | -33.359 (-33.382 to -33.002) | 196.560 / 195.479 | 205.467 / 206.412 | -44.222 (-44.357 to -43.926) |

Full rotation costs the hand-written kernels relative to FlyDSL where the activations are large and re-read: n512c 1.81 → 0.54 µs, n2048b 3.11 → 1.79, m1792n512 3.64 → 2.68, l512 10.1 → 8.7, l128 2.69 → 2.34; route512 chain B goes from −0.06 (shared) to +0.91 µs behind FlyDSL (fixed `r6-asr` 13.29 vs 12.38, [z-r512fixx](results/summary-z.txt)). The small-N and decode kernels are unchanged (±0.03).

### Fix cost

With the order bias removed, the all-rules fix costs at most +0.06 µs: n512c `c6-asr` +0.047 (full) / +0.059 (shared), l512 +0.06-0.08 (inside its ±0.3 µs run spread), m4096n128 +0.014, s25600b +0.07 full (pooled AB/BA, range −0.28 to +0.70) / +0.008 shared; every other final −0.04 to +0.01. The M0-only fix is the same within noise. Before the order correction the first full-rotation runs showed +0.49 µs at s25600b and n2048b ([results/summary.txt](results/summary.txt)); that was the timer artifact below, not the wait states.

Two scheduling alternatives were built and measured (paired, 5 runs, both bindings): [m0sched.py](patches/m0sched.py) moves an M0 write above the preceding instruction where legal instead of padding (68 of 109 sites at n2048b, 40 of 64 at l512, few elsewhere because LDS-DMA loads come in back-to-back pairs); [scalesched.py](patches/scalesched.py) moves s25600b's per-tile `s_waitcnt vmcnt` and SRD increments below the scale-dword VALU so the first MFMA needs no s_nop (24 tiles). These were timed before the order correction (order: original, `hz`, `hs`), so only `hs` against `hz` is meaningful and only under shared activations is it free of the position gradient: n2048b −0.001 vs −0.015, l512 −0.020 vs +0.023, s25600b −0.017 vs −0.013 µs against the original (5 runs each). Scheduling gains nothing over s_nop padding (the padding costs nothing measurable to begin with), so the fixed kernels in the tables use s_nop.

### Paired-timer position effect

Under full rotation the variant timed directly after the hipbmm production variant runs up to 0.5 µs faster at shapes where our kernels sit at the 1000 W cap (M=1152 N=2048 K=5120, M=25600 N=32 K=6144):

- Code-placement sweep of n2048b (0-60 bytes of `s_nop` before the K loop, original and fixed, one paired run set of 34 variants, 3 runs): only the first variant after prod (original, pad 0) is fast, 22.63 µs; every other pad of the original 23.02-23.12, the fixed kernel at every pad 23.05-23.15. Loop alignment does not matter.
- Reordered `[o4, h0, o0, h4]`: o4 now fast (22.31-22.52), o0 slow (22.90-23.04). s25600b `[h0, o4, o0, h4]`: the fixed kernel h0 fastest (26.87-26.97). With `zz` (a copy of the original) first, `zz` takes the gain (22.29-22.53) and original and fixed are equal.
- Characterization ([patches/q11.sh](patches/q11.sh), 3 runs each): without the hipbmm variant no slot is fast (o0 / o4 / h0 22.81-22.96); with FlyDSL directly after hipbmm FlyDSL gains the same ~0.6 µs (24.10-24.39 vs 24.63-24.83 in its usual place) and o0 loses it. Sustained power and clock per variant (`ptime`, 4 s each): hipbmm 828-850 W at 2197 MHz, below the cap; our kernels and FlyDSL 1000 W at 2043-2086 MHz. The kernel that follows a below-cap kernel starts with the higher clock and keeps part of it for its timing window: the effect follows hipbmm specifically (a lower-power neighbour), benefits whichever kernel takes the slot, decays over a few variants at s25600b (monotone by position there) and is absent under shared activations (there the kernels are not at the cap long enough, or not at all).
- Any table built with coverage's / big16k's `rt.py` order (`prod`, then ours, then FlyDSL) under full rotation is biased toward ours by up to ~0.5 µs on power-capped shapes.

Rule for harnesses: never time a power-capped variant directly after a lower-power one without a buffer. Either (1) put a sacrificial variant (a copy of one of the kernels, not reported) directly after hipbmm, or (2) balance the order (AB/BA: half of the runs with each order, pooled), and in both cases (3) include a duplicate of one kernel and check that the duplicates agree within the run spread; a gap between duplicates means the order is biasing the run. `rt.py` here has `RT_ORDER` (explicit order) and `hz.sh` `NOPROD=1` for such checks.

## 3. Production with the fix

TensileLite sources that assemble to exactly the captured production kernels (instruction-by-instruction identical encodings, [patches/prodsrc.py](patches/prodsrc.py)): the M=1152 K=5120 N=32/128 kernel (round5 `m64pgr1.s` plus the two subIterK=1 scale-mask `v_and_b32` lines of develop `e20e1a01`), the l128 production source (M=25600 N=128 K=6144), l512's production build (M=25600 N=512 K=6144) and big16k's sweep build of the production MT256x256 kernel (M=5120 N=16384 K=2048). Each was launched with the captured production launch (`asis`) as `ps` (rebuilt, unmodified), `ps_m0` and `ps_hz`; all bitwise equal to production.

5 paired runs per binding (order: captured production launch, `ps`, `ps_m0`, `ps_hz`, FlyDSL tuned; [results/summary.txt](results/summary.txt)). Δ = median (min to max) of per-run paired differences against the rebuilt unmodified kernel `ps`.

| Production kernel | M | N | K | M0 sites / other | `ps` µs (shared / full) | M0-only fix Δ (shared / full) | all-rules fix Δ (shared / full) |
|---|---:|---:|---:|---|---:|---:|---:|
| MT64x64x256 | 1152 | 32 | 5120 | 40 / 83 | 16.368 / 16.585 | −0.085 (−0.150 to −0.020) / −0.131 (−0.202 to −0.026) | −0.048 (−0.096 to −0.024) / −0.128 (−0.136 to +0.029) |
| MT64x64x256 (same kernel) | 1152 | 128 | 5120 | 40 / 83 | 17.725 / 18.699 | −0.162 (−0.189 to +0.017) / −0.117 (−0.198 to −0.097) | −0.116 (−0.212 to −0.055) / −0.066 (−0.180 to −0.024) |
| MT128x128x128 | 25600 | 128 | 6144 | 37 / 61 | 53.023 / 47.633 | +0.029 (−0.088 to +0.141) / −0.825 (−2.240 to +0.151) | +0.123 (−0.014 to +0.242) / +0.227 (−0.296 to +0.763) |
| MT224x256x128 | 25600 | 512 | 6144 | 60 / 34 | 102.852 / 100.830 | +0.013 (−0.076 to +0.031) / +0.050 (−0.367 to +0.233) | +0.106 (+0.027 to +0.194) / +0.291 (−1.002 to +0.367) |
| MT256x256x128 | 5120 | 16384 | 2048 | 58 / 69 | 205.259 / 208.252 | +0.210 (−11.6 to +0.358) / +0.163 (−1.12 to +0.947) | −0.106 (−8.58 to +0.670) / −0.016 (−0.684 to +0.635) |

The fix costs production nothing measurable: −0.16 to +0.29 µs, inside the run-to-run spread of these shapes (the M=25600 and M=5120 shapes run at the 1000 W cap; one shared-activation run at M=5120 N=16384 had a 10 µs outlier pass). At M=1152 the padded kernels are 0.05-0.16 µs faster, consistently in sign; I did not chase this (it is the same code with s_nops in the M0 / generic paths). The variant order here put `ps` directly after the captured production launch, which [favors that slot](#paired-timer-position-effect); that bias would make the fixes look worse, not better.

## 4. Out-of-bounds reads (route512 chain B)

Method ([patches/guard.sh](patches/guard.sh), `rt.py` `RT_GUARD`): for each role (X activations, SX activation scales, W weights, SW weight scales) every rotation slot's tensor is copied into memory mapped with `hipMemAddressReserve` + `hipMemCreate`/`hipMemMap` so that the tensor ends exactly `pad` bytes before an unmapped reserved range (`RT_GUARD_HEAD=1`: starts right after one). Any read past the end faults; the fault address is matched to the guarded tensors (`tail+D`). Pads 0/16/64/128/256/512/4096/65536 bound the overread. Full rotation, strict probe and determinism checked when there is no fault. Plus the per-slot rotation test the coordinator asked for (48 slots, full rotation, 96 launches). Route512 rows are launched as route512's harness did (GSU = kernel info0 = 1; with coverage `rt.py`'s default 0 the pre-`r6-spp` rows take the GSU path and write through an unbridged workspace pointer, which first looked like faults on every role).

| Kernel (route512 chain B order) | X | SX | W, SW | Note |
|---|---|---|---|---|
| R4/R5 `t48-dl` (first timed row) | clean | clean | clean | |
| R6 `t48-d2r3l`: 4-buffer DTV d2 + 3-stage B/scale ring | **+256 B** (fault at `tail+0`, pad 256 clean) | **+256 B** | clean | first patch with an overread |
| `r6-early`, `r6-ew`, `r6-ewb`, `r6-ewbs`, `r6-sp`, `r6-spp` | +256 B | +256 B | clean | inherited |
| `r6-sps` (route512 final, 12.13 µs) | +256 B | clean | clean | `scale-preload` loads whole-K scale panels once: the SX ring prefetch is gone |
| align512 `r6-asr` (12.02 µs) | +256 B | clean | clean | |
| `r6-sps` / `r6-asr` with [srdbfix.py](patches/srdbfix.py) | clean | clean | clean | bitwise equal to production |
| n512c `c1`…`c5`, align512 `c6-asr` | clean | clean | clean | emitted K loop, no tile-20 prefetch |
| all 19 finals of this sweep | clean | clean | clean | also clean in the 48-slot test |
| production `hipb_mm`, 27 shapes (all 17 distinct production kernels of the epic shapes, plus the final shapes) | clean | clean | clean | also clean in the 48-slot test |

Cause in `r6-sps`/`r6-asr` (X): the prologue loads K tiles 0-2 into the 3-stage ring and each of the 18 main-loop iterations loads tile t + 3, so the last iteration prefetches the non-existent K tile 20. The token SRD (`s[60:63]`) gets `num_records = (rows - 1) * K + 256` and the loop advances its base by 256 per K tile without reducing `num_records`, so the bound never clips: for the 18 workgroups of token tile 10 (tokens 480-511, rows = 32) the tile-20 load of token row 511 reads `X[512 * 5120 … +255]`, 256 bytes past the activation buffer; every other tile reads 256 bytes of its next token row, inside X. The loaded bytes land in a ring stage that is never read, so outputs stay bitwise equal to production (`5899032e`) also with the guard. The SX overread of `t48-d2r3l`…`r6-spp` is the same last-iteration prefetch on the scale ring. Under the case studies' binding (shared activations, 72 weight slots) the 256 bytes hit mapped memory, so yes: R6 → `r6-sps` (14.41 → 12.13) and align512's 12.02 were timed with a kernel that reads 256 B past X (and, before `r6-sps`, past SX).

Fix ([patches/srdbfix.py](patches/srdbfix.py)): `num_records = rows * K` at entry and `s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], 256` after each base advance, so the bound follows the base and clips the tile-20 load of the last row (it returns zeros into the unused stage). Validated (strict, 20× deterministic, 300-launch stress, bitwise equal to production, negative control fails) and guard-clean.

Timing of the fix (shared activations as in the case studies, sacrificial first variant, 3 runs, [z-r512fix](results/summary-z.txt)): `r6-sps` 12.094 → 12.084 µs (−0.015, −0.016 to −0.010), `r6-asr` 11.975 → 11.966 (−0.005, −0.010 to −0.004); FlyDSL best 11.996, so the corrected numbers for route512 chain B are 12.08 µs (+0.09 vs FlyDSL best) and 12.02 → 11.97 µs with align512 (−0.03). Under full rotation (possible only with the fix) `r6-asr` is 13.29 µs, +0.91 behind FlyDSL best 12.38.

Generated bases: the shipped TensileLite production kernels are clean at all 27 shapes, so the overread is ours (introduced by round5/tile48's R6 ring patch), not a TensileLite bug. The generated tile48 base `t48-gen.s` itself could not be tested: in this harness it faults even without guard buffers, at addresses unrelated to any input (it was only the builder input; route512's first timed row is `t48-dl`, which is clean). The generated 2-wave bases of s4096b/s5120/m4096n128 and l512's template did not produce correct output with the launch I gave them (strict probe fails, no fault), so they are not evidence either way.

## 5. vmcnt ordering of loads and stores (informational)

Coordinator request after dec25600's report (later retracted by dec25600: the store-counting builds do not fail outside the GPU-7 fault window, see below). Kept as an informational static rule only; no fixes were applied to the finals and nothing was re-timed for it.

Documentation: the CDNA4 ISA (section 4.4 "Data Dependency Resolution", page 19 of 600) says for VM_CNT "Memory reads and writes return in the order they were issued, including mixing reads and writes", and LLVM main treats VM_CNT on targets without a separate store counter as in order ([SIInsertWaitcnts.cpp L1681-L1686](https://github.com/llvm/llvm-project/blob/ee2a053da62f1979a45697748907ad86d22a03f9/llvm/lib/Target/AMDGPU/SIInsertWaitcnts.cpp#L1681-L1686): "LOAD_CNT includes all of STORE_CNT as well. All these events use one counter and do not go out of order with respect to each other"). So counting stores in `vmcnt` is the documented model.

`hazscan.py vmscan` lists, for each `s_waitcnt vmcnt(N)`, the waits whose in-order target (the load at position N among the VMEM ops issued before it, newest first, on any CFG path) would need a smaller count if stores could complete out of order. This first version does not know which load the author meant, so it over-reports: dec25600's fixed `gen6` build (which counts loads only by design) still shows 39 flags. Counts for information: production kernels of all epic shapes 0; finals big16k `c10` 12 (persistent tail-overlap: previous tile's stores between the next tile's loads), n2048b 9, m4096n128 2, m32b/m128b/m128c/s25600b 1 each (the last group in the round-5 orphan-subtile beta store path, not executed with beta = 0); coverage emit8 kernels (`e8nt`/`e8pl`, big8k `c4`, big16k `p2`) 2-6. big16k `c10` with the stricter counts, with `nt` and with plain output stores, passes the strict probe, 20× determinism and a 2000-launch bitwise stress, as does the original.

## Cross-process corruption during fault tests

Between ~10:00 and 10:45 UTC my guard-buffer tests raised GPU memory-access faults on shared dev GPU 7 (deliberately). In that window one concurrent check of mine, the unmodified production `hipb_mm` at M=25600 N=32 K=6144 (strict probe over 4 slots, 20 repeats, 300-launch stress), came out wrong: 30,242 bad elements, NaN relative L2, not deterministic over the 20 repeats ([chk-s25600b-v-faultwindow.json](results/chk-s25600b-v-faultwindow.json)). The same check outside the window passes (bitwise equal to the capture `55da57fb`), as does a 100,000-launch production stress at that shape (0 mismatches). A memory fault in one process can therefore corrupt kernels of other processes on the same GPU while they run. dec25600's vmcnt store-ordering failure was in the same window and does not reproduce outside it. Rule: fault-provoking or unvalidated kernels run only on one's own timing GPU, and checks that overlap such a window are rerun.

## Files

Workspace (remote `round7/hazsweep`, mirrored here; committed as `projects/hipblaslt/prototypes/mxfp8-proto/hazsweep/` on `rkayaith/mxfp8-proto`, no `.s`):

- [patches/hazscan.py](patches/hazscan.py) (scan, fix, vmscan), [patches/hazfix.py](patches/hazfix.py) (coverage's M0-only fixer), [patches/m0sched.py](patches/m0sched.py), [patches/scalesched.py](patches/scalesched.py), [patches/srdbfix.py](patches/srdbfix.py), [patches/alignpad.py](patches/alignpad.py), [patches/padsweep.sh](patches/padsweep.sh).
- Harness: [patches/rt.py](patches/rt.py) (coverage's, plus `RT_GUARD`/`RT_GUARD_HEAD` guard buffers and `RT_ORDER`), [patches/hz.sh](patches/hz.sh) (check / neg / timex / times with the idle gate), [patches/batch.sh](patches/batch.sh), [patches/dedupe.py](patches/dedupe.py), [patches/guard.sh](patches/guard.sh), [patches/oob.sh](patches/oob.sh), [patches/oobsize.sh](patches/oobsize.sh), [patches/oobsum.py](patches/oobsum.py), [patches/prodstress.py](patches/prodstress.py), [patches/prodsrc.py](patches/prodsrc.py), [patches/prodscan.py](patches/prodscan.py), [patches/prodvm.py](patches/prodvm.py), queues `q*.sh`, `more.sh`, `after.sh`; summaries [patches/summarize.py](patches/summarize.py), [patches/table.py](patches/table.py), [patches/valsum.py](patches/valsum.py), [patches/sitestable.py](patches/sitestable.py).
- [specs/](specs): launch specs per final (`z-` sacrificial-first, `zr-` reversed order, `pad-`/`ord-`/`adj-` diagnostics, `prod*` production sources, `oob*.txt` guard lists).
- [llc/](llc): MIR pairs and the llc cross-check. [micro/](micro): M0 → LDS-DMA microbenchmark.
- Kernels (remote `kernels/`, hashes in `kernels/orig/SHA256SUMS`, `kernels/SHA256SUMS-fixed`): `orig/` the 19 finals as committed by the case studies (route512 `r6-asr` and n512c `c6-asr` from align512), `m0/`, `hz/` fixed, `hs/` scheduled, `fix/` route512 SRD fix, `prodsrc*/` production sources, `pad/`, `al/`, `r512/` route512 / n512c / align512 rows, `base/` generated bases.
- Results: [results/](results) timing JSONs (`x<r>-SPEC`, `s<r>-SPEC`), checks (`chk-`, `neg-`), [summary-z.txt](results/summary-z.txt) (final), [summary.txt](results/summary.txt) (first pass), [table-z.md](results/table-z.md), [valsum.json](results/valsum.json), scans (`scan-orig.json`, `scan-fixed.json`, `scan-fly.json`, `prodscan.json`, `prodvm.json`, `vmscan-coverage.txt`), production stress `ps*.json`, [m0dma.log](results/m0dma.log), guard runs `guard/`, logs `hlogs/` (`oob.log`, `oobsize.log`, `oob-base.log`, `q*.log`), gates `idle/`.
