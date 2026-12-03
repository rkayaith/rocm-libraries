#!/usr/bin/env bash
# Copy local patches/ (and kernels/, base/, specs/ if present) to the remote task workspace (round7/widerow); pull results back with ./sync.sh pull
set -e
cd "$(dirname "$0")"
E="ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p"
RR=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow
if [[ $1 == pull ]]; then rsync -rlt -e "$E" --exclude 'cap/' --exclude '*.pt' --exclude '*.bin' --exclude 'logs/' --exclude 'ui_output*' --exclude '*.att' --exclude '*.out' --exclude '*.db' --exclude 'dbg/*.bin' $RR/results/ results/; exit; fi
for d in patches specs kernels base lists; do [[ -d $d ]] && rsync -rlt -e "$E" $d/ $RR/$d/; done
exit 0
