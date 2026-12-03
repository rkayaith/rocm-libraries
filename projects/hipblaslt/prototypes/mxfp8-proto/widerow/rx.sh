#!/bin/bash
# rx.sh CMD (local): run CMD in the midgap container (cwd /workspace); rh.sh-like host access: rx.sh -h CMD runs on the host in round7/widerow.
E="ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p"
H=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu; R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow
if [[ $1 == -h ]]; then shift; $E $H "cd $R && $*"; else $E $H "docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow bash -c '$*'"; fi
