#!/bin/bash
# usage: cr.sh check|time BASECAP BASE.s --out F [--context L=CAP:CODE ...]   (close512 chain_replay, base layout only)
cd /workspace && source asmlab/scripts/env.sh && cd /workspace/tile48
export LAYOUT_FEATURES=${LAYOUT_FEATURES:-base} ASMLAB_T=512 ASMLAB_BUILD=/workspace/tile48/build
python3 chain_replay.py "$@" 2>&1 | grep -v -i warn
