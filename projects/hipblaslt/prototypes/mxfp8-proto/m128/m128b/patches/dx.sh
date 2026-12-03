#!/usr/bin/env bash
# dx.sh 'CMD' : run CMD (one string) inside the m128b task container (cwd /workspace).
exec ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o 'ControlPath=/tmp/r7-setup-%r@%h:%p' \
  rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu "docker exec -i -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-m128b bash -lc $(printf '%q' "$*")"
