# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,copy,hashlib,difflib,os
import hazscan
w=Path(__file__).resolve().parents[1];f=json.loads((w/'specs/fused-tuning.json').read_text())[0];p=json.loads((w/'specs/operand-priority.json').read_text())[0];bases=[next(v for v in f['variants'] if v['label']=='fused_overlap_pack'),next(v for v in p['variants'] if v['label']=='fused_overlap_pack_byte_operand_priority')];rr=copy.deepcopy(f);rr.update(id='memory-tuning',variants=[f['variants'][0],*bases],path_rows=[],sustained_required=True)
def trim(s):
 a=s.index('v_and_b32 v193, 63, v0',s.index('// W(1) kh1 i1 h1'));b=s.index('v_and_b32 v197, 63, v0',a);sec=s[a:b];x=sec.index('v_lshlrev_b32 v219, 8, v193');sec=sec[:x]+'''/* Closed-form XOR swizzle: p^q, then flip the row-block bits. */
v_lshlrev_b32 v219, 8, v193
v_xor_b32 v218, v193, v194
v_lshlrev_b32 v218, 4, v218
v_add_u32 v200, v218, v219
v_xor_b32 v201, 64, v200
v_xor_b32 v202, 128, v200
v_xor_b32 v203, 192, v200
v_add_u32 v204, 49152, v200
v_add_u32 v205, 49152, v201
v_add_u32 v206, 49152, v202
v_add_u32 v207, 49152, v203
''';s=s[:a]+sec+s[b:];a=s.index('/* PRELOOP start */');b=s.index('/* K tile 0 */',a);sec=s[a:b]
 sec,n=re.subn(r'^v_add_u32 v(?:198|20[89]|21[012]),[^\n]*\n','',sec,flags=re.M)
 # Restore the last live SA base address (and optional byte address additions).
 # Only eliminate the known old-panel definitions by exact old block instead.
 s0=s[a:b];old='s_mul_i32 s96, s93, 5120\nv_add_u32 v198, 98304, v197\nv_add_u32 v198, s96, v198\n';assert old in s0;s0=s0.replace(old,'')
 s0,n=re.subn(r'^v_add_u32 v(?:20[89]|21[012]), (?:\d+|s96), v(?:197|20[89]|21[012])[^\n]*\n','',s0,flags=re.M);assert n==10,n
 s0=s0.replace('s_lshl_b32 s95, s93, 10                           // scale LDS-DMA wave base\n','');return s[:a]+s0+s[b:]
for v in bases:
 par=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/par).read_text()
 for mode in ['w_nt','b_nt','prologue_trim','trim_w_nt']:
  t=trim(s) if mode.startswith('trim') or mode=='prologue_trim' else s
  if mode.endswith('w_nt') or mode=='b_nt':
   role='W' if mode.endswith('w_nt') else 'B';a=t.index('/* PRELOOP start */');b=t.index('/* Epilogue argument reads',a);sec=t[a:b]
   hint=' sc1 nt'
   sec,n=re.subn(r'^(buffer_load[^\n]+?)(\s+// '+role+r'\(\d+\)[^\n]*)$',lambda m:(m[1]+hint if role=='W' else m[1].replace(' lds',hint+' lds'))+m[2],sec,flags=re.M);assert n>100,(role,n);t=t[:a]+sec+t[b:]
  label=v['label']+'_'+mode;dst=w/'kernels/memory-tuning'/f'{label}.s';dst.parent.mkdir(exist_ok=True);dst.write_text(t)
  if os.environ.get('SCAN_AS_BUILT'):
   if hazscan.scan(dst)['sites']:
    hz=dst.with_suffix('.hz.s');hazscan.fix(dst,hz);dst.write_bytes(hz.read_bytes());hz.unlink();t=dst.read_text()
   assert hazscan.scan(dst)['sites']==0
  dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=par,tofile=str(dst.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(par,str(dst.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=par,parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q)
(w/'specs/memory-tuning.json').write_text(json.dumps([rr],indent=2)+'\n');print('MEMORY_TUNING_BUILT',len(rr['variants']))
