#!/bin/bash
# b6.sh: refills / LDS reads spread between the MFMAs (FlyDSL load-spread) (inside the container); base a1
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="S=8 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1"
g a1 $o
g iL $o INTER=L
g iL1 $o INTER=L LSTART=1
g iWL $o INTER=WL
g iLW $o INTER=LW
g iBWL $o INTER=BWL
g iWB $o INTER=WB
g iBL $o INTER=BL
g iLB $o INTER=LB
g iLs10 S=10 D=2 TMAP=x74 NTD=1 EPO=1 SAI=1 SREG=1 PANOV=1 F=8 INTER=L
