#!/usr/bin/env bash
# dev.sh 'CMD' : run CMD in the container on the shared dev GPU 7 (HIP 1), asmlab env, cwd /workspace/patches.
exec "$(dirname "$0")/dx.sh" "export HIP_VISIBLE_DEVICES=1 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1; cd patches; $*"
