#!/bin/bash
set -euo pipefail
cd /workspace
sh=$1; shift
IFS=_ read -r T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2
source asmlab/scripts/env.sh
export PYTHONPATH=/workspace/asmlab/python:${PYTHONPATH:-}
python3 patches/sustained.py ptime "$@"
