#!/bin/bash
# batch.sh QUEUE SPEC... (host side, nohup). QUEUE=val: check + neg per spec on dev GPU 7.
# QUEUE=time: per spec (after its check JSON exists and every hipBLASLt-side variant passed), runs r1..r3 alternating
# full rotation (timex, tag x<r>-SPEC) and shared activations (times, tag s<r>-SPEC) on GPU 5. Logs results/hlogs/.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep
q=$1; shift; mkdir -p $R/results/hlogs; cd $R
ok() { python3 -c "
import json,sys; d=json.load(open('$R/results/chk-$1.json')); c=d['check']
bad=[k for k,v in c.items() if not (v.get('ok') and v.get('deterministic') and v.get('stress_mismatches') in (0,None))]
sys.exit(1 if bad else 0)" 2>/dev/null; }
for s in "$@"; do
  if [[ $q == val ]]; then
    [[ -f results/chk-$s.json ]] || bash patches/hz.sh check $s chk-$s > results/hlogs/chk-$s.log 2>&1
    [[ -f results/neg-$s.json ]] || bash patches/hz.sh neg $s neg-$s > results/hlogs/neg-$s.log 2>&1
    echo "$(date -u +%T) val $s $(grep -c "ok': True" results/hlogs/chk-$s.log) ok / $(grep -c "ok': False" results/hlogs/neg-$s.log) neg-fail"
  else
    for i in $(seq 1 360); do [[ -f results/chk-$s.json ]] && break; sleep 30; done
    ok $s || { echo "$(date -u +%T) $s: check not clean, skipped"; continue; }
    for r in ${RUNS:-1 2 3}; do
      for m in ${MODES:-x s}; do
        t=$m$r-$s; [[ -f results/$t.json ]] && continue
        bash patches/hz.sh time$m $s $t > results/hlogs/$t.log 2>&1
        echo "$(date -u +%T) $t $(grep -a "^{" results/hlogs/$t.log | tail -1 | cut -c1-300) $(grep GATE results/hlogs/$t.log)"
      done
    done
  fi
done
