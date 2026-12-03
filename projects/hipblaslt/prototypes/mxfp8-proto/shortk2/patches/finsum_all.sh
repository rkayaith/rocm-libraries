#!/bin/bash
# finsum_all.sh: per-shape final-run tables (results/finsum.md)
cd "$(dirname "$0")/.."
{ python3 patches/finsum.py fin 1_5120_1152 prod,v0,v1,v2,v3 vlcp:v3,v1:v3
python3 patches/finsum.py fin 4_5120_1152 prod,v0,v1,v3,v3r,vx4r vx4rlcp:vx4r,vx4rlr:vx4r,v3r:vx4r
python3 patches/finsum.py fin 1_5120_1792 prod,v0,v1,v3,vx5 vx5lcp:vx5,vx5lr:vx5,v3:vx5
python3 patches/finsum.py fin 4_5120_1792 prod,v0,v1,v3,v3r v3rlcp:v3r,v3rlr:v3r,v3:v3r,vx4:v3r
for s in 1_1280_4096 4_1280_4096; do python3 patches/finsum.py fin $s prod,v0,v1,v2,v3 vlcp:v3,v1:v3; done
python3 patches/finsum.py fin 1_2048_5120 prod,v0,v1,v3,vx1 vx1lcp:vx1,vx1lr:vx1,v3:vx1
for s in 4_2048_5120 1_1280_8192 4_1280_8192; do python3 patches/finsum.py fin $s prod,v0,v1,v2,v3 vlcp:v3,v1:v3; done
python3 patches/finsum.py fin 32_1280_4096 prod,v0,vlb3,vlb3x,vp2d vp2dnl:vp2d,vp2dnx:vp2d,vlb3x:vp2d
python3 patches/finsum.py fin 32_1280_8192 prod,v0,vlb3,vlb3x,vp2c vp2cnl:vp2c,vp2cnx:vp2c,vlb3x:vp2c; } > results/finsum.md
