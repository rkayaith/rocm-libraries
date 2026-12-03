#!/bin/bash
# pmc.sh LABEL BIND SHAPE RT-ARGS...  (host side) rocprofv3 counters on GPU 5 in the rotgap container, rt.py once,
# BIND x = full rotation (RT_XROT=1, every slot its own X/SX/W/SW), s = shared activations (72 W/SW slots).
# One rocprofv3 pass per counter group; per-dispatch medians (dispatches 3..) -> results/pmc/LABEL/summary.txt
# Give exactly one variant per call (our variants share a kernel name). FlyDSL: --flyk L=NAME (with --no-real).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap
label=$1; bind=$2; sh=$3; shift 3
IFS=_ read T H1 H2 <<< "$sh"
if [[ $bind == x ]]; then XE="-e RT_XROT=1"; else XE="-e RT_SLOTS=72"; fi
G=("TCC_HIT_sum TCC_MISS_sum TCC_REQ_sum TCC_READ_sum"
   "TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum"
   "TCC_EA0_RDREQ_LEVEL_sum TCC_EA0_RDREQ_DRAM_sum TCC_TAG_STALL_sum TCC_BUSY_sum"
   "TCP_TCC_READ_REQ_sum TCP_TCC_READ_REQ_LATENCY_sum TCP_PENDING_STALL_CYCLES_sum TCP_TCR_TCP_STALL_CYCLES_sum"
   "TA_TA_BUSY_sum TD_TD_BUSY_sum"
   "TCP_UTCL1_TRANSLATION_MISS_sum TCP_UTCL1_TRANSLATION_HIT_sum TCP_UTCL1_STALL_INFLIGHT_MAX_sum TCP_UTCL1_REQUEST_sum"
   "SQ_WAVES SQ_BUSY_CYCLES SQ_WAIT_INST_ANY SQ_INSTS_VMEM_RD GRBM_GUI_ACTIVE"
   "TCC_EA0_RDREQ_DRAM_CREDIT_STALL_sum TCC_STREAMING_REQ_sum TCC_NC_REQ_sum TCC_BUBBLE_sum"
   ${PMC_EXTRA:+"$PMC_EXTRA"})
[ -n "$PMC_ONLY" ] && G=("$PMC_ONLY")
docker exec $C mkdir -p /workspace/results/pmc/$label
for grp in "${G[@]}"; do
  out=results/pmc/$label/$(echo $grp | tr ' ' '+' | cut -c1-80)
  docker exec -w /workspace $XE -e ASMLAB_T=$T -e ASMLAB_H1=$H1 -e ASMLAB_H2=$H2 -e COV_SHAPE=$sh $C bash -c "
    source asmlab/scripts/env.sh > /dev/null 2>&1; rm -rf $out; mkdir -p $out
    HIP_VISIBLE_DEVICES=0 timeout -s KILL 300 rocprofv3 --pmc $grp --kernel-include-regex '${PMC_RE:-Cijk_|mxscale|bmm}' -d $out -o p --output-format csv -- \
      python3 patches/rt.py once results/cap/hipbmm-$sh --out $out/rt.json --iters ${PMC_ITERS:-24} --no-real $* > $out/run.log 2>&1 || echo FAIL $grp"
done
docker exec -w /workspace $C bash -c "python3 patches/pmc_sum.py results/pmc/$label | tee results/pmc/$label/summary.txt"
