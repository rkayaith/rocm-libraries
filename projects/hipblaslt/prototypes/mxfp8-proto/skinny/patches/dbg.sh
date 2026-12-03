#!/bin/bash
docker exec -w /workspace/patches rkayaith-aiter-custom-hipblaslt-image-proto-r7-skinny bash -lc "export HIP_VISIBLE_DEVICES=1 ASMLAB_LIB=/opt/rocm; source ../asmlab/scripts/env.sh >/dev/null 2>&1; SYN=$3 python3 dbg.py $1 $2 2>&1 | grep -v -i warn | tail -30"
