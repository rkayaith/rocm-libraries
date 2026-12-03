#!/bin/bash
# m128c sweep 5: encoding without a zero codeword (max1) and NaN-injection validation builds
set -e
cd "$(dirname "$0")"; K=../kernels/m128/c128-x.s; O=../kernels/m128c/sw5; mkdir -p $O
F="--plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq A0,A1|P,B0,B1,B2,B3,A2,A3 --dred --dwide --fpoll --splits 5"
python3 spec128.py $K $O/f5.s $F
python3 spec128.py $K $O/f5e.s $F --enc max1
python3 spec128.py $K $O/f5-inj.s $F --naninj
python3 spec128.py $K $O/f5e-inj.s $F --enc max1 --naninj
python3 spec128.py $K $O/fpe.s --plain --ring 4 --ahead 3 --spre --rfirst --pairmap --seq "A0,A1|P,B0,B1,B2,B3,A2,A3" --dred --dwide --fpoll --enc max1
(cd $O && sha256sum *.s > SHA256SUMS)
