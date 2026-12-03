#!/bin/bash
# dx.sh 'CMD' (local side): run CMD inside the big16k container (cwd /workspace, asmlab env for M=5120 N=16384 K=2048).
# HIP device defaults to the dev GPU (HIP 1 = physical GPU 7); timing goes through timed.sh/gated.sh on the host.
exec ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p \
  rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-big16k \
  bash -lc "$(printf '%q' "export HIP_VISIBLE_DEVICES=${DXDEV:-1} ASMLAB_T=16384 ASMLAB_H1=2048 ASMLAB_H2=5120 ASMLAB_WROWS=32; source asmlab/scripts/env.sh >/dev/null 2>&1; $1")"
