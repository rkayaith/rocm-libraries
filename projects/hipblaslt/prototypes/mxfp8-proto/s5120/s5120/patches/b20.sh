# b20.sh: timestamp builds of the final kernel and its load-removal diagnostics
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
FIN="pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
for n in c8_fin d_A d_B d_AB; do python3 patches/tstamp_asm.py k/$n.s k/ts6_$n.s ours6 >/dev/null; done
$P k/s_fin.s $FIN stamp=1 >/dev/null; python3 patches/tstamp_asm.py k/s_fin.s k/ts8_fin.s ours8 >/dev/null
