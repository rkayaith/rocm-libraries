#!/bin/bash
# pr.sh TAG SHAPE ORDER SPECFILE... (host side): gated paired run on GPU 5 with the timer-order rule (coordinator, hazsweep):
# production is flanked by sacrificial copies of a validated candidate (sac0 before, sac1 after; never reported), so the
# variant after prod is a sacrificial copy in forward and reverse passes. ORDER: fwd | rev | shuf (variants and FlyDSL
# calls mixed; seed from TAG). SPECFILEs hold rt.py --v / --flyk args; specs/SHAPE.fly (FlyDSL best configs) is appended.
# Env SAC=path:grid overrides the sacrificial kernel (default: the shape's coverage kernel). Results results/TAG.json.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow; cd $R
tag=$1; sh=$2; ord=$3; shift 3
case $sh in
  512_2048_5120) sac=${SAC:-kernels/fin/g128xb_512_2048_5120.s:160} ;;
  512_1280_8192) sac=${SAC:-kernels/fin/g128xb_512_1280_8192.s:256} ;;
  128_6144_25600) sac=${SAC:-kernels/fin/l128_128_6144_25600.s:200} ;;
  512_5120_1152) sac=${SAC:-kernels/fin/n512c_a5.s:240:0x80006} ;;
  2048_5120_1152) sac=${SAC:-kernels/fin/n2048b_c7.s:198:0x2008} ;;
  512_5120_1792) sac=${SAC:-kernels/fin/m1792n512_h2.s:224} ;;
  512_6144_25600) sac=${SAC:-kernels/fin/l512_512_6144_25600.s:200:0x2002} ;;
  8192_5120_1152) sac=${SAC:-kernels/q8.s:256} ;;
  16384_5120_1152) sac=${SAC:-kernels/q16.s:256} ;;
  8192_1280_8192) sac=${SAC:-kernels/fin/b3.s:256} ;;
  2048_5120_1792) sac=${SAC:-kernels/fin/r2g.s:224} ;;
esac
[[ $sac == *:*:* ]] || sac=$sac:0; sl=p; [[ $sac == kernels/fin/r2g.s* ]] && sl=pc
args="--v sac0=$sl:${sac} --v prod=plain:prod:0:0 --v sac1=$sl:${sac}"
for f in "$@"; do args="$args $(cat $f)"; done
[[ -f specs/$sh.fly ]] && args="$args $(cat specs/$sh.fly)"
labels=$(python3 - "$tag" "$ord" $args <<'EOF'
import sys, random
tag, ord_, a = sys.argv[1], sys.argv[2], sys.argv[3:]
v = [a[i + 1].split('=', 1)[0] for i in range(len(a) - 1) if a[i] in ('--v', '--flyk')]
real = '--no-real' not in a
mid = [x for x in v if x not in ('sac0', 'prod', 'sac1')] + (['flydsl'] if real else [])
if ord_ == 'rev': mid = mid[::-1]
elif ord_ == 'shuf': random.Random(tag).shuffle(mid)
print(','.join(['sac0', 'prod', 'sac1'] + mid))
EOF
)
echo "ORDER $labels"
RT_ORDER=$labels RT_XROT=1 bash patches/timed.sh $tag $sh $args 2>&1 | grep -E '^\{|GATE|^idle|rror|fault|^PTIME|^telemetry'
