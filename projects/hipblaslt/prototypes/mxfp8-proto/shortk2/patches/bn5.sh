#!/bin/bash
# bn5.sh (in the container): N=32 diagnostics (wrong output) at the finals: dgfE empty, dgfA no weight loads, dgfB no
# activation/scale loads, dgfAB no loads -> kernels/n32/m{M}_dgf*.s
set -e; cd /workspace; o=kernels/n32
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
B="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 aw=post lb=3 lrp=1 pre=2"
declare -A F=([4096]="waves=1 ord=P+B0+B1+A2+A3+B2+A4" [8192]="waves=2 ord=P+B0+A2+B1+A3+B2+A4")
for m in 4096 8192; do
  for d in E:empty=1 A:dno=A B:dno=B AB:dno=AB; do $Q $o/m${m}_dgf${d%%:*}.s m=$m ${F[$m]} $B ${d#*:} > /dev/null; python3 patches/hazfix.py $o/m${m}_dgf${d%%:*}.s > /dev/null; done
done; ls $o | grep dgf | wc -l
