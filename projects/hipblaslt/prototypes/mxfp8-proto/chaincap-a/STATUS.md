# chaincap-a status

DONE. All eight assigned experiments and all eleven required bindings are validated and re-timed: 39 accepted orders, three per binding except six for each large-N binding because sacrificial-copy spread exceeded 1 µs. Timing used physical GPU5; GPU7 was unused. The owned container is stopped and GPU5 returned to idle.

Nineteen custom sources required all-rule hazard fixes: thirteen N=32 chain sources and six N=512 chain sources. Every fixed source and the exact runtime binary scans to zero detected sites. Every fixed row passed strict probe, 20-launch determinism, bitwise equality against its exact unfixed original across all rotation slots, and wrong-scale negatives before timing. Thirty-six zero-site sources retained their bytes; the two generated tuned baselines remain as shipped. Legacy hazardous deltas are suppressed in the report and exported manifests.

The accepted original SHA256 → fixed SHA256 ledger is results/accepted-fixes.json, including each batch/binding and three-order gates. All nineteen mappings are accepted; no planned-only fix is accepted. The source diffs reconstruct every fixed SHA256 exactly and contain only scanner-inserted s_nop instructions. Computed s_setpc control-flow warnings on several N=32 sources are retained and disclosed.

| hipBLASLt M/N/K | Experiment | Binding | Final µs | FlyDSL best µs | Paired Δ µs (range) |
|---|---|---|---:|---:|---:|
| 25600/1/6144 | decode1 | full | 25.624 | 26.401 | -0.685 (-1.019 to -0.670) |
| 25600/4/6144 | decode4 | full | 25.868 | 26.501 | -0.613 (-0.842 to -0.607) |
| 25600/128/6144 | l128 | shared | 40.250 | 43.191 | -2.941 (-2.974 to -2.754) |
| 25600/128/6144 | l128 | full | 40.424 | 43.275 | -2.884 (-3.040 to -2.720) |
| 25600/512/6144 | l512 | shared | 86.678 | 95.755 | -8.965 (-9.384 to -8.801) |
| 25600/512/6144 | l512 | full | 87.090 | 96.055 | -9.097 (-9.277 to -8.604) |
| 25600/128/6144 | l128continued | full | 40.020 | 43.558 | -3.515 (-3.537 to -3.494) |
| 25600/8192/6144 | large8192 | full | 1096.955 | 1230.568 | -133.957 (-149.363 to -129.531) |
| 25600/16384/6144 | large16384 | full | 2165.758 | 2443.749 | -278.863 (-290.673 to -271.134) |
| 25600/32/6144 | n32 | shared | 27.601 | 28.272 | -0.688 (-0.706 to -0.645) |
| 25600/32/6144 | n32 | full | 27.690 | 28.452 | -0.797 (-0.857 to -0.744) |

Every timing order passed the relaxed foreign-context and FlyDSL drift gates. Every positive prototype check and final wrong-scale control passed its expected outcome. Final verification reports 11/11 bindings and 19/19 fixed sources with no errors. GPU5 shutdown evidence is in results/shutdown.json.

Original captures and kernels were read in place. No original capture/kernel copies were created under the disk rule. Required fixed assembly totals 8.6 MiB; the final owned task directory is 419 MiB including compiler caches. Root free space remained above the 100 GiB gate; the last pre-scan check showed 108 GiB. Only task-owned outputs and the owned container were modified.

Delivery is under projects/hipblaslt/prototypes/mxfp8-proto/chaincap-a on rkayaith/mxfp8-proto. RESULTS.md includes every chain and leave-one-out row, source revisions, paired ranges, source kinds, fix lists and the meaningful limits of historical comparisons.
