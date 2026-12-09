# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""The fixed-K replacement inherits accumulator mode from generated Solution."""
from pathlib import Path
import re,json
W=Path(__file__).resolve().parents[1]
def inherit(s,r):
 a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s)
 if not a:return s
 name=f'm{r["M"]}n{r["N"]}k{r["K"]}-miav1'
 state=json.loads((W/'kernels/generated'/name/'state.json').read_text());assert state['MIArchVgpr'] is True
 b=s.index('/* ===== end ',a.start());f=s[a.start():b]
 # The hand loop has reserved v24..39 for accumulator aliases. That placement
 # is independent of native MIArchVgpr selection and is carried across every
 # row, rather than introduced by epilogue-trim.
 f=re.sub(r'v_accvgpr_write(?:_b32)? acc(\d+), 0',lambda m:f'v_mov_b32 v{24+int(m[1])}, 0 // inherited MIArchVgpr accumulator initialization',f)
 f=re.sub(r'v_accvgpr_read(?:_b32)?\s+([^,\n]+),\s*acc(?:\[(\d+)\]|(\d+))',lambda m:f'v_mov_b32 {m[1]}, v{24+int(m[2] or m[3])}',f)
 f=re.sub(r'acc\[(\d+):(\d+)\]',lambda m:f'v[{24+int(m[1])}:{24+int(m[2])}]',f)
 f=f.replace('vacc=0','vacc=1')
 if 'map=xcd' in f:
  old='s_and_b32 s94, s13, 7\ns_lshl_b32 s94, s94, 5\ns_lshr_b32 s95, s13, 3\ns_add_u32 s94, s94, s95 // tile\n'
  assert old in f
  f=f.replace(old,'/* native WorkGroupMappingXCC/chiplet_transform; emitted by the existing component */\n'+(W/'kernels/native-xcc.s.inc').read_text()+'s_mov_b32 s92, 0 // restore zero structural-guard accumulator after native remap scratch\n')
  f=f.replace('map=xcd','map=native_xcc')
 return s[:a.start()]+f+s[b:]
