# Partial cooperative row groups cross K windows

Generator mxopt-v5 at 83e287337c7f0cc35600e7fc4e18f67fc2b57184 rejects the requested hipBLASLt descriptor M=1152, N=512, K=5120 tile MT64x48x256, MIWaveTile=[1,3], MIWaveGroup=[4,1]. This is a generator bug, not a hardware tile limitation. The validator correctly prevents a broken emitted mapping; removing only its guard is incorrect.

Tensor B has localSubtileGrid=[3,2], loadRatioGR=2 and a 2048-byte subtile. The old emitter groups flattened subtile indices across K windows. It issues K0 rows0–31, K0 rows32–63 and K1 rows16–47. It skips K1 rows0–15, and the surplus K0 rows48–63 overwrite the beginning of the K1 LDS region. The old numGRTotal=3 counts this defective grouping.

Diagnostic sources bypass only the validator in memory. Both requested PostLoopStoreInNll modes fail strict FP32 with approximately 585,600 bad elements, rel_l2 approximately 0.764 and all 300 stress launches mismatching. The bypassed SingleBuffer variants fail similarly. A nearby MT64x64x256 control passes strict, determinism and 300 stress. The diagnostic set ultimately faults in the separate DepthU128 candidate, which is not accepted or timed. The detailed unchanged-source evidence is in evidence/base.json and evidence/validation/base-diagnostic-full.log.

The native fix emits cooperative groups independently for each K window. For the last partial group it repeats the tile's last complete group, rows16–47, instead of reading ghost rows32–63. Global offsets and LDS offsets use the same clamped row origin; the repeated rows carry identical values. The load-count and group-index helpers now report four loads, two per K window. The validator permits only this handled row-major single-axis-wave-group case; its other safety checks remain.

All eight fixed configurations pass strict FP32 on every one of 49 distinct slots, 20 bitwise determinism repeats, 300 stress launches, wrong-scale negatives and unmapped head/tail guards. The set covers PrefetchLocalRead={0,1}, requested PostLoopStoreInNll={0,1}, and GlobalSplitUAlgorithm={MultipleBuffer,SingleBuffer}. No finished assembly was edited. Fix commit 276515be273 changes three generator files, +41/-10 lines. Later accepted-chain byte checks remain required.

MultipleBuffer resolves _GlobalAccumulation=MultipleBuffer and clears PostLoopStoreInNll even when requested. SingleBuffer of the same tile is possible: it resolves _GlobalAccumulation=SingleBuffer and retains PostLoopStoreInNll=1. Its fixed kernels pass the same complete validation. The conversion chain will record which accumulation configuration it uses; the requested-mode flag alone does not prove fusion.

Nearest parameter-only accepted alternatives before the fix are MT64x64x256 with the same four waves, or MT64x48x128/PGR2/GRVWB8. The latter changes K tile geometry and did not pass the diagnostic GPU set, so its prior build-only acceptance is not a correctness claim.
