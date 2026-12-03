#!/bin/bash
# in.sh run.sh-ARGS... : inside the container, with the asmlab environment (ASMLAB_T=8192 ASMLAB_H1=1280 ASMLAB_H2=8192); prints result lines only
cd /workspace
export ASMLAB_T=8192 ASMLAB_H1=1280 ASMLAB_H2=8192
source asmlab/scripts/env.sh > /dev/null 2>&1
bash patches/run.sh "$@" | grep -a -E "^\{|^telemetry|fault|Error|ok.: (True|False)|^slots|^PTIME|^TSTAMP"
