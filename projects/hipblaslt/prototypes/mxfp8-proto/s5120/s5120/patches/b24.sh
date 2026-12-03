# b24.sh: activation-loader waves (4-wave WG: waves 0-1 compute + weights, waves 2-3 load activations and panels)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 ldw=1"
$P k/w_a.s $X pre=2 la=4
$P k/w_b.s $X pre=2 la=4 ldla=4
$P k/w_c.s $X pre=3 la=5
$P k/w_d.s $X pre=4 la=8
$P k/w_e.s $X pre=2 la=4 ldla=2
python3 patches/tstamp_asm.py k/w_a.s k/ts6_wa.s ours6 >/dev/null
