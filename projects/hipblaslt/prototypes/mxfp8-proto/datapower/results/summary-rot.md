
### M=25600 N=128 K=6144: full rotation vs shared activations, 3 sustained runs

| Kernel | Full rotation us | Shared X us | Full − shared, median (range) | W full / shared | MHz full / shared | mJ per call full / shared | kcycles full / shared |
|---|---:|---:|---:|---:|---:|---:|---:|
| hipbmm | 49.44 | 49.37 | +0.04 (-0.13 to +0.07) | 1000 / 1000 | 1724 / 1726 | 49.44 / 49.37 | 85.2 / 85.2 |
| ours | 40.92 | 40.73 | +0.19 (+0.14 to +0.23) | 1000 / 1000 | 1396 / 1408 | 40.92 / 40.73 | 57.1 / 57.3 |
| FlyDSL named best | 44.27 | 44.09 | +0.17 (+0.15 to +0.21) | 1000 / 1000 | 1559 / 1566 | 44.27 / 44.09 | 69.0 / 69.1 |
| FlyDSL tuned | 44.65 | 44.52 | +0.20 (+0.12 to +0.20) | 1000 / 1000 | 1571 / 1581 | 44.65 / 44.52 | 70.1 / 70.4 |

### M=25600 N=512 K=6144: full rotation vs shared activations, 3 sustained runs

| Kernel | Full rotation us | Shared X us | Full − shared, median (range) | W full / shared | MHz full / shared | mJ per call full / shared | kcycles full / shared |
|---|---:|---:|---:|---:|---:|---:|---:|
| hipbmm | 103.29 | 103.59 | -0.18 (-0.40 to +0.30) | 1000 / 1000 | 1603 / 1608 | 103.23 / 103.59 | 165.8 / 166.1 |
| ours | 88.78 | 88.59 | +0.19 (+0.07 to +0.22) | 1000 / 1000 | 1418 / 1422 | 88.78 / 88.59 | 126.0 / 126.2 |
| FlyDSL named best | 97.93 | 97.97 | -0.04 (-0.90 to +0.11) | 1000 / 1000 | 1483 / 1482 | 97.93 / 97.92 | 144.5 / 145.2 |
| FlyDSL tuned | 98.08 | 98.07 | +0.01 (+0.01 to +0.07) | 1000 / 1000 | 1485 / 1479 | 98.08 / 98.07 | 145.6 / 145.1 |
