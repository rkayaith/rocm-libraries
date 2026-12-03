#!/bin/bash
# survey.sh LIST (inside the container, GPU 5 = HIP 0): UTCL1 / TCP / SQ counter groups for every "SHAPE LABEL RT-ARGS" line -> results/pmc/LABEL/summary.txt
cd /workspace
while read -r sh label args; do
  [[ -z $sh || $sh == \#* ]] && continue
  for g in "TCP_UTCL1_TRANSLATION_MISS_sum TCP_UTCL1_TRANSLATION_HIT_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum TCP_UTCL1_REQUEST_sum" \
           "GRBM_GUI_ACTIVE SQ_WAVES SQ_INSTS_VMEM_RD SQ_INSTS_LDS" \
           "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"; do
    PMC_ONLY="$g" bash patches/pmc.sh $label $sh $args < /dev/null > /dev/null 2>&1
  done
  echo "== $label"; grep -E "UTCL1|GRBM|SQ_|TCP_|TA_" results/pmc/$label/summary.txt
done < "$1"
