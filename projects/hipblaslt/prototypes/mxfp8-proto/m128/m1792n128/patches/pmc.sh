#!/bin/bash
# pmc.sh LABEL REGEX RT-ARGS... (inside the container): rocprofv3 counters on the timing GPU (HIP 0), rt.py once (eager launches
# cycling over the rotating slots, full X rotation); per-dispatch medians in results/pmc/LABEL/summary.txt (m4096n128 pmc.sh)
cd /workspace; W=/workspace; label=$1; re=$2; shift 2
export ASMLAB_T=128 ASMLAB_H1=5120 ASMLAB_H2=1792 RT_XROT=1; source asmlab/scripts/env.sh > /dev/null 2>&1
G=("SQ_WAVES SQ_WAVE_CYCLES SQ_BUSY_CYCLES GRBM_GUI_ACTIVE"
   "SQ_WAIT_ANY SQ_WAIT_INST_ANY SQ_ACTIVE_INST_ANY SQ_INSTS_VMEM_RD"
   "TCC_HIT_sum TCC_MISS_sum TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_DRAM_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_WRREQ_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TA_BUSY_avr"
   "TCC_REQ_sum TCC_READ_sum TCC_WRITE_sum TCC_EA0_WRREQ_64B_sum"
   "TCP_TCC_WRITE_REQ_sum TCP_TCC_WRITE_REQ_LATENCY_sum TCC_BUSY_avr TCC_TAG_STALL_sum")
mkdir -p $W/results/pmc/$label
for grp in "${G[@]}"; do
  out=$W/results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "$re" -d $out -o p --output-format csv -- \
    python3 patches/rt.py once results/cap/hipbmm-128_5120_1792 --out $out/once.json --no-real --iters 48 "$@" > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 $W/patches/pmc_sum.py $W/results/pmc/$label > $W/results/pmc/$label/summary.txt; cat $W/results/pmc/$label/summary.txt
