#!/bin/bash
# build.sh NAME key=value... : k/NAME.s from k/w2t64.s with fast128.py (cwd /workspace)
set -e; n=$1; shift
python3 patches/fast128.py ${BASE:-k/w2t64.s} k/$n.s "$@"
