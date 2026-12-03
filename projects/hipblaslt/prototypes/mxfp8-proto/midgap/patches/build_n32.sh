#!/bin/bash
# build_n32.sh (inside the container, cwd /workspace): N=32 kernels -> kernels/rb/n32/ (hand-patched assembly), then hazfix.py.
#  fast.py (round8/s5120 emitter, size-parametric; round8/s4096b design) on the generated 2-wave base ext/s5120-w2n4.s:
#    W2 = s5120 final options (2-wave workgroups, 32 weight rows), W1 = s4096b final options (1-wave, 16 weight rows).
#  Case-study finals copied as built (ext/): m32b s5ds/prs/prsL (M=1152/1792 K=5120), s25600b r8y-l (M=25600 K=6144),
#  s4096b c8_fin (M=4096 K=1280), s5120 c8_fin (M=5120 K=2048).
set -e; cd /workspace; o=kernels/rb/n32; mkdir -p $o
P="python3 patches/fast.py ext/s5120-w2n4.s"
W2="pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
$P $o/f2_m5120.s m=5120 k=2048 $W2                     # = s5120 final (check below)
# K=1280: fast.py needs K % 1024 == 0; use the s4096b emitter (fast4k.py: its copy with M as a parameter) on its base d3.s
Q="python3 patches/fast4k.py ext/s4096b-d3.s"
Q1="waves=1 pre=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 ord=P+B0+B1+B2+A3+B3+A4+B4 strict=1"
Q2="waves=2 pre=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 ord=P+B0+B1+B2+A3+B3+A4+B4 strict=1"
$Q $o/q1_m4096.s m=4096 $Q1                            # = s4096b final + strict
$Q $o/q1_m8192.s m=8192 $Q1                            # 512 one-wave workgroups
$Q $o/q2_m8192.s m=8192 $Q2 || echo "q2_m8192: 2-wave final options not supported"
for k in m32b-s5ds m32b-prs m32b-prsL s25600b-r8y-l s4096b-c8_fin s5120-c8_fin; do cp ext/$k.s $o/$k.s; done
for f in $o/*.s; do python3 patches/hazfix.py $f; done
(cd $o && sha256sum *.s > SHA256SUMS)
cmp $o/f2_m5120.s ext/s5120-c8_fin.s >/dev/null 2>&1 && echo "f2_m5120 == s5120 c8_fin (after hazfix both)" || true
