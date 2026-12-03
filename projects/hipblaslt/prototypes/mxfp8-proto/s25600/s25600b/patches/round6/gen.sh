#!/bin/bash
# usage: gen.sh NAME [ENV=VAL ...]   (cfg/NAME.yaml -> tl/NAME, log results/gen-NAME.log); develop e20e1a01 TensileLite (read-only /rebase)
cd /workspace; n=$1; shift; rm -rf tl/$n
env "$@" HIP_VISIBLE_DEVICES=${GENDEV:-0} TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/rebase/build-develop/tensilelite/rocisa:/rebase/develop-src/projects/hipblaslt/tensilelite python3 /rebase/develop-src/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile cfg/$n.yaml tl/$n --prebuilt-client=/rebase/build-develop/tensilelite/client/tensilelite-client > results/gen-$n.log 2>&1
echo rc=$?; grep -E 'reject:|PASS|FAIL|fault|Error' results/gen-$n.log | sort | uniq -c | head; find tl/$n -name '*.s' | head -3
