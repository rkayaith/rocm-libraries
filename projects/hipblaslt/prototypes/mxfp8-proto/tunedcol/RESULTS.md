# tunedcol: re-timed hipBLASLt tuned column

The fastest recorded TensileLite-generated (or shipped alternative) kernel per shape, re-timed in the same paired runs as the production default, our final and FlyDSL best. Three orders per shape, full input rotation, every variant strict FP32 + 20x determinism + bitwise vs capture on every slot. Capped shapes use the same timer windows as the status table (window1s or 3 s sustained, last 2 s).

Shapes not listed were not searched for a tuned kernel. At the three shapes marked default-best, the recorded search found nothing faster than the production default, so the tuned variant is the default kernel.

| M | N | K | hipBLASLt default (µs) | hipBLASLt tuned (µs) | Tuned − default per run (µs) | FlyDSL best (µs) | Ours (µs) | Window |
|---:|---:|---:|---:|---:|---|---:|---:|---|
| 1152 | 1 | 5120 | 5.102 | 4.630 | -0.461, -0.485, -0.470 | 4.629 | 2.916 | standard |
| 1152 | 32 | 5120 | 16.565 | 11.310 | -5.169, -5.295, -5.250 | 5.559 | 4.632 | standard |
| 1152 | 128 | 5120 | 18.677 | 11.410 | -7.403, -7.243, -7.266 | 7.856 | 5.676 | standard |
| 1152 | 512 | 5120 | 25.716 | 17.849 | -7.840, -7.863, -7.892 | 12.380 | 10.710 | standard |
| 1152 | 2048 | 5120 | 32.973 | 28.462 | -4.512, -4.522, -4.512 | 25.046 | 20.732 | window1s |
| 4096 | 32 | 1280 | 9.118 | 6.980 | -2.138, -2.135, -2.134 | 3.598 | 3.275 | standard |
| 4096 | 128 | 1280 | 10.133 | 7.654 | -2.470, -2.479, -2.496 | 5.098 | 4.275 | standard |
| 5120 | 32 | 2048 | 11.988 | 7.706 | -4.290, -4.292, -4.280 | 4.627 | 4.504 | standard |
| 5120 | 16384 | 2048 | 211.406 | default-best | -0.423, -0.307, +0.169 | 200.872 | 167.712 | sustained3s |
| 8192 | 8192 | 1280 | 120.084 | default-best | +0.354, +0.224, -0.021 | 116.451 | 89.975 | window1s |
| 25600 | 32 | 6144 | 39.793 | 32.983 | -6.723, -6.810, -7.089 | 28.196 | 27.530 | sustained3s |
| 25600 | 128 | 6144 | 48.224 | default-best | -0.025, +0.025, -0.081 | 43.335 | 40.271 | sustained3s |
| 25600 | 512 | 6144 | 102.767 | 101.844 | -1.200, -0.346, -0.973 | 97.161 | 88.043 | sustained3s |

Kernel files and hashes: specs/manifest.json, specs/inventory.json. Raw runs: results/r{1,2,3}-N_K_M.json; medians: results/summary.json. Harness: patches/ (rt.py unchanged from retime48b).
