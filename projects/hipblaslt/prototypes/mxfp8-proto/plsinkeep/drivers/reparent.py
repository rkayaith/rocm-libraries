# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Reapply layout/loop hooks to the existing generated one-wave tile parent."""
from pathlib import Path
import re
W=Path(__file__).resolve().parents[1]
def aliases(s):return '\n'.join(l for l in s.splitlines() if l.startswith('.set '))+'\n'
def raw_stock(out,parent):
 # Keep structural rejection separate from the post-loop layout-aware route.
 # Its original generated body and generic accumulator handling are unmodified.
 branch='s_branch label_Preload_Offset_Start_StockRaw\n'
 mark='s_load_dword s12, s[0:1], 40\ns_waitcnt lgkmcnt(0)\n'
 a=out.index('label_FP_Fallback:');i=out.index(mark,a)+len(mark);out=out[:i]+branch+out[i:]
 a=parent.index('label_Preload_Offset_Start:');stock=parent[a:]
 stock=re.sub(r'\blabel_[A-Za-z0-9_]+',lambda m:m[0]+'_StockRaw',stock)
 return out+'\n/* PLSKEEP original generated structural fallback */\n'+aliases(parent[:a])+stock

def one_wave(out,parent):
 state=W/'kernels/generated/m4096n32k1280-onewave/state.json'
 import json
 c=json.loads(state.read_text());assert c['MacroTile0']==16 and c['MacroTile1']==32 and c['NumThreads']==64
 a=re.search(r'/\* ===== s5120 fast path:',out).start();b=out.index('/* ===== end ',a);b=out.index('\n',b)+1
 f=out[a:b];f='\n'.join(l for l in f.splitlines() if not l.startswith('.set '))+'\n'
 p=parent.index('label_Preload_Offset_Start:')+len('label_Preload_Offset_Start:\n');prefix=parent[:p]
 # Geometry comes from Solution; only resources needed by preceding hooks are
 # increased (as for the two-wave fixed-layout re-emission).
 for key in ['amdhsa_accum_offset','amdhsa_next_free_vgpr','amdhsa_next_free_sgpr','amdhsa_group_segment_fixed_size']:
  value=re.search(r'\.'+key+r' (\d+)',out)[1];prefix=re.sub(r'(\.'+key+r' )\d+',lambda m:m[1]+value,prefix)
 for key in ['vgpr_count','sgpr_count','group_segment_fixed_size']:
  value=re.search(r'\.'+key+r':\s+(\d+)',out)[1];prefix=re.sub(r'(\.'+key+r':\s+)\d+',lambda m:m[1]+value,prefix)
 # The layout-aware generic epilogue retains the validated replacement
 # ABI and accumulator snapshot mapping; only its geometry changes to the
 # actual generated one-wave parent's tile. Eligible launches use that
 # parent's generated fused NLL bundle in preserve.ring.
 oldpost=out[out.index('label_Summation_End_24:'):]
 oldpost='.set MT0, 16\n'+oldpost
 oldpost=re.sub(r'(s_mul_i32 s\d+, )32(, s\[sgprWorkGroup0\])',r'\g<1>16\2',oldpost)
 oldpost=re.sub(r'(s_mul_i32 s\d+, s\[sgprWorkGroup0\], )64',r'\g<1>32',oldpost)
 oldpost=re.sub(r'(s_mul_i32 s\[sgprSubtileMGuard\], s\[sgprWorkGroup0\], )32',r'\g<1>16',oldpost)
 stock=parent[p:];i=stock.index('label_Summation_End_24:')
 oldaliases=aliases(out[:a])
 stock=stock[:i]+oldaliases+oldpost
 return prefix+'/* PLSKEEP hooks reapplied to generated MT16x32x256 one-wave Solution, 256 workgroups */\n'+f+aliases(parent[:p])+stock
