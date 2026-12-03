#!/bin/bash
# chain512.sh (inside the container): rotgap chain on the n512c final c6-asr (hazard-fixed), M=1152 N=512 K=5120
cd /workspace; b=patches/build512.sh
bash $b a0                                            # = n512c c6-asr + hazsweep fix (bitwise identical to kernels/hz)
bash $b a1 BPAIR=4                                    # grouped-activation-prefetch
bash $b a2 BPAIR=4 QMAP=wpair                         # + row-complete activation copies
bash $b a3 BPAIR=4 QMAP=wpair ORDER=WLMBN             # + weights-first issue order
bash $b a4 BPAIR=4 QMAP=wpair ORDER=WLMBN S=11        # + 11-stage activation ring
XMAP=r4x2 bash $b a5 BPAIR=4 QMAP=wpair ORDER=WLMBN S=11   # + 4x2 per-XCD tile map (grid 240)
cmp kernels/e/a0.s kernels/hz/n512c-c6-asr.s && echo A0_EQUALS_HZ_FINAL
sha256sum kernels/e/a?.s > kernels/e/SHA256SUMS-chain
