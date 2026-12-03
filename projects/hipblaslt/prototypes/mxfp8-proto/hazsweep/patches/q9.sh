#!/bin/bash
# q9.sh: re-time with a sacrificial first variant (zz = a copy of the original launched directly after hipbmm), full
# rotation 3 runs then shared activations 3 runs (GPU 5). Validation results are those of the base specs.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
L="n2048b s25600b l512 m32b1152 m32b1792 m128 s4096b n512x s5120 m4096n128 skinny-m1152n1 skinny-m1152n4 l128 m1792n512 big16k skinny-m4096n1 skinny-m4096n4"
for s in $L; do cp -n results/chk-$s.json results/chk-z-$s.json 2>/dev/null; done
for s in $L; do MODES=x RUNS="1 2 3" bash patches/batch.sh time z-$s; done
for s in $L; do [[ $s == n512x ]] && continue; MODES=s RUNS="1 2 3" bash patches/batch.sh time z-$s; done
