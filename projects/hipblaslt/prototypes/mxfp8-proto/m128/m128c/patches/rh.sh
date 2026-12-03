#!/usr/bin/env bash
# Run a command on the MI350X host in the remote prototype root.
exec ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o 'ControlPath=/tmp/r7-setup-%r@%h:%p' \
  rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu "cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201 && $*"
