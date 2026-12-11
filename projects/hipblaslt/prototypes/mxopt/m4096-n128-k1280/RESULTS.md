# MIArchVgpr correctness fix: m4096-n128-k1280

The unconditional fix commit `95e6f368472425fbc017417def5bcd9e336c295a` keeps MIArchVgpr D tiles in the VGPR pool and maps them from their persistent lease, independently of MxOpts. Both MIArchVgpr sources now match mxopt-v1 exactly; their accepted paired timings and the specialized_generated deltas against them are restored from mxopt-v1. All measurements remain from results.json timing_source.

The retained validation/round3 directory records the superseded stock-generator failure on physical GPU5. Those records describe the previous broken sources, not the restored kernels. No GPU revalidation is required in round 4 because the restored sources are byte-identical to the accepted v1 kernels.
