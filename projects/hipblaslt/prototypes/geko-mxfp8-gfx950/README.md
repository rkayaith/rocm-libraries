# GEKO on gfx950 MXFP8: steered search configs

Configs used to make GEKO find the 1-wave MT32x32 MXFP8 kernel for
m = 1152, n = 32, k = 5120 (TN, UE8M0 1x32 scales, BF16 output, gfx950).
No GEKO source change.

| File | Purpose |
|---|---|
| `workload.yaml` | `hipblaslt-bench` workload line for the problem |
| `run4-subtile.yaml` | `--search-space subtile` minus the groups whose codegen asserts; winner MT64x64x256 PGR2 |
| `run6-steered-rot0.yaml` | `MI_FILTER=0`, subtile, MT0 <= 128, MT1 <= 64, DepthU 256/512, crashing groups removed; `RotatingBufferSize: 0` |
| `run7-steered-rot512.yaml` | `run6` with `RotatingBufferSize: 512`; winner MT32x32x512 1 wave PGR2 NTA4 |
| `compare.yaml` | TensileLite client config timing the default, the GEKO winners and the manual sweep's kernel in one run |
| `split_groups.py` | Splits a GEKO config into one TensileLite config per group and PGR, to find codegen crashes |
| `reduce_config.py` | Turns a GEKO config into a plain TensileLite config for diagnosis |
