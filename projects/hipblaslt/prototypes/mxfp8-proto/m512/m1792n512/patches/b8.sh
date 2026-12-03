#!/bin/bash
# b8.sh: spread schedules around iLBW (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="TMAP=x74 NTD=1 EPO=1 SAI=1"
g iLBW S=8 D=2 $o INTER=LBW
g iLWB S=8 D=2 $o INTER=LWB
g iLBW1 S=8 D=2 $o INTER=LBW LSTART=1
g xLBW S=8 D=2 $o INTER=LBW MIX=1
g xLBW0 S=8 D=2 $o INTER=LBW MIX=1 MIXOFF=0
g xLWB S=8 D=2 $o INTER=LWB MIX=1
g iLBWs6 S=6 D=2 $o INTER=LBW
g iLBWs10 S=10 D=2 $o INTER=LBW SREG=1 PANOV=1 F=8
g iLBWd3 S=8 D=3 $o INTER=LBW
