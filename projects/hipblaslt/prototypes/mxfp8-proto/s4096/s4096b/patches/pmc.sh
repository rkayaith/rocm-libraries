#!/bin/bash
# pmc.sh LABEL MANIFEST SELECT REGEX [ITERS] (inside the container): rocprofv3 counters on GPU 6 (HIP 0), paired.py once
# mode (eager launches cycling over the rotating weight slots); per-dispatch medians in results/pmc/LABEL/summary.txt
cd /workspace; source asmlab/scripts/env.sh > /dev/null 2>&1; W=/workspace
label=$1; man=$2; sel=$3; re=$4; it=${5:-48}
G=("SQ_WAVES SQ_WAVE_CYCLES SQ_BUSY_CYCLES GRBM_GUI_ACTIVE"
   "SQ_WAIT_ANY SQ_WAIT_INST_ANY SQ_ACTIVE_INST_ANY SQ_INSTS_VMEM_RD"
   "TCC_HIT_sum TCC_MISS_sum TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_DRAM_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_WRREQ_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TA_BUSY_avr")
mkdir -p $W/results/pmc/$label
for grp in "${G[@]}"; do
  out=$W/results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "$re" -d $out -o p --output-format csv -- \
    bash -c "cd $W/patches && python3 paired.py $man --mode once --select $sel --iters $it --out $out/once.json" > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 $W/patches/pmc_sum.py $W/results/pmc/$label > $W/results/pmc/$label/summary.txt; cat $W/results/pmc/$label/summary.txt
