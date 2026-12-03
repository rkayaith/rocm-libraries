#!/bin/bash
# build.sh (in the container, micro/): m0dma variants. dw{1,4}_n{0,1}: hazardous (0) / llc-padded (1); neg: stale-M0 control.
set -e; cd "$(dirname "$0")"
b() { mkdir -p t_$1; (cd t_$1 && /opt/rocm/bin/hipcc -O2 --offload-arch=gfx950 $2 ../m0dma.cpp -o ../$1 -save-temps 2>&1 | grep " error:" || true); }
for d in 1 4; do for n in 0 1; do b dw${d}_n$n "-DDW=$d -DNOPS=$n"; b gl${d}_n$n "-DGL=1 -DDW=$d -DNOPS=$n"; done; b dw${d}_neg "-DDW=$d -DNOPS=0 -DNEGJ=5"; b gl${d}_neg "-DGL=1 -DDW=$d -DNOPS=0 -DNEGJ=5"; done
sha256sum dw*_n? dw*_neg gl*_n? gl*_neg > SHA256SUMS
