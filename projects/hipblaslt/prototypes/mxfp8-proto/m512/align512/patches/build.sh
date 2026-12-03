#!/usr/bin/env bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p kernels
# Supply route512's r6-sps.s (rebuild with route512/build.py on this branch).
python3 patches/emit512.py kernels/r6-sps.s kernels/c5-nt.s S=10 D=3 ORDER=BWL EPI=1 STNT=1
python3 patches/align_scale.py kernels/c5-nt.s kernels/c6-asr.s
python3 patches/align_scale.py kernels/r6-sps.s kernels/r6-asr.s
sha256sum kernels/{r6-sps,r6-asr,c5-nt,c6-asr}.s > kernels/SHA256SUMS
