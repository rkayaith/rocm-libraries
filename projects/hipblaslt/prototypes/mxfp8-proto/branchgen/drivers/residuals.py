# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Describe residual changes without weakening identity normalization."""
from pathlib import Path
import json,re,difflib,collections
W=Path(__file__).resolve().parents[1]
exec((W/'drivers/analyze.py').read_text().split('gen=read(')[0])
gen=json.loads((W/'results/classifications.json').read_text());before={r['id']:r for r in json.loads((W/'results/branch-defaults/classifications.json').read_text())}
for r in gen:
 r['previous_classification']=before[r['id']]['classification']
 if not r.get('branch_source'):continue
 a=(W/r['timed_source']).read_text();b=(W/r['branch_source']).read_text();dis=not r['timed_source'].endswith('.s')
 ao=disops(a) if dis else asmops(a);bo=disops((W/r['branch_disasm']).read_text()) if dis else asmops(b)
 # Only for diagnosis: remove explicitly marked, previously applied hazard padding.
 clean=re.sub(r'^\s*s_nop\s+\d+\s*//\s*hazscan[^\n]*\n','',a,flags=re.M);nops=len(asmops(a))-len(asmops(clean)) if not dis else None
 ca=ao if dis else asmops(clean);sm=difflib.SequenceMatcher(None,ca,bo,autojunk=False);edits=[]
 for tag,i,j,k,l in sm.get_opcodes():
  if tag!='equal':edits.append({'kind':tag,'old':ca[i:j],'new':bo[k:l]})
 r['residual_details']={'timed_hazscan_nops':nops,'executable_edit_groups_after_hazscan_removal':len(edits),'examples':edits[:10],'instructions_equal':ao==bo,'instructions_equal_after_hazscan_removal':ca==bo}
 parts=[]
 if nops:parts.append(f'{nops} existing hazscan s_nop instructions absent')
 if edits:
  changes=collections.Counter()
  for e in edits:
   for x in e['old']:changes['removed '+x.split()[0]]+=1
   for x in e['new']:changes['added '+x.split()[0]]+=1
  parts.append('remaining instruction edits: '+', '.join(f'{k}={v}' for k,v in changes.items()))
 elif ao==bo:parts.append('instruction sequence unchanged')
 else:parts.append('no other instruction differences after diagnostic hazscan removal')
 if r.get('name_changed'):parts.append('kernel symbol differs')
 if not dis:
  same=norm(a.replace(r['timed_kernel_name'],'KERNEL'))==norm(b.replace(r['branch_kernel_name'],'KERNEL'))
  r['residual_details']['source_equal_after_symbol_replacement']=same
  if ao==bo and not same:parts.append('assembler directives/labels/macros differ (see exact source diff)')
 # Compact descriptions for table readers; exact groups remain in JSON.
 concise=[]
 if nops:concise.append(f'{nops} timed hazscan s_nop instructions absent')
 replacements=[e for e in edits if e['kind']=='replace']
 if any(any(x.startswith(('s_sub_u32','s_lshl_b32')) for x in e['old']) for e in replacements):concise.append('tail-loop data/scale SRD scratch SGPR operands change')
 if any(any(x.startswith('s_add_i32') for x in e['old']) for e in replacements):concise.append('prologue/kernarg SGPR operands change')
 if any(any(x.startswith(('v_lshr','v_perm','v_mul_lo','ds_read')) for x in e['old']+e['new']) for e in replacements):concise.append('VGPR allocation, scale permutation and LDS/MFMA schedule change')
 if any(any(x.startswith('s_barrier') for x in e['new']) and not e['old'] for e in edits):concise.append('extra lgkmcnt(0) wait/barrier')
 if any(any(x.startswith('buffer_store') for x in e['new']+e['old']) for e in edits):concise.append('StreamK workspace store order/source VGPRs change')
 if edits and not concise:concise.append('instruction operands/order change')
 if not edits:concise.append('instruction sequence unchanged' if ao==bo else 'only marked hazscan padding differs in instruction stream')
 if r.get('name_changed'):concise.append('kernel symbol differs')
 r['difference_summary']='; '.join(concise)+('; resources '+str(r['resource_delta']) if r.get('resource_delta') else '')
(W/'results/classifications.json').write_text(json.dumps(gen,indent=2)+'\n')
shapes=json.loads((W/'results/row-impact.json').read_text());index={r['id']:r for r in gen}
for s in shapes:
 for row in s['rows']:
  if row['generated']:row['generation']=index[row['id']]
(W/'results/row-impact.json').write_text(json.dumps(shapes,indent=2)+'\n')
print('\n'.join(r['id']+': '+r.get('difference_summary','') for r in gen))
