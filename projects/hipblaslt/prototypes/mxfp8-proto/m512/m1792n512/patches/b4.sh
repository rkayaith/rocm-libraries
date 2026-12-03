#!/bin/bash
# b4.sh: aligned weight-scale reads, scales in registers, deeper rings with the panels under the last stages (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="TMAP=x74 NTD=1 EPO=1"
g a0 S=8 D=2 $o
g a1 S=8 D=2 $o SAI=1
g r8 S=8 D=2 $o SAI=1 SREG=1
g r9 S=9 D=2 $o SAI=1 SREG=1 PANOV=1 F=8
g r10 S=10 D=2 $o SAI=1 SREG=1 PANOV=1 F=8
g r9d3 S=9 D=3 $o SAI=1 SREG=1 PANOV=1 F=8
g r8d3 S=8 D=3 $o SAI=1 SREG=1
g r8n S=8 D=2 $o SAI=1 SREG=1 NEG=1
