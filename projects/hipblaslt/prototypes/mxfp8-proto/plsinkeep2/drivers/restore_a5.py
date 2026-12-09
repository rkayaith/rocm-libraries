# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
w=Path('/workspace/kernels')
for n in ['n25600_look','n25600_order','n25600_wide','specialized_guarded_epilogue','n25600_spro','terminal_wait_trim','plain_output_store','cross_tile_lr']:
 p=w/('32_6144_25600-'+n+'.s');p.write_text(p.with_suffix('.before-nb8.s').read_text())
print('A5_RESTORED')
