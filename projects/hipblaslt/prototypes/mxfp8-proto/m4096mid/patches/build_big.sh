#!/bin/bash
# build_big.sh (inside the container, cwd /workspace): N >= 128 kernels -> kernels/rb/big/ (hand-written assembly), then hazfix.py.
#  OUT=g64v2 ONLY=g64: rebuild only the gen64 kernels (after the K != 5120 scale-panel fix) into kernels/rb/g64v2.
#  gen64.py (round8/m1792n512 whole-kernel generator, M/N/K options): FlyDSL t64x64 tile, m1792n512 final options
#    (S=6 or S=K/256 if smaller, D=2, lds-read-prefetch, scale-preload, LDS-staged whole-line stores, load-spread, nt stores,
#    epilogue-trim, aligned scale reads); tile map lin (FlyDSL grid order) and xb (2-D per-XCD block, xb.py).
#  emit8.py (round8/big8k persistent MT256x256 generator, M/N/K options) on ext/big8k-tmpl.s: big8k p0 defaults
#    (S4 D2 R3 NS8 NW4 GM8 TAILH2 QRB8192), nt weight loads (default) and plain weight loads (WPOL=, big16k p2).
#  fast128.py (round8/m4096n128, M/K options) on ext/m4096n128-w2t64.s with the m4096n128 final options.
#  gen128.py (round8/l128 gen.py) on ext/l128-prod.s with the l128 final options (M=25600 N=128 K=6144 only).
set -e; cd /workspace; o=kernels/rb/${OUT:-big}; mkdir -p $o
F64="D=2 LRP=1 SC=pre STORE=stage INTER=LBW NTD=1 EPO=1 SAI=1"
g64() { local sh=$1 tm=$2; IFS=_ read T H1 H2 <<< "$sh"; local s=$(( H1 / 256 <= 6 ? H1 / 256 - 1 : 6 ))   # stages < K tiles (K=1280: 4; S = K tiles was nondeterministic)
  local map; if [[ $tm == lin ]]; then map="TMAP=lin"; else map=$(python3 patches/xb.py $H2 $T); [[ $map == TMAP=lin ]] && return 0; fi
  python3 patches/gen64.py base/l128-prod.s $o/g64${tm}_$sh.s M=$H2 N=$T K=$H1 S=$s $F64 $map > /dev/null && echo "g64${tm}_$sh $map grid $(( H2 / 64 * T / 64 ))"; }
for sh in 128_5120_1152 128_5120_1792 128_2048_5120 128_1280_8192 512_5120_1792 512_1280_4096 512_2048_5120 512_1280_8192 \
          2048_5120_1152 2048_5120_1792 8192_5120_1152 16384_5120_1152; do g64 $sh lin; g64 $sh xb; done
[[ ${ONLY:-} == g64 ]] && { for f in $o/*.s; do python3 patches/hazfix.py $f | grep -v "m0-ldsdma=0 valu-sgpr-vmem=0 valu-vgpr-readlane=0" || true; done; (cd $o && sha256sum *.s > SHA256SUMS); exit 0; }
E8="S=4 D=2 R=3 NS=8 NW=4 GM=8 TAILH=2 QRB=8192"
e8() { local sh=$1 grid=$2; IFS=_ read T H1 H2 <<< "$sh"; local gm=8; (( T / 256 % 8 )) && gm=$(( T / 256 ))
  python3 patches/emit8.py ext/big8k-tmpl.s $o/e8nt_$sh.s M=$H2 N=$T K=$H1 GRID=$grid $E8 GM=$gm > /dev/null && echo "e8nt_$sh grid $grid"
  python3 patches/emit8.py ext/big8k-tmpl.s $o/e8pl_$sh.s M=$H2 N=$T K=$H1 GRID=$grid $E8 GM=$gm WPOL= > /dev/null && echo "e8pl_$sh grid $grid"; }
e8 512_6144_25600 200; e8 2048_5120_1792 56; e8 2048_1280_4096 128; e8 2048_2048_5120 160; e8 2048_1280_8192 256; e8 2048_6144_25600 200
e8 8192_5120_1792 224; e8 8192_1280_4096 256; e8 8192_2048_5120 160; e8 8192_1280_8192 256; e8 8192_6144_25600 200
e8 16384_5120_1792 224; e8 16384_1280_4096 256; e8 16384_2048_5120 256; e8 16384_1280_8192 256; e8 16384_6144_25600 256
F128="pre=3 cs=1 sp=1 st=wide a1=1 vacc=1 lgp=1 nops=0 map=xcd fil=6"
python3 patches/fast128.py ext/m4096n128-w2t64.s $o/f128_128_1280_4096.s m=4096 k=1280 $F128 > /dev/null && echo f128_128_1280_4096
python3 patches/fast128.py ext/m4096n128-w2t64.s $o/f128_128_1280_8192.s m=8192 k=1280 $F128 > /dev/null && echo f128_128_1280_8192
python3 patches/gen128.py ext/l128-prod.s $o/l128_128_6144_25600.s S=5 D=2 LRP=1 SC=pre STORE=stage BL=row > /dev/null && echo l128_128_6144_25600
#  gen128.py with N > 128 (token tiles) and other K (scale-panel LDS pitch rounded up to 1 KB), l128 final options: FlyDSL t128x128 w1x4 tile
for sh in 512_2048_5120 2048_5120_1152 2048_5120_1792 2048_2048_5120 8192_5120_1152 16384_5120_1152 512_1280_4096 512_1280_8192 2048_1280_4096; do IFS=_ read T H1 H2 <<< "$sh"
  python3 patches/gen128.py ext/l128-prod.s $o/g128_$sh.s M=$H2 N=$T K=$H1 S=5 D=2 LRP=1 SC=pre STORE=stage BL=row > /dev/null && echo "g128_$sh grid $(( H2 / 128 * T / 128 ))"
  python3 patches/gen128.py ext/l128-prod.s $o/g128xb_$sh.s M=$H2 N=$T K=$H1 S=5 D=2 LRP=1 SC=pre STORE=stage BL=row $(python3 patches/xb.py $H2 $T 128) > /dev/null && echo "g128xb_$sh"; done
cp ext/n512c-c6-asr.s $o/n512c_512_5120_1152.s        # case-study finals as built: n512c/align512 final
cp ext/m128c-pq.s $o/m128c_128_5120_1152.s            # m128c final
cp ext/l512-c6.s $o/l512_512_6144_25600.s             # l512 final
cp ext/n2048b-e3ws.s $o/n2048b_2048_5120_1152.s       # n2048b final
cp ext/big16k-p2.s $o/big16k_16384_2048_5120.s        # big16k persistent p2 (verification runs)
for f in $o/*.s; do python3 patches/hazfix.py $f | grep -v "m0-ldsdma=0 valu-sgpr-vmem=0 valu-vgpr-readlane=0" || true; done
(cd $o && sha256sum *.s > SHA256SUMS)
cmp $o/f128_128_1280_4096.s ext/m4096n128-c12_fin.s > /dev/null 2>&1 && echo "f128 m4096 == c12_fin" || diff $o/f128_128_1280_4096.s ext/m4096n128-c12_fin.s | head -6
