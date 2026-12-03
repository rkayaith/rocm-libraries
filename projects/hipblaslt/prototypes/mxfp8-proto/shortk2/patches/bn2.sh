#!/bin/bash
# bn2.sh (in the container): N=32 diagnostics (wrong output) at lb=3 lrp=1: dgE empty, dgA no weight loads, dgB no
# activation/scale loads, dgAB no loads -> kernels/n32/m{M}_dg*.s
set -e; cd /workspace; o=kernels/n32
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
C="pre=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 ord=P+B0+B1+B2+A3+B3+A4+B4 strict=1 lb=3 lrp=1"
for m in 4096 8192; do w=1; [[ $m == 8192 ]] && w=2
  for d in E:empty=1 A:dno=A B:dno=B AB:dno=AB; do $Q $o/m${m}_dg${d%%:*}.s m=$m waves=$w $C ${d#*:} > /dev/null; python3 patches/hazfix.py $o/m${m}_dg${d%%:*}.s > /dev/null; done
done; ls $o | grep dg
