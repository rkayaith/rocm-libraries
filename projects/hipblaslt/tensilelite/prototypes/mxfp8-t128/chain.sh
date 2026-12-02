#!/bin/bash
# Build the asm chain for a ring mode: chain.sh <base.s> <ringmode> <tag>  -> k/<tag>_{ring,fp,lean,rw,ek}.s
set -e
B=$1; M=$2; T=$3
cd /workspace
python3 patches/ring.py $B k/${T}_ring.s $M
python3 patches/fastpro.py k/${T}_ring.s k/${T}_f.s xml
python3 patches/reduce.py k/${T}_f.s k/${T}_fp.s preduce
python3 patches/lean.py k/${T}_fp.s k/${T}_lean.s
python3 patches/reducew.py k/${T}_lean.s k/${T}_rw.s
python3 patches/earlyk.py k/${T}_rw.s k/${T}_ek.s
python3 patches/earlyk.py k/${T}_rw.s k/${T}_ekneg.s neg_drop
