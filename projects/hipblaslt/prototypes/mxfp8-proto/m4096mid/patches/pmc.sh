#!/bin/bash
# pmc.sh LABEL RT-ARGS...  -> results/pmc/LABEL/<group>/ ; per-dispatch medians (dispatches 3..) in results/pmc/LABEL/summary.txt
# One rocprofv3 pass per counter group, GPU 6 (HIP 0), rt.py once with 72 rotating weight slots, 24 launches.
# Give exactly one variant per call (chain B variants share a kernel name).
cd /workspace; label=$1; sh=$2; shift 2   # m4096mid: SHAPE = T_H1_H2
IFS=_ read T H1 H2 <<< "$sh"; export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 RT_XROT=1; source asmlab/scripts/env.sh > /dev/null 2>&1
G=("TCC_HIT_sum TCC_MISS_sum TCC_REQ_sum TCC_READ_sum"
   "TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_DRAM_sum TCC_TAG_STALL_sum TCC_BUSY_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"
   "TA_TA_BUSY_sum TD_TD_BUSY_sum"
   "TA_BUFFER_READ_WAVEFRONTS_sum TA_BUFFER_READ_LDS_WAVEFRONTS_sum"
   "TCP_UTCL1_TRANSLATION_MISS_sum TCP_UTCL1_TRANSLATION_HIT_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum TCP_UTCL1_REQUEST_sum"
   "SQ_WAVES SQ_BUSY_CYCLES SQ_WAIT_INST_ANY SQ_INSTS_VMEM_RD GRBM_GUI_ACTIVE"
   "TCC_EA0_RDREQ_DRAM_CREDIT_STALL_sum TCC_STREAMING_REQ_sum TCC_NC_REQ_sum TCC_BUBBLE_sum"
   "TCC_EA0_WRREQ_sum TCC_EA0_WRREQ_64B_sum TCC_EA0_RDREQ_DRAM_sum TCC_EA0_WRREQ_DRAM_sum"
   "SQ_INSTS_LDS SQ_LDS_BANK_CONFLICT SQ_INSTS_VALU SQ_INSTS_SALU"
   ${PMC_EXTRA:+"$PMC_EXTRA"})
[ -n "$PMC_ONLY" ] && G=("$PMC_ONLY")
mkdir -p results/pmc/$label
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 240 rocprofv3 --pmc $grp --kernel-include-regex "${PMC_RE:-Cijk_|mxscale|flydsl|mxfp8}" -d $out -o p --output-format csv -- \
    python3 patches/rt.py once results/cap/hipbmm-$sh --out $out/rt.json --iters 24 "$@" > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 patches/pmc_sum.py results/pmc/$label | tee results/pmc/$label/summary.txt
