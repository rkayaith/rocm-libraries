#!/bin/bash
# chain8.sh build|check|time N : the s25600b chain on top of round6/s25600 (k/ = round6 make_chain.sh output).
# build: new rows into k8/ (fly.py + lean8.py from k/r3p.s); check: strict/bitwise/20-run determinism of every
# row + negative controls (dev GPU 7); time N: N repeated paired graph-replay runs of the whole chain (GPU 5).
set -e
cd /workspace; source asmlab/scripts/env.sh
g() { bash patches/gen8.sh "$@" > /dev/null; }
C=/workspace/results/cap0/prodb; K=/workspace/k; K8=/workspace/k8
NEW="early=$C:$K8/r8a-l.s@pc spre=$C:$K8/r8b-l.s@pc look=$C:$K8/r8c-l.s@pc"
NEW="$NEW order=$C:$K8/r8d-l.s@pc wide=$C:$K8/r8e-l.s@pc spro=$C:$K8/r8f-l.s@pc"
XCD="spread=$C:$K8/r8y-l.s@pc"   # tried, not in the chain: x8=$C:$K8/r8x-l.s@pc (xcd-grouping)
OLD="prod=$C tuned=$C:$K/gen-pgr2.s ring3=$C:$K/r3.s pre=$C:$K/r3p.s@p dtv3=$C:$K/d3.s@p"
OLD="$OLD lean=$C:$K/d3-l.s@p cs=$C:$K/d3c-l.s@pc dec=$C:$K/d3cds-l.s@pc"
case $1 in
build)
  for neg in "" neg; do s=${neg:+-neg}
    g r8a$s early $neg                                          # prologue-trim: first weight tiles at kernel entry
    g r8b$s early spre $neg                                     # scale-preload: whole-K activation-scale panel
    g r8c$s early spre P=2 A=5 $neg                             # prefetch-lookahead: activations 5 ahead (6 stages), weights 2 ahead
    g r8d$s early spre P=2 A=5 ord=fly pro=fly $neg             # copy-issue-order: weights first, activation copies after the LDS reads
    LEAN=wide g r8e$s early spre P=2 A=5 ord=fly pro=fly $neg   # wide-output-store
    LEAN="wide spp" g r8f$s early spre P=2 A=5 ord=fly pro=fly spro $neg   # specialized-prologue
  done
  LEAN="wide spp" g r8x early spre P=2 A=5 ord=fly pro=fly spro xcd8   # xcd-grouping (tried): FlyDSL _xcd tile map
  LEAN="wide spp" g r8x-neg early spre P=2 A=5 ord=fly pro=fly spro xcd8 neg
  LEAN="wide spp" g r8y early spre P=2 A=5 ord=fly pro=fly spro wsplit       # load-spread: second K half of the weight refill after the first MFMA half
  LEAN="wide spp" g r8y-neg early spre P=2 A=5 ord=fly pro=fly spro wsplit neg
  LEAN="wide spp neg" g r8f-negst early spre P=2 A=5 ord=fly pro=fly spro   # store control: two output blocks swapped
  sha256sum k8/r8?-l.s k8/r8?-neg-l.s k8/r8f-negst-l.s | tee results/kernel-hashes.txt ;;
check)
  export ASMLAB_T=32 ASMLAB_H1=6144 ASMLAB_H2=25600 ASMLAB_LIB=/opt/rocm ASMLAB_WROWS=32
  HIP_VISIBLE_DEVICES=1 python3 patches/pair.py check $OLD $NEW $XCD fly=/workspace/results/cap0/fly@shw --out results/chain-check.json 2>&1 | grep -E "PASS|FAIL"
  NEG=$(echo $NEW | sed 's/-l\.s/-neg-l.s/g; s/\([a-z]*\)=/\1n=/g')
  HIP_VISIBLE_DEVICES=1 python3 patches/pair.py check pc=$C:$K/d3cds-l.s@pc $NEG nst=$C:$K8/r8f-negst-l.s@pc spreadn=$C:$K8/r8y-neg-l.s@pc --out results/chain-neg.json 2>&1 | grep -E "PASS|FAIL"
  HIP_VISIBLE_DEVICES=1 python3 patches/pair.py check --negative $NEW $XCD --out results/chain-negdata.json 2>&1 | grep -E "PASS|FAIL" ;;
time)
  for i in $(seq 1 ${2:-3}); do bash patches/t8.sh ${CHAIN_TAG:-chain}-$i $OLD $NEW $XCD fly=/workspace/results/cap0/fly@shw; done ;;
esac
