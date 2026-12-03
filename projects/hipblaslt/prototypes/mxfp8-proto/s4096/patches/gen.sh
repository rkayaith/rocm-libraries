#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# usage: gen.sh NAME [ENV=VAL ...]   (cfg/NAME.yaml -> tl/NAME, log results/logs/gen-NAME.log); cwd /workspace.
# round7: generator = task copy of develop e20e1a01 TensileLite (/workspace/tlsrc = round7/n2048/tlsrc
# projects/hipblaslt/tensilelite, plus s4096 patches) with n2048's rocisa + tensilelite-client (read-only, not rebuilt).
# Client runs on the dev GPU (HIP1 = physical GPU 7). (MI355X round6 version used /rebase/build-develop.)
cd /workspace; n=$1; shift; rm -rf tl/$n; mkdir -p tl results/logs
TB=/prototypes/round7/n2048/tlbuild/tensilelite
env "$@" HIP_VISIBLE_DEVICES=${GENDEV:-1} TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  LD_LIBRARY_PATH=$TB:$LD_LIBRARY_PATH PYTHONPATH=$TB/rocisa:/workspace/tlsrc \
  python3 /workspace/tlsrc/tensilelite/bin/Tensile cfg/$n.yaml tl/$n --prebuilt-client=$TB/client/tensilelite-client \
  > results/logs/gen-$n.log 2>&1
echo rc=$?; grep -E 'reject:|PASS|FAIL|fault|Error' results/logs/gen-$n.log | sort | uniq -c | head; find tl/$n -name '*.s' | head -3
