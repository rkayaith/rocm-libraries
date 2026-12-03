#!/bin/bash
# att.sh LABEL BIND SHAPE ITER RT-ARGS... (host side) rocprofv3 thread trace on GPU 5 in the rotgap container: rt.py once
# (BIND x = full rotation RT_XROT=1, s = shared activations, 72 W slots), traced dispatch ITER of kernels matching ATT_RE.
# -> results/att/LABEL/{timeline,summary,seg,ktile}.txt
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap
label=$1; bind=$2; sh=$3; iter=$4; shift 4
IFS=_ read T H1 H2 <<< "$sh"
if [[ $bind == x ]]; then XE="-e RT_XROT=1"; else XE="-e RT_SLOTS=72"; fi
docker exec -w /workspace $XE -e ASMLAB_T=$T -e ASMLAB_H1=$H1 -e ASMLAB_H2=$H2 -e COV_SHAPE=$sh $C bash -c "
  source asmlab/scripts/env.sh > /dev/null 2>&1
  out=/workspace/results/att/$label; rm -rf \$out; mkdir -p \$out
  HIP_VISIBLE_DEVICES=0 timeout -s KILL 400 rocprofv3 --att \
    --att-library-path /prototypes/round7/n2048/tools/rocprof-trace-decoder-manylinux-2.28-0.1.6-Linux/opt/rocm/lib \
    --att-shader-engine-mask 0xFFFFFFFF --att-buffer-size 0x40000000 --kernel-iteration-range '[$iter]' \
    --kernel-include-regex '${ATT_RE:-MT64x48x256}' -d \$out -o $label -- \
    python3 patches/rt.py once results/cap/hipbmm-$sh --out \$out/rt.json --iters $((iter + 2)) --no-real $* > \$out/run.log 2>&1
  echo rc=\$?
  ui=\$(find \$out -type d -name 'ui_output*' | head -1); echo ui: \$ui
  python3 patches/att_timeline.py \$ui > \$out/timeline.txt
  python3 patches/att_summary.py \$ui > \$out/summary.txt
  python3 patches/att_seg.py \$ui 25 > \$out/seg.txt
  python3 patches/att_ktile.py \$ui > \$out/ktile.txt
  grep -E 'median phase|last wave end|shader clock' \$out/timeline.txt; head -1 \$out/seg.txt; head -16 \$out/summary.txt; cat \$out/ktile.txt"
