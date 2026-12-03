#!/bin/bash
# other_gpu.sh GPU BUS (host): Q1 per-XCD clock sampling on another timing GPU (temporary container xcdbal<GPU>, validated kernels only):
# xstamp of ts_b3 (M=8192 N=8192 K=1280) and ts_xm16ux (M=25600 N=16384 K=6144), then ptime of b3 / prod / FlyDSL with amd-smi per-XCD clocks.
set -e
g=$1; bus=$2; P=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7; W=$P/xcdbal$g; C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-xcdbal$g
mkdir -p $W/results/logs $W/kernels
cp -a $P/xcdbal/asmlab $P/xcdbal/patches $P/xcdbal/cfg $W/ 2>/dev/null || true
cp -a $P/xcdbal/kernels/{tmpl.s,b3.s,ts_b3.s,ts_xm16ux.s,x_new_16384_6144_25600.s} $W/kernels/
for d in cap cap-16384_6144_25600; do [[ -e $W/results/$d ]] || cp -al $P/xcdbal/results/$d $W/results/; done
docker container inspect $C >/dev/null 2>&1 || $P/env/start_container.sh xcdbal$g $g > $W/results/logs/start.log 2>&1
B=/sys/bus/pci/devices/0000:$bus:00.0; echo "idle-before busy $(cat $B/gpu_busy_percent) vram $(cat $B/mem_info_vram_used)" | tee $W/results/idle-before.txt; amd-smi process -g $g >> $W/results/idle-before.txt 2>&1
X() { docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 RT_BUS=$bus $1; source asmlab/scripts/env.sh >/dev/null 2>&1; $2"; }
X "ASMLAB_T=8192 ASMLAB_H1=1280 ASMLAB_H2=8192" "RT_XROT=1 RT_SLOTS=32 RT_PT_SEC=5 python3 patches/rt.py xstamp results/cap/hipbmm --out results/xs-b3.json --iters 32 --v ts=p:kernels/ts_b3.s:256:0 2>&1 | grep -a XSTAMP | cut -c1-200"
X "ASMLAB_T=16384 ASMLAB_H1=6144 ASMLAB_H2=25600" "RT_XROT=1 RT_SLOTS=3 RT_PT_SEC=6 python3 patches/rt.py xstamp results/cap-16384_6144_25600/hipbmm --out results/xs-16.json --iters 10 --v ts=p:kernels/ts_xm16ux.s:257:0 2>&1 | grep -a XSTAMP | cut -c1-200"
(end=$(( $(date +%s) + 70 )); while [[ $(date +%s) -lt $end ]]; do echo "T $(date +%s.%N) $(amd-smi metric -g $g -c 2>/dev/null | grep -A1 'GFX_[0-7]:' | grep 'CLK:' | awk '{print $2}' | tr '\n' ' ')"; done > $W/results/xclk-pt.txt) &
X "ASMLAB_T=8192 ASMLAB_H1=1280 ASMLAB_H2=8192" "RT_XROT=1 RT_SLOTS=32 RT_PT_SEC=4 python3 patches/rt.py ptime results/cap/hipbmm --out results/pt.json --v b3=p:kernels/b3.s:256:0 --v prod=plain:prod:0:0 --flyk pw0x4=flydsl_mxpsh_128x256x128_F8_F8_B16_w0_x4_sk1 --flyk f1x0=8w_1x0 --no-real 2>&1 | grep -a PTIME"
wait
echo "idle-after busy $(cat $B/gpu_busy_percent) vram $(cat $B/mem_info_vram_used)" | tee $W/results/idle-after.txt
docker stop $C >/dev/null && echo stopped $C
