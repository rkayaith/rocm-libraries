#!/bin/bash
# fly_run.sh OUT NAMESFILE: fly_abl.py over the names in NAMESFILE
python3 fly_abl.py $1 $(sed "s/^/flydsl_bmm_mxfp8_mfma_/" $2 | tr "\n" " ") 2>&1 | grep -a -E "^(OK|SKIP|RESULT)"
