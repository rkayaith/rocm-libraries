#!/bin/bash
# dx.sh 'CMD' (local side): run CMD inside the big8k container (cwd /workspace, asmlab env for M=8192 N=8192 K=1280).
# HIP device defaults to the dev GPU (HIP 1 = physical GPU 7); timing goes through timed.sh/gated.sh on the host.
SH=${SHAPE:-8192_1280_8192}; IFS=_ read ST SH1 SH2 <<< "$SH"; CAPV=results/cap/hipbmm; [[ $SH != 8192_1280_8192 ]] && CAPV=results/cap-$SH/hipbmm
exec ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p \
  rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-bigstore \
  bash -lc "$(printf '%q' "export HIP_VISIBLE_DEVICES=${DXDEV:-0} ASMLAB_T=$ST ASMLAB_H1=$SH1 ASMLAB_H2=$SH2 ASMLAB_WROWS=32 RT_CAP=$CAPV; source asmlab/scripts/env.sh >/dev/null 2>&1; $1")"
