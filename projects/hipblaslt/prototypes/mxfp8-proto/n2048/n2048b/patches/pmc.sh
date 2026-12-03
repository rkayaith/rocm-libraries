#!/bin/bash
# pmc.sh LABEL REGEX RT-ARGS...  (inside the container) rocprofv3 counters on GPU 6 (HIP 0), rt.py once, 48 eager launches
# cycling over the 72 rotating weight slots; per-dispatch medians (dispatches after the first 3) in results/pmc/LABEL/summary.txt
cd /workspace; export ASMLAB_T=2048; source asmlab/scripts/env.sh > /dev/null 2>&1
label=$1; re=$2; shift 2
G=("TCC_HIT_sum TCC_MISS_sum TCC_REQ_sum TCC_READ_sum"
   "TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_DRAM_sum TCC_TAG_STALL_sum TCC_BUSY_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"
   "TA_TA_BUSY_sum TD_TD_BUSY_sum"
   "TA_BUFFER_READ_WAVEFRONTS_sum TA_BUFFER_READ_LDS_WAVEFRONTS_sum"
   "TCP_UTCL1_TRANSLATION_MISS_sum TCP_UTCL1_TRANSLATION_HIT_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum TCP_UTCL1_REQUEST_sum"
   "SQ_WAVES SQ_BUSY_CYCLES SQ_WAIT_INST_ANY SQ_INSTS_VMEM_RD GRBM_GUI_ACTIVE")
mkdir -p results/pmc/$label
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "$re" -d $out -o p --output-format csv -- \
    env RT_DIAG_NOCHECK=1 python3 p8/rt.py once --out $out/rt.json --iters 48 "$@" > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 p8/pmc_sum.py results/pmc/$label | tee results/pmc/$label/summary.txt | grep -E "derived|EA0_RDREQ_sum|TCC_HIT|TCC_MISS|DRAM"
