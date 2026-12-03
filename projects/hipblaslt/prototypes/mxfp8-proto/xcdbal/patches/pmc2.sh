#!/bin/bash
# pmc2.sh LABEL RT-ARGS...  (inside the container) store/load-path counter groups, one rocprofv3 pass per group, GPU 4 (HIP 0),
# rt.py once (RT_XROT/RT_SLOTS from the environment), 24 launches -> results/pmc/LABEL/<group>/, summary.txt (per-dispatch medians).
# Give exactly one hipBLASLt-side variant per call (all share a kernel name); diagnostic labels must start with dg.
cd /workspace; label=$1; shift
G=("GRBM_GUI_ACTIVE TCC_CYCLE_sum TCC_BUSY_sum TCC_TAG_STALL_sum"
   "TCC_EA0_WRREQ_sum TCC_EA0_WRREQ_LEVEL_sum TCC_EA0_WRREQ_STALL_sum TCC_TOO_MANY_EA_WRREQS_STALL_sum"
   "TCC_EA0_WRREQ_DRAM_CREDIT_STALL_sum TCC_EA0_RDREQ_DRAM_CREDIT_STALL_sum TCC_EA0_RDREQ_GMI_CREDIT_STALL_sum TCC_EA0_WRREQ_GMI_CREDIT_STALL_sum"
   "TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_DRAM_sum"
   "TCC_WRITEBACK_sum TCC_NORMAL_WRITEBACK_sum TCC_NORMAL_EVICT_sum TCC_IB_STALL_sum"
   "TCC_HIT_sum TCC_MISS_sum TCC_READ_sum TCC_WRITE_sum"
   "TCP_TCC_WRITE_REQ_sum TCP_TCC_WRITE_REQ_LATENCY_sum TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum"
   "TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum TCP_TCP_TA_DATA_STALL_CYCLES_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum"
   "SQ_VMEM_WR_TA_DATA_FIFO_FULL SQ_INSTS_VMEM_WR SQ_INST_CYCLES_VMEM_WR SQ_BUSY_CYCLES"
   "TCP_LFIFO_STALL_CYCLES_sum TCP_RFIFO_STALL_CYCLES_sum TCP_TCR_RDRET_STALL_sum TCP_TD_TCP_STALL_CYCLES_sum"
   ${PMC_EXTRA:+"$PMC_EXTRA"})
[ -n "$PMC_ONLY" ] && G=("$PMC_ONLY")
mkdir -p results/pmc/$label
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80); rm -rf $out; mkdir -p $out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex "${PMC_RE:-Cijk_|mxscale|flydsl|mxfp8}" -d $out -o p --output-format csv -- \
    python3 patches/rt.py once results/cap/hipbmm --out $out/rt.json --iters 24 "$@" > $out/run.log 2>&1 || echo "FAIL $grp"
done
python3 patches/pmc_sum.py results/pmc/$label > results/pmc/$label/summary.txt; echo "pmc $label done"
