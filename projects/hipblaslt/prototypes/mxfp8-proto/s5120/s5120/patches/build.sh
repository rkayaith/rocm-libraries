#!/bin/bash
# build.sh NAME key=value... : k/NAME.s from k/w2n4.s with fast.py (cwd /workspace)
set -e; n=$1; shift
python3 patches/fast.py ${BASE:-k/w2/d3.s} k/$n.s "$@"
