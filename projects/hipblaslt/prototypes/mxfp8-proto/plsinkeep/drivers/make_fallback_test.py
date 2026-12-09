# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
W=Path(__file__).resolve().parents[1]
s=(W.parent/'mi355prep/patches/rt.py').read_text()
anchor='cap.ref = ref; cap.golden = realhip[0](); torch.cuda.synchronize()'
s=s.replace(anchor,anchor+'\n# PLSKEEP ineligible-epilogue probe: alpha=2, exact power-of-two reference.\nref=ref*2; cap.ref=ref; cap.golden=cap.golden*2')
(W/'drivers/fallback_rt.py').write_text(s)
