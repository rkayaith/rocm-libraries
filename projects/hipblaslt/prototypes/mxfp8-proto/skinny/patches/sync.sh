#!/usr/bin/env bash
# Copy local patches/ and kernels/ to the remote task workspace (round7/skinny).
set -e
cd "$(dirname "$0")/.."
rsync -a -e "ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p" \
  patches/ rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/skinny/patches/
[[ -d kernels ]] && rsync -a -e "ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p" \
  kernels/ rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/skinny/kernels/
true
