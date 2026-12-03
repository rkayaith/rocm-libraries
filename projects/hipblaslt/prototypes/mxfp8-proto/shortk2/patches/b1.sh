#!/bin/bash
# b1.sh (in the container): first N=4 candidates. gen7 (dec25600 persistent decode: one 4-wave WG per CU, activations
# once per WG, compact scales, simd-balanced split, register epilogue) at M=5120 K=2048 and M=8192 K=1280; gen3 (skinny)
# grid variants. hazfix + hazscan clean.
set -e; cd /workspace; o=kernels/n4; mkdir -p $o
g() { local gen=$1 k=$2; shift 2; python3 patches/$gen.py $o/$k.s "$@" > /dev/null; python3 patches/hazfix.py $o/$k.s > /dev/null
      python3 patches/hazscan.py scan $o/$k.s | grep -q 'sites=0 ' || { echo "hazards in $k"; exit 1; }; echo built $k; }
g gen7 g7_m5120   M=5120 K=2048 NT=4 R=4 S=4 G=256 W=4 edpp=1          # 5 tiles/CU: 1 per wave + 1 split
g gen7 g7_m8192   M=8192 K=1280 NT=4 R=8 S=2 G=256 W=4 edpp=1          # 4 tiles/CU: 1 per wave
g gen3 g3_m5120_r5 NT=4 K=2048 R=5 S=2 rows=c RC=5 nt=1 xpos=2 xcd=1   # grid 1024 (4 one-wave WGs per CU)
g gen3 g3_m5120_r4 NT=4 K=2048 R=4 S=4 rows=c RC=4 nt=1 xpos=2 xcd=1   # grid 1280
(cd $o && sha256sum *.s > SHA256SUMS)
