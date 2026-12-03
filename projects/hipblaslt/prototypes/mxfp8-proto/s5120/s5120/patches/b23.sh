# b23.sh: early-scale-panels (preload=12): scale panels at entry, around the early weight tiles; with/without X L2 warm-up
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 pre=2 la=4 preload=12"
$P k/e1.s $X early=post
$P k/e2.s $X early=pre
$P k/e3.s $X early=post xpf=1 xpfs=0
$P k/e4.s $X early=pre xpf=1 xpfs=0
$P k/e5.s $X early=post bpre=1
$P k/e6.s $X early=pre bpre=1
$P k/e7.s $X early=post pre=3
for n in 1 2 3 4 5; do $P k/es$n.s $X stamp=2 $(case $n in 1) echo early=post;; 2) echo early=pre;; 3) echo early=post xpf=1 xpfs=0;; 4) echo early=pre xpf=1 xpfs=0;; 5) echo early=post bpre=1;; esac) >/dev/null; python3 patches/tstamp_asm.py k/es$n.s k/ts8_e$n.s ours8 >/dev/null; done
