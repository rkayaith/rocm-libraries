# b2.sh (cwd /workspace): first chain draft on the 2-wave FlyDSL tile (t32x32 w1x2, 160 WGs)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
$P k/c1.s pa=3
$P k/c2.s pre=3
$P k/c3.s pre=3 cs=1
$P k/c4.s pre=3 cs=1 sp=1
$P k/c5.s pre=3 cs=1 sp=1 st=plain
$P k/c6.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1
$P k/c7.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 aw=post
$P k/c8.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=4
$P k/c9.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=4 aw=post
$P k/c10.s pre=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=4
$P k/c11.s pre=2 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=4
$P k/c12.s pre=3 cs=1 sp=1 st=nt nops=0 a1=1 vacc=1 la=4
# diagnostics (wrong output) at c6: no weights / no activations+scales / neither
$P k/d6A.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 dno=A
$P k/d6B.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 dno=B
$P k/d6AB.s pre=3 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 dno=AB
python3 patches/tstamp_asm.py k/c6.s k/ts7_c6.s ours7
