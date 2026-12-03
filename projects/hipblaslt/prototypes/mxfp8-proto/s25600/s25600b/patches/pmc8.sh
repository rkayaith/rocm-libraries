#!/bin/bash
# pmc8.sh LABEL REGEX SPEC... -> results/pmc/LABEL/<group>/ ; per-dispatch medians (dispatches 3..) in summary.txt
# One rocprofv3 pass per counter group (counter groups from round7/route512 pmc.sh), timing GPU, pair.py once
# with the shared inputs (8 rotating weight slots), 24 eager launches; REGEX selects the profiled kernel.
cd /workspace; source asmlab/scripts/env.sh
export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
label=$1 re=$2; shift 2
G=("TCC_HIT_sum TCC_MISS_sum TCC_REQ_sum TCC_READ_sum"
   "TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_DRAM_sum TCC_TAG_STALL_sum TCC_BUSY_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"
   "TA_TA_BUSY_sum TD_TD_BUSY_sum"
   "TA_BUFFER_READ_WAVEFRONTS_sum TA_BUFFER_READ_LDS_WAVEFRONTS_sum"
   "TCP_UTCL1_TRANSLATION_MISS_sum TCP_UTCL1_TRANSLATION_HIT_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum TCP_UTCL1_REQUEST_sum"
   "SQ_WAVES SQ_BUSY_CYCLES SQ_WAIT_INST_ANY SQ_INSTS_VMEM_RD GRBM_GUI_ACTIVE"
   "TCC_EA0_RDREQ_DRAM_CREDIT_STALL_sum TCC_STREAMING_REQ_sum TCC_NC_REQ_sum TCC_BUBBLE_sum"
   ${PMC_EXTRA:+"$PMC_EXTRA"})
[ -n "$PMC_ONLY" ] && G=("$PMC_ONLY")
mkdir -p results/pmc/$label
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "$re" -d $out -o p --output-format csv -- \
    python3 patches/pair.py once "$@" --iters 24 --out $out/once.json > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 patches/pmc_sum.py results/pmc/$label | tee results/pmc/$label/summary.txt
