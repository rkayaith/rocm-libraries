#!/bin/bash
# pmc.sh LABEL MANIFEST SELECT REGEX ITERS (inside the container) rocprofv3 counters on GPU 4 (HIP 0), paired.py once mode
# cycling over the 72 rotating weight slots; per-dispatch medians (dispatches after the first 3) in results/pmc/LABEL/summary.txt
cd /workspace; export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh > /dev/null 2>&1
label=$1; man=$2; sel=$3; re=$4; iters=${5:-80}
G=("TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum"
   "TCC_HIT_sum TCC_MISS_sum TCC_REQ_sum TCC_EA0_RDREQ_DRAM_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_DRAM_32B_sum TCC_EA0_WRREQ_sum TCC_EA0_WRREQ_64B_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"
   "TA_TA_BUSY_sum TD_TD_BUSY_sum SQ_WAVES GRBM_GUI_ACTIVE")
mkdir -p results/pmc/$label
[[ -n $PMC_FIRST ]] && G=("${G[@]:0:$PMC_FIRST}")
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  (cd patches; timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "$re" -d /workspace/$out -o p --output-format csv -- \
    python3 paired.py $man --mode once --select $sel --iters $iters --out /workspace/$out/once.json > /workspace/$out/run.log 2>&1) || echo "FAIL $grp"
done
python3 patches/pmc_sum.py results/pmc/$label | tee results/pmc/$label/summary.txt | grep -E "derived|EA0_RDREQ|TCC_HIT|TCC_MISS|WRREQ|_n_"
