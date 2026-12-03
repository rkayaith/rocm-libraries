#!/bin/bash
# b7.sh: everything spread between the MFMAs, orders / depth around iBWL (inside the container)
cd /workspace; mkdir -p k; g() { python3 patches/gen64.py base/l128-prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
o="TMAP=x74 NTD=1 EPO=1 SAI=1"
g iBWL S=8 D=2 $o INTER=BWL
g iBLW S=8 D=2 $o INTER=BLW
g iWBL S=8 D=2 $o INTER=WBL
g iLBW S=8 D=2 $o INTER=LBW
g iBWL1 S=8 D=2 $o INTER=BWL LSTART=1
g iBWLd3 S=8 D=3 $o INTER=BWL
g iBWLd1 S=8 D=1 $o INTER=BWL
g iBWLs6 S=6 D=2 $o INTER=BWL
g iBWLs10 S=10 D=2 $o INTER=BWL SREG=1 PANOV=1 F=8
g iBWLs9 S=9 D=2 $o INTER=BWL SREG=1 PANOV=1 F=8
