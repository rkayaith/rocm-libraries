#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""srdbfix.py IN.s OUT.s: route512 chain B activation-SRD fix. The prologue sets the token SRD's num_records to
(rows - 1) * K + 256 and the K loop advances the SRD base by 256 per K tile without reducing num_records, so the main
loop's last iteration (which prefetches the non-existent K tile 20) reads 256 bytes past the activation buffer for the
last token row of the last token tile. Fix: num_records = rows * K at entry, reduced by 256 with every base advance; the
K-tile-20 prefetch of the last row is then clipped by the buffer bound (returns zeros into a ring stage never read)."""
import re, sys
s = open(sys.argv[1]).read()
n0 = s.count('s_add_u32 s62, s88, 256\n')
assert n0 == 1, n0
s = s.replace('s_add_u32 s62, s88, 256\n', 's_add_u32 s62, s88, s19   // hazsweep srdbfix: num_records = rows * K (was (rows - 1) * K + 256)\n')
pat = re.compile(r'(s_add_u32 s\[sgprSrdB\], s\[sgprSrdB\], 256[^\n]*\n\s*s_addc_u32 s\[sgprSrdB\+1\], s\[sgprSrdB\+1\], 0[^\n]*\n)')
s, n = pat.subn(r'\1s_sub_u32 s[sgprSrdB+2], s[sgprSrdB+2], 256   // hazsweep srdbfix: bound follows the base\n', s)
open(sys.argv[2], 'w').write(s)
print('SRDBFIX', sys.argv[2], 'advances', n)
