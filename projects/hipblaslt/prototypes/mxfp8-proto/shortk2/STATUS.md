# shortk2 status (decode N=1/N=4 at M=1152, 1792, 4096, 5120, 8192; N=32 K=1280 at M=4096, 8192; timing GPU 6 PCI 0000:e8:00.0)

DONE. Finals (frozen, validated, three paired runs in three orders each; [RESULTS.md](RESULTS.md)). Every listed shape's lead vs the FlyDSL best (including a new wide FlyDSL sweep) is wider than in retime48:

| M | N | K | Final µs | FlyDSL best | Δ (range) |
|---:|---:|---:|---:|---:|---:|
| 1152 | 1 | 5120 | 2.923 | 4.185 | −1.261 (−1.264 to −1.259) |
| 1152 | 4 | 5120 | 3.163 | 4.251 | −1.087 (−1.088 to −1.087) |
| 1792 | 1 | 5120 | 3.220 | 4.379 | −1.157 (−1.159 to −1.151) |
| 1792 | 4 | 5120 | 3.560 | 4.427 | −0.867 (−0.916 to −0.805) |
| 4096 | 1 | 1280 | 2.690 | 2.880 | −0.186 (−0.191 to −0.182) |
| 4096 | 4 | 1280 | 2.775 | 3.017 | −0.241 (−0.262 to −0.232) |
| 5120 | 1 | 2048 | 3.569 | 3.823 | −0.255 (−0.258 to −0.245) |
| 5120 | 4 | 2048 | 3.677 | 3.873 | −0.194 (−0.196 to −0.192) |
| 8192 | 1 | 1280 | 3.511 | 3.646 | −0.143 (−0.198 to −0.122) |
| 8192 | 4 | 1280 | 3.481 | 3.653 | −0.173 (−0.199 to −0.162) |
| 4096 | 32 | 1280 | 3.297 | 3.581 | −0.283 (−0.286 to −0.279) |
| 8192 | 32 | 1280 | 4.092 | 4.330 | −0.238 (−0.255 to −0.228) |

Steps: AIHPBLAS-5999-compact-scales (generalized), register-epilogue with the store setup before the MFMA loop, activation-registers (new; N=4 K=5120), load-order re-tune (M=1152 N=4, M=1792 N=1, M=5120 N=1, N=32 prologue order), activation-lookahead + cross-tile-lds-prefetch (N=32). NOTEs sent: gen3 stale-weight-lane bug (now an assert), FlyDSL wide-sweep configs, foreign GPU 6 use, LDS-DMA finding for bigload.

Follow-ups done after the first commit: split-accumulator (`acc2=1`) +0.03 to +0.05 and `xmask=1` +0.00 to +0.02 (rejected); diagnostics of every final re-run with the gate; thread traces (ATT) of the M=1792 N=4 and M=8192 N=32 finals and FlyDSL's best: what is left is vector-memory / LDS-DMA load issue (stalls 1000–1150 cycles per wave), judged low value (RESULTS: What is left).

Working notes:

- Container stopped 2026-12-03T23:36:52Z (Running=false, OOMKilled=false); GPU 6 afterwards 0% busy, 297,766,912 B VRAM (baseline). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2` (GPU 6 timing = HIP 0, GPU 7 dev = HIP 1; GPU 7 used once for a FlyDSL ISA dump), remote workspace round7/shortk2, results/cap -> /prototypes/round7/retime48/results/cap. Local mirror round8/shortk2 (`./sync.sh` push patches, `./sync.sh pull` results).
- Helpers (local /tmp, recreate if lost): /tmp/sk2_x.sh (stdin bash script in the container), /tmp/sk2_c.sh MODE TAG SHAPE args. Host side: patches/tx.py TAG SHAPE ORDNO SAC VARIANTS; patches/fin.sh (final runs from patches/final.txt); summaries patches/finsum_all.sh, fintab.py, chaintab.py, diagtab.py.
- Commits on rkayaith/mxfp8-proto: [`1295c7ccf32`](https://github.com/rkayaith/rocm-libraries/commit/1295c7ccf32) "mxfp8-proto: shortk2" (finals), [`66052fcad18`](https://github.com/rkayaith/rocm-libraries/commit/66052fcad18) "mxfp8-proto: shortk2: follow-ups".
