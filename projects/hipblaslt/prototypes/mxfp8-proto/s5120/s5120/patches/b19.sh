# b19.sh: diagnostic - activations loaded to VGPRs (no LDS-DMA), wrong output
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 pre=2 la=4 lb=4 nb=6"
$P k/bv0.s $X
$P k/bv1.s $X bvg=1
$P k/bv2.s $X bvg=1 lb=8
$P k/bv3.s $X lb=8
