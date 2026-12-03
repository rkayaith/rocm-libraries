#!/bin/bash
# in.sh run.sh-ARGS... : inside the container, with the asmlab environment (ASMLAB_T=16384 ASMLAB_H1=2048 ASMLAB_H2=5120); prints result lines only
cd /workspace
export ASMLAB_T=16384 ASMLAB_H1=2048 ASMLAB_H2=5120
source asmlab/scripts/env.sh > /dev/null 2>&1
bash patches/run.sh "$@" | grep -a -E "^\{|^telemetry|fault|Error|ok.: (True|False)|^slots|^PTIME|^TSTAMP"
