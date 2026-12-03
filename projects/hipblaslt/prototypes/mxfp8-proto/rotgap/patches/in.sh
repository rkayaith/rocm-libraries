#!/bin/bash
# in.sh SHAPE run.sh-ARGS... : inside the hazsweep container, asmlab environment for SHAPE=T_H1_H2 (PyTorch T, H1, H2;
# hipBLASLt M=H2 N=T K=H1); prints result lines only. Production capture: results/cap/hipbmm-SHAPE (coverage's captures).
cd /workspace
sh=$1; shift
IFS=_ read T H1 H2 <<< "$sh"
export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 COV_SHAPE=$sh RT_BUS=98
source asmlab/scripts/env.sh > /dev/null 2>&1
bash patches/run.sh "$@" | grep -a -E "^\{|^telemetry|fault|Error|error|ok.: (True|False)|^slots|^PTIME|^TSTAMP|^STRESS|stress|Traceback|assert|^PROD"
