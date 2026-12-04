| Row | Historical report µs | Corrected full rotation µs | Paired step Δ µs | Corrected shared activations µs | Paired step Δ µs |
|---|---:|---:|---:|---:|---:|
| c18 aligned-scale-reads | 10.19 | 11.881 |  | 10.252 |  |
| a1 grouped-activation-prefetch | — | 11.299 | -0.583 (-0.594 to -0.564) | 10.011 | -0.243 (-0.249 to -0.241) |
| a2 row-complete-copies | — | 11.280 | -0.036 (-0.044 to -0.010) | 10.023 | +0.012 (+0.005 to +0.013) |
| a3 copy-issue-order | — | 10.939 | -0.334 (-0.350 to -0.315) | 10.049 | +0.030 (+0.026 to +0.030) |
| a4 prefetch-lookahead | — | 10.956 | +0.018 (+0.008 to +0.046) | 10.005 | -0.044 (-0.055 to -0.041) |
| a5 xcd-grouping | — | 10.855 | -0.101 (-0.118 to -0.100) | 9.974 | -0.028 (-0.040 to -0.019) |
| w5 wide-row-activation-copies | — | 10.747 | -0.108 (-0.109 to -0.103) | 9.961 | -0.012 (-0.017 to -0.006) |
| w5c compact-scales | — | 10.712 | -0.035 (-0.038 to -0.035) | 9.860 | -0.104 (-0.104 to -0.099) |
| fly_tuned | — | 12.480 | | 12.345 | |
| fly_best | — | 12.401 | | 12.062 | |
| prod | — | 25.751 | | 24.319 | |
