#!/usr/bin/env bash
# Copy local patches/, kernels/, base/ to the remote task workspace (round7/m1792n128); pull results back with ./sync.sh pull
set -e
cd "$(dirname "$0")"
E="ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p"
RR=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m1792n128
if [[ $1 == pull ]]; then rsync -rlt -e "$E" --exclude 'cap/' --exclude '*.pt' --exclude '*.bin' --exclude 'build/' --exclude 'ui_output*' --exclude '*.out' --exclude '*.db' --exclude 'stats_*' --exclude '*.csv' $RR/results/ results/; exit; fi
for d in patches specs; do rsync -rlt -e "$E" $d/ $RR/$d/; done
