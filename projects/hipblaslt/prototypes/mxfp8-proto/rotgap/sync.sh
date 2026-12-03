#!/usr/bin/env bash
# Copy local patches/ and llc/ to the remote task workspace (round7/rotgap); pull results back with ./sync.sh pull
set -e
cd "$(dirname "$0")"
E="ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p"
RR=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
if [[ $1 == pull ]]; then rsync -rlt -e "$E" --exclude 'cap' --exclude 'att/*/*/' --exclude '*.att' --exclude '*.out' --exclude 'build/' --exclude '*.pt' --exclude '*.bin' --exclude '*.hsaco' $RR/results/ results/; exit; fi
for d in patches specs; do rsync -rlt -e "$E" $d/ $RR/$d/; done
