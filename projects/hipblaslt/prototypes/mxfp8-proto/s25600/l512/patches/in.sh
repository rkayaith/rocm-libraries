#!/bin/bash
# in.sh run.sh-ARGS... : inside the container, with the asmlab environment (ASMLAB_T=512 ASMLAB_H1=6144 ASMLAB_H2=25600); prints result lines only
cd /workspace
export ASMLAB_T=512 ASMLAB_H1=6144 ASMLAB_H2=25600
source asmlab/scripts/env.sh > /dev/null 2>&1
bash patches/run.sh "$@" | grep -a -E "^\{|^telemetry|fault|Error|ok.: (True|False)|^slots|^PTIME|^TSTAMP"
