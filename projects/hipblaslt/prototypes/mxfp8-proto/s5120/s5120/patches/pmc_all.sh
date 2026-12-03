#!/bin/bash
# pmc_all.sh MANIFEST LABEL... : pmc.sh for each label (our kernels: Cijk_; label flydsl: FlyDSL kernel)
man=$1; shift
for l in "$@"; do re=Cijk_; [[ $l == flydsl* ]] && re=bmm_a8w8; bash pmc.sh $l $man $l $re 48 2>&1 | tail -24; done
