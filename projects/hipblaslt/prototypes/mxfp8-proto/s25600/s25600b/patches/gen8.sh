#!/bin/bash
# Build the s25600b kernels from round6/s25600's k/r3p.s (preshuffle step) with fly.py + lean8.py (LEAN="wide" etc.).
# usage: gen8.sh NAME fly-options...   -> k8/NAME.s, k8/NAME-l.s
set -e
cd /workspace; n=$1; shift
python3 patches/fly.py k/r3p.s k8/$n.s "$@"
python3 patches/lean8.py k8/$n.s k8/$n-l.s ${LEAN:-} > /dev/null
