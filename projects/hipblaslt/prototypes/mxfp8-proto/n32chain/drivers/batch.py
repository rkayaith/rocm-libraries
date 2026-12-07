# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Casefix measurement logic unchanged; only task-owned paths and identity differ."""
from pathlib import Path
import sys
W=Path(__file__).resolve().parents[1]
s=(W.parent/'casefix/patches/batch.py').read_text().replace("C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-casefix'","C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n32chain'")
exec(compile(s,'casefix/patches/batch.py','exec'),dict(__file__=str(Path(__file__).resolve()),__name__='__main__'))
