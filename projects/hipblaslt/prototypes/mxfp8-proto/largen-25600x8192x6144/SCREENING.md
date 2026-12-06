# Generated-kernel screening

All numbers below use the same complete CI ROCm installation, TheRock torch, GPU 5, full operand rotation and paired sustained replay as the final chain. A candidate is included only after its source hashes, every-slot strict comparison, determinism, stress, activity gates and separate guards passed in at least three variant orders. Each table is a separate paired batch; compare its deltas within that table.

## largen2-corrected (6 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 1285.947 | 0.000 |
| regen4_dtl | 1259.303 | -27.815 |
| regen4 | 1258.721 | -28.678 |
| regen4_lean | 1246.468 | -41.424 |
| regen4_alpha | 1255.861 | -32.467 |
| regen4_dtl_alpha | 1255.629 | -29.515 |
| regen4_lean_alpha | 1241.805 | -43.824 |
| regen4_dtl_lean_alpha | 1242.558 | -45.289 |
| regen4_lean_sc1nt | 1254.581 | -33.076 |
| regen4_lean_alpha_sc1nt | 1251.178 | -35.783 |
| eightwave_lean | 1306.212 | 17.735 |
| eightwave_lean_alpha | 1304.874 | 18.378 |
| half_dtl_lean_alpha | 1543.073 | 256.831 |
| halfn_dtl | 1555.599 | 270.804 |
| halfn_dtl_alpha | 1551.921 | 265.652 |
| halfn_dtl_lean | 1537.648 | 251.757 |
| halfn_dtl_lean_alpha | 1536.463 | 252.733 |
| eightwave_alt_lean | 1325.019 | 40.555 |
| eightwave_alt_lean_alpha | 1326.435 | 42.279 |
| half_dtl_lean_one | 1520.929 | 236.510 |
| half_dtl_lean_alpha_one | 1518.113 | 233.015 |
| half_dtl_alpha_one | 1527.697 | 241.675 |
| regen4_dtl_lean | 1247.561 | -38.529 |
| FlyDSL (vLLM config) | 1250.684 | -35.743 |

## largen2-pipeline (6 orders)

| Candidate | µs | Paired Δ vs default µs |
|---|---:|---:|
| prod | 1291.723 | 0.000 |
| regen4_dtl | 1257.937 | -33.604 |
| regen4_lean | 1243.217 | -47.463 |
| regen4_dtl_alpha | 1253.523 | -37.222 |
| regen4_lean_alpha | 1241.350 | -49.865 |
| regen4_dtl_lean | 1243.942 | -46.187 |
| regen4_lean_dp | 1239.852 | -48.498 |
| regen4_lean_dp_alpha | 1237.835 | -52.098 |
| regen4_lean_pap_dp | 1239.841 | -51.664 |
| regen4_lean_pap_dp_alpha | 1235.073 | -55.459 |
| regen4_dtl_lean_alpha | 1241.143 | -50.121 |
| FlyDSL (vLLM config) | 1248.486 | -41.166 |
