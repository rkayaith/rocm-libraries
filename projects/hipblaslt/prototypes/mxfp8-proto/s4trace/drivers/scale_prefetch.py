# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preload six packed scale words directly into spare v119..v124 for two K tiles.

Scale source remains the existing BLK32_UE8M0_32_8_EXT SRDs. For each lane the scale group and intra-panel byte exactly invert the inherited LDS scale staging: A group=(wave%2)*4+g, B group=(wave//2)*2+g, byte=lane*4. Each dword holds the four MFMA scale selectors used across two DU128 tiles. No ABI/resource allocation changes.
"""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];parent=w/'kernels/mfma-priority-fixed.s';text=parent.read_text();lo=text.index('/* PRELOOP start */');pre=text[:lo];body=text[lo:]
# These registers are not used by inherited main or final loops.
loop=text[text.index('label_LoopBeginL:'):text.index('label_SkipToEnd:')]
assert not re.search(r'\bv(?:119|12[0-7])\b|v\[(?:119|12[0-7]):',loop)
init='''// s4trace: exact global addresses of packed two-tile scale words
v_lshrrev_b32 v127, 6, v[vgprSerial]
v_and_b32 v125, 1, v127
v_lshlrev_b32 v125, 2, v125
v_mul_lo_u32 v125, s[sgprScaleGroupSpanMXSA], v125
v_lshrrev_b32 v126, 1, v127
v_lshlrev_b32 v126, 1, v126
v_mul_lo_u32 v126, s[sgprScaleGroupSpanMXSB], v126
v_and_b32 v127, 63, v[vgprSerial]
v_lshlrev_b32 v127, 2, v127
v_add_u32 v125, v125, v127
v_add_u32 v126, v126, v127
'''
def loads():
 ls=['// s4trace: direct scale prefetch for the following two DU128 tiles\n']
 for role,n,base,start in [('MXSA',4,125,119),('MXSB',2,126,123)]:
  for g in range(n):
   if g:ls.append(f'v_add_u32 v127, '+(f'v{base}' if g==1 else 'v127')+f', s[sgprScaleGroupSpan{role}]\n')
   addr=base if not g else 127;ls.append(f'buffer_load_dword v{start+g}, v{addr}, s[sgprSrd{role}:sgprSrd{role}+3], 0 offen\n')
 return ''.join(ls)
# Replace scale LDS reads by the current register-prefetched words. Fully drain old operand reads before publishing the words.
scale={17:119,18:120,19:121,116:122,117:123,118:124};new=[];initial_added=False
for l in body.splitlines(True):
 m=re.match(r'ds_read_b32 v(17|18|19|116|117|118), v(?:12|15) ',l)
 if m:
  dst=int(m.group(1))
  if dst==17:new += ['s_waitcnt vmcnt(0) // s4trace: prefetched scale words and prior data ready\n','s_waitcnt lgkmcnt(0) // s4trace: prior operand reads ready\n']
  new.append(f'v_mov_b32 v{dst}, v{scale[dst]} // s4trace: use prefetched scale\n');continue
 if l.startswith('buffer_load_dwordx4') and ('sgprSrdMXSA' in l or 'sgprSrdMXSB' in l):
  if not initial_added:new.append(loads());initial_added=True
  continue
 if (l.startswith('s_mov_b32 m0,') and 'sgprLocalWriteBaseAddrMXS' in l) or (l.startswith('s_xor_b32') and 'sgprLocalWriteBaseAddrMXS' in l) or l.startswith(('v_xor_b32 v12,','v_xor_b32 v15,')):continue
 new.append(l)
body=''.join(new)
# Every even main copy updates both scale SRDs in partition 2. Issue next-panel words at partition 3.
a=body.index('label_LoopBeginL:');b=body.index('label_SkipMainloop:');mid=body[a:b];count=0
parts=re.split(r'(/\* MAINLOOP_C[01] start \*/)',mid)
for i in range(1,len(parts),2):
 if 'C0' in parts[i]:parts[i+1]=parts[i+1].replace('/* partition=3 subIterK=0 */','/* partition=3 subIterK=0 */\n'+loads(),1);count+=1
assert count==2
body=body[:a]+''.join(parts)+body[b:];out=w/'kernels/scale-register-prefetch.s';out.write_text(pre+init+body)
out.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),out.read_text().splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(out.relative_to(w)))))
(w/'specs/scale-register-prefetch-lineage.json').write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(out.relative_to(w)),output_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
print('SCALE_PREFETCH_EMITTED')
