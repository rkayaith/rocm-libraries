#!/bin/bash
# tsrun.sh TAG NAME... (host): tsk-instrument kernels/e/NAME.s, run tstamp under both bindings, print per-K-tile p50 / max
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap; cd $R
tag=$1; shift; V=""
for n in "$@"; do
  docker exec -w /workspace rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap bash -c "source asmlab/scripts/env.sh >/dev/null 2>&1; python3 patches/tsk.py kernels/e/$n.s kernels/ts/$n.s > /dev/null && python3 patches/hazscan.py fix kernels/ts/$n.s kernels/ts/$n.s | tail -1" > /dev/null
  V="$V --v dg$n=p:kernels/ts/$n.s:${GRID:-198}:0x80006"
done
for b in x s; do bash patches/ts.sh $tag-$b $b 512_5120_1152 $V | python3 -c "
import sys, json
for l in sys.stdin:
    lab, d = l.split(None, 2)[1:]; d = json.loads(d)
    print('$b', lab, 'end_p50 %.0f end_max %.0f period %.0f gap %.0f lastmfma_p50 %.0f lastmfma_max %.0f' % (d['end_p50'], d['end_max'], d['period'], d['gap_lastend_to_nextstart'], d['last_mfma_p50'], d['last_mfma_max']))
    print('   kt_p50', [round(x) for x in d['ktile_p50']])
    print('   kt_max', [round(x) for x in d['ktile_max']])
    print('   kt_rel', [round(x) for x in d['ktile_rel_p50']])
"; done
