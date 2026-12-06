# Generated-kernel screening

All numbers below use the same complete CI ROCm installation, TheRock torch, GPU 5, full operand rotation and paired sustained replay as the final chain. A candidate is included only after its source hashes, every-slot strict comparison, determinism, stress, activity gates and separate guards passed in at least three variant orders. Each table is a separate paired batch; compare its deltas within that table.

## largen1-accepted (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 210.485 | 0.000 |
| regen4_dtl | 203.244 | -6.959 |
| regen4_dtl_lean | 196.420 | -14.065 |
| regen4_dtl_alpha | 201.945 | -8.478 |
| regen4_dtl_lean_alpha | 195.687 | -14.798 |
| FlyDSL (vLLM config) | 198.978 | -11.497 |

## largen1-complete (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.781 | 0.000 |
| regen4_dtl | 203.397 | -6.195 |
| regen4 | 203.226 | -6.195 |
| regen4_lean | 196.686 | -13.008 |
| regen4_alpha | 202.399 | -7.192 |
| regen4_dtl_lean_alpha | 195.656 | -13.871 |
| regen4_lean_sc1nt | 200.412 | -9.222 |
| regen4_lean_dp | 196.245 | -13.397 |
| regen4_lean_dp_alpha | 195.591 | -14.176 |
| regen4_lean_pap_dp | 197.270 | -11.942 |
| regen4_lean_pap_dp_alpha | 196.590 | -13.030 |
| regen4_lean_alpha | 196.229 | -13.498 |
| FlyDSL (vLLM config) | 199.179 | -10.393 |

## largen1-epilogue (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.825 | 0.000 |
| alpha1 | 208.526 | -1.298 |
| sc1nt | 208.333 | -1.660 |
| fulltile | 209.606 | 0.029 |
| alpha1_fulltile | 208.156 | -1.273 |
| FlyDSL (vLLM config) | 198.438 | -11.354 |

## largen1-final (6 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.830 | 0.000 |
| regen4 | 203.962 | -6.306 |
| regen4_alpha | 202.661 | -7.563 |
| regen4_sc1nt | 202.694 | -7.316 |
| regen4_alpha_sc1nt | 202.036 | -8.188 |
| eightwave_alt | 210.803 | 0.762 |
| regen4_lean | 196.983 | -13.047 |
| eightwave_lean | 210.827 | 0.944 |
| regen4_lean_alpha | 195.895 | -13.910 |
| regen4_lean_sc1nt | 200.192 | -9.705 |
| regen4_lean_alpha_sc1nt | 199.244 | -10.809 |
| FlyDSL (vLLM config) | 199.230 | -10.701 |

## largen1-generators (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.415 | 0.000 |
| regen4 | 203.243 | -6.659 |
| eightwave | 210.199 | 0.294 |
| FlyDSL (vLLM config) | 198.185 | -11.642 |

## largen1-pipeline (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.991 | 0.000 |
| regen4 | 203.350 | -6.576 |
| regen4_alpha | 201.756 | -8.235 |
| regen4_sc1nt | 202.105 | -7.624 |
| regen4_alpha_sc1nt | 201.966 | -8.025 |
| regen4_du256_pgr1 | 224.028 | 14.037 |
| FlyDSL (vLLM config) | 198.989 | -10.949 |

## largen1-refinements-valid (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 210.514 | 0.000 |
| regen4 | 203.501 | -6.643 |
| eightwave | 210.655 | 0.197 |
| eightwave_alt | 210.474 | 0.337 |
| regen4_lean | 196.661 | -13.605 |
| eightwave_lean | 210.691 | 0.176 |
| FlyDSL (vLLM config) | 198.942 | -11.572 |

## largen1-screen (3 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 209.592 | 0.000 |
| store_sc1 | 210.027 | 0.407 |
| nt | 214.082 | 4.371 |
| sc1nt | 208.500 | -1.182 |
| alpha1 | 208.866 | -0.726 |
| loadnt | 209.491 | 0.318 |
| loadsc1 | 209.704 | 0.297 |
| FlyDSL (vLLM config) | 199.006 | -10.843 |
