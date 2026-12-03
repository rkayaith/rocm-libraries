cd /workspace
mk() { n=$1; shift; python3 p8/emit_loop.py kernels/n8-ds2.s kernels/n8-$n-l.s STAGE SC=pre ACC=vgpr EARLYW "$@" >/dev/null && python3 p8/spec_prologue.py kernels/n8-$n-l.s kernels/n8-$n.s >/dev/null; }
mk f3 S=3 D=2
mk f2 S=2 D=2
mk f3l0 S=3 D=2 LSTART=0
mk f3l4 S=3 D=2 LSTART=4
mk f3ev S=3 D=2 EVEN
mk f3ev0 S=3 D=2 EVEN LSTART=0
mk f3r3 S=3 D=2 RPM=3
mk f2ev S=2 D=2 EVEN
mk f4 S=4 D=2
mk f43 S=4 D=3
