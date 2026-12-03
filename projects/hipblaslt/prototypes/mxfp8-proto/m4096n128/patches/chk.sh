#!/bin/bash
# chk.sh OUT : validation of every chain row, ablation, tried kernel and negative control on the dev GPU (HIP 1)
source specs.sh
python3 mk.py ../man/chk_all.json --dev $CHAIN $ABL $TRIED $NEG flydsl && \
python3 paired.py ../man/chk_all.json --mode check --out ../results/checks/$1.json 2>&1 | grep -a -E "^(CHECK|NEGATIVE)|Error|assert"
