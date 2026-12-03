#!/bin/bash
# t8.sh OUT SPEC... : paired graph-timer replay on the timing GPU (physical 5 = logical 0), with idle check
# (amd-smi: activity, VRAM, processes) before and after and a 0.1 s sysfs power/clock log during the run.
# SPEC as pair.py. Extra pair.py flags via T8_ARGS, passes via T8_PASSES (default 10).
set -u
cd /workspace; source asmlab/scripts/env.sh
export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
out=$1; shift; rm -f results/$out-gate.txt
hw=$(ls -d /sys/bus/pci/devices/0000:98:00.0/hwmon/hwmon*)
idle() { amd-smi monitor -g 0 -u -v -p 2>/dev/null | tail -1; amd-smi process -g 0 --json 2>/dev/null | python3 -c "import json,sys; d=json.load(sys.stdin); p=[q for g in d for q in g.get('process_list',[]) if isinstance(q.get('process_info'),dict)]; v=sum((q.get('process_info',q).get('mem_usage',{}) or {}).get('value',0) for q in p if isinstance(q,dict)); print('kfd_procs',len(p),'proc_vram',v)" 2>/dev/null || echo "kfd_procs ?"; }
for try in 1 2 3 4 5 6; do idle > results/$out-idle-pre.txt; grep -q " 0 %" results/$out-idle-pre.txt && break; sleep 3; done
if ! grep -q " 0 %" results/$out-idle-pre.txt || ! grep -qE " 28[0-9] MB" results/$out-idle-pre.txt; then echo "GPU not idle (gate)"; cat results/$out-idle-pre.txt; exit 3; fi
dev=/sys/bus/pci/devices/0000:98:00.0
( while :; do echo "$(date +%s.%N) $(cat $hw/freq1_input) $(cat $hw/freq2_input) $(cat $hw/power1_input) $(grep -o "[0-9]*Mhz \*" $dev/pp_dpm_fclk | head -1 | tr -d "Mhz *")"; sleep 0.1; done ) > results/$out-power.txt &
pm=$!
( while :; do amd-smi process -g 0 --json 2>/dev/null | python3 -c "import json,sys; d=json.load(sys.stdin); p=[q for g in d for q in g.get('process_list',[]) if isinstance(q.get('process_info'),dict)]; v=[(q.get('process_info',q).get('mem_usage',{}) or {}).get('value',0) for q in p if isinstance(q,dict)]; print(len(p), sum(1 for x in v if x), sorted(v)[-2:] if v else [])" 2>/dev/null; sleep 2; done ) > results/$out-procs.txt &
pp=$!
HIP_VISIBLE_DEVICES=0 python3 patches/pair.py time "$@" --slots 8 --passes ${T8_PASSES:-10} ${T8_ARGS:-} --out results/$out.json 2>&1 | grep -E " us |FAIL"
kill $pm $pp
awk '$2>1{bad=1} END{print (bad?"foreign VRAM during run: YES":"foreign VRAM during run: none (one nonzero-VRAM KFD process = this run)")}' results/$out-procs.txt | tee -a results/$out-gate.txt
for try in 1 2 3 4 5 6; do sleep 2; idle > results/$out-idle-post.txt; grep -q " 0 %" results/$out-idle-post.txt && grep -qE " 28[0-9] MB" results/$out-idle-post.txt && break; done
gate=PASS; grep -q " 0 %" results/$out-idle-post.txt && grep -qE " 28[0-9] MB" results/$out-idle-post.txt || gate=FAIL
echo "gate $gate: pre [$(tr "\n" " " < results/$out-idle-pre.txt)] post [$(tr "\n" " " < results/$out-idle-post.txt)]" | tee -a results/$out-gate.txt
python3 - results/$out-power.txt <<'PY'
import sys
r = [l.split() for l in open(sys.argv[1]) if len(l.split()) >= 4]
busy = [(int(x[1]) / 1e6, int(x[3]) / 1e6) for x in r if int(x[3]) > 500e6]
fc = [int(x[4]) for x in r if len(x) > 4 and int(x[3]) > 500e6]
if busy:
    print(f'power: {len(busy)} samples > 500 W, mean {sum(p for _, p in busy) / len(busy):.0f} W, max {max(p for _, p in busy):.0f} W, '
          f'GFX {min(s for s, _ in busy):.0f}-{max(s for s, _ in busy):.0f} MHz mean {sum(s for s, _ in busy) / len(busy):.0f}'
          + (f', FCLK {min(fc)}-{max(fc)} mean {sum(fc) / len(fc):.0f}' if fc else ''))
PY
