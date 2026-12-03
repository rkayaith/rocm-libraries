#### Decode, K=5120

| Step | M=1152 N=1 K=5120 | M=1152 N=4 K=5120 | M=1792 N=1 K=5120 | M=1792 N=4 K=5120 |
|---|---:|---:|---:|---:|
| hipbmm default (shipped skinny kernel) | 5.116 | 5.385 | 5.202 | 5.467 |
| Base: retime48 kernel (coverage sk/sk8, gen3), all hazscan rules | 3.056 (-2.061, -2.064 to -2.058) | 3.437 (-1.944, -1.959 to -1.943) | 3.478 (-1.716, -1.736 to -1.715) | 3.933 (-1.533, -1.592 to -1.492) |
| + AIHPBLAS-5999-compact-scales (generalized panel slots) | 2.990 (-0.065, -0.066 to -0.062) | 3.311 (-0.126, -0.127 to -0.124) | 3.410 (-0.068, -0.070 to -0.063) | 3.799 (-0.137, -0.180 to -0.071) |
| + register-epilogue, store setup before the MFMA loop | 2.923 (-0.069, -0.070 to -0.067) | 3.241 (-0.071, -0.071 to -0.068) | 3.334 (-0.077, -0.080 to -0.072) | 3.738 (-0.063, -0.066 to -0.057) |
| + activation-registers (new) | – | 3.202 (-0.041, -0.041 to -0.039) | – | 3.560 (-0.179, -0.227 to -0.115) |
| + load-order (re-tuned weight steps ahead of the activation loads) | – | 3.163 (-0.038, -0.039 to -0.036) | 3.220 (-0.114, -0.115 to -0.113) | – |
| reference: register-epilogue with the setup after the MFMAs (shortk form; Δ vs compact scales) | 3.034 (+0.043, +0.042 to +0.044) | – | – | – |
| FlyDSL best per run / final Δ | 4.185 / -1.261 (-1.264 to -1.259) | 4.251 / -1.087 (-1.088 to -1.087) | 4.379 / -1.157 (-1.159 to -1.151) | 4.427 / -0.867 (-0.916 to -0.805) |

#### Decode, K=1280 and K=2048

| Step | M=4096 N=1 K=1280 | M=4096 N=4 K=1280 | M=5120 N=1 K=2048 | M=5120 N=4 K=2048 | M=8192 N=1 K=1280 | M=8192 N=4 K=1280 |
|---|---:|---:|---:|---:|---:|---:|
| hipbmm default (shipped skinny kernel) | 4.006 | 4.042 | 4.786 | 4.925 | 4.619 | 4.700 |
| Base: retime48 kernel (coverage sk/sk8, gen3), all hazscan rules | 2.781 (-1.222, -1.226 to -1.221) | 2.855 (-1.183, -1.187 to -1.181) | 3.696 (-1.094, -1.100 to -1.087) | 3.842 (-1.076, -1.093 to -1.075) | 3.624 (-0.984, -1.082 to -0.977) | 3.659 (-1.059, -1.081 to -0.974) |
| + AIHPBLAS-5999-compact-scales (generalized panel slots) | 2.774 (-0.009, -0.009 to -0.007) | 2.839 (-0.016, -0.016 to -0.015) | 3.682 (-0.015, -0.016 to -0.012) | 3.763 (-0.087, -0.089 to -0.079) | 3.599 (-0.026, -0.032 to -0.022) | 3.556 (-0.080, -0.142 to -0.072) |
| + register-epilogue, store setup before the MFMA loop | 2.690 (-0.079, -0.085 to -0.078) | 2.775 (-0.064, -0.068 to -0.064) | 3.599 (-0.085, -0.087 to -0.081) | 3.677 (-0.079, -0.087 to -0.074) | 3.511 (-0.086, -0.152 to -0.011) | 3.481 (-0.076, -0.094 to -0.075) |
| + activation-registers (new) | – | – | – | – | – | – |
| + load-order (re-tuned weight steps ahead of the activation loads) | – | – | 3.569 (-0.030, -0.039 to -0.027) | – | – | – |
| reference: register-epilogue with the setup after the MFMAs (shortk form; Δ vs compact scales) | 2.742 (-0.032, -0.034 to -0.028) | 2.822 (-0.017, -0.018 to -0.017) | – | 3.733 (-0.029, -0.031 to -0.026) | 3.563 (-0.032, -0.036 to +0.039) | 3.537 (-0.024, -0.042 to +0.006) |
| FlyDSL best per run / final Δ | 2.880 / -0.186 (-0.191 to -0.182) | 3.017 / -0.241 (-0.262 to -0.232) | 3.823 / -0.255 (-0.258 to -0.245) | 3.873 / -0.194 (-0.196 to -0.192) | 3.646 / -0.143 (-0.198 to -0.122) | 3.653 / -0.173 (-0.199 to -0.162) |

#### N=32

| Step | M=4096 N=32 K=1280 | M=8192 N=32 K=1280 |
|---|---:|---:|
| hipbmm default (TensileLite StreamK) | 9.162 | 9.238 |
| Base: retime48 kernel (coverage q1 / q2, s4096b emitter), all hazscan rules | 3.341 (-5.821, -5.822 to -5.821) | 4.292 (-4.945, -4.957 to -4.940) |
| + activation-lookahead (lb=3) | 3.380 (+0.039, +0.035 to +0.040) | 4.396 (+0.103, +0.102 to +0.105) |
| + cross-tile-lds-prefetch | 3.318 (-0.060, -0.063 to -0.059) | 4.208 (-0.188, -0.188 to -0.187) |
| + load-order (prologue issue order) | 3.297 (-0.023, -0.025 to -0.019) | 4.092 (-0.117, -0.118 to -0.114) |
| FlyDSL best per run / final Δ | 3.581 / -0.283 (-0.286 to -0.279) | 4.330 / -0.238 (-0.255 to -0.228) |

