#!/bin/bash
# Build every chain kernel (hand-written assembly) into kernels/chain/ and record hashes.
set -e
cd "$(dirname "$0")/.."
o=kernels/chain
for n in 1 4; do
  python3 patches/gen.py $o/n${n}_1_rs4.s
  python3 patches/gen.py $o/n${n}_2_rs4p.s preload=1
  python3 patches/gen3.py $o/n${n}_3_lds.s NT=$n R=4 S=4 rows=c RC=4
  python3 patches/gen3.py $o/n${n}_4_bal.s NT=$n R=5 S=3 rows=c RC=4
  python3 patches/gen3.py $o/n${n}_5_nt.s NT=$n R=5 S=3 rows=c RC=4 nt=1
  python3 patches/gen3.py $o/n${n}_6_ord.s NT=$n R=5 S=3 rows=c RC=4 nt=1 xpos=2
  python3 patches/gen3.py $o/n${n}_7_xcd.s NT=$n R=5 S=3 rows=c RC=4 nt=1 xpos=2 xcd=1
  python3 patches/gen3.py $o/n${n}_8_s2.s NT=$n R=5 S=2 rows=c RC=4 nt=1 xpos=2 xcd=1
  python3 patches/gen3.py $o/m4k_n${n}_8_s2.s NT=$n K=1280 R=8 S=2 rows=c RC=8 nt=1 xpos=1 xcd=1
  python3 patches/gen3.py $o/m4k_n${n}_r16.s NT=$n K=1280 R=16 S=1 rows=c RC=16 nt=1 xpos=2 xcd=1
done
(cd $o && sha256sum *.s > SHA256SUMS)
