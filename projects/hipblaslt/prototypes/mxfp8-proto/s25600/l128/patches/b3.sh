#!/bin/bash
cd /workspace; g() { python3 patches/gen.py base/prod.s k/$1.s "${@:2}" > /dev/null || echo "gen fail $1"; }
C="LRP=1 BL=row"
g s1 S=5 D=2 $C PRE= INTER=RWB LSTART=0 LEVERY=2
g s2 S=5 D=2 $C PRE= INTER=RBW LSTART=0 LEVERY=2
g s3 S=5 D=2 $C PRE=W INTER=RB LSTART=0 LEVERY=2
g s4 S=5 D=2 $C PRE=B INTER=RW LSTART=1 LEVERY=2
g s5 S=5 D=2 $C PRE= INTER=RWB LSTART=0 LEVERY=1
g s6 S=7 D=2 $C PRE= INTER=RWB LSTART=0 LEVERY=2
g s7 S=5 D=3 $C PRE= INTER=RBW LSTART=1 LEVERY=2
g s8 S=5 D=2 $C PRE= INTER=RWB LSTART=0 LEVERY=2 RPM=1
