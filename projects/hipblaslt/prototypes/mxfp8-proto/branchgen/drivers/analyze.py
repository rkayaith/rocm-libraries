# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,difflib,hashlib,collections,subprocess as sp
W=Path(__file__).resolve().parents[1];read=lambda p:json.loads(p.read_text())
def uncomment(s):return re.sub(r'/\*.*?\*/|//[^\n]*','',s,flags=re.S)
def norm(s):return re.sub(r'\s+','',uncomment(s))
def lines(s):return [re.sub(r'\s+',' ',x.strip()) for x in uncomment(s).splitlines() if x.strip()]
def asmops(s):return [x for x in lines(s) if re.match(r'^[sv]_[a-z]|^(?:buffer|global|flat|ds|tbuffer|scratch)_',x)]
def disops(s):
 out=[]
 for x in s.splitlines():
  m=re.match(r'^\s+([a-z][a-z0-9_]*\s*.*?)\s*//\s*([a-fA-F0-9]+):',x)
  if m:
   t=m[1];t=re.sub(r'0x[0-9a-f]+ <[^>]+>','<branch>',t);out.append(re.sub(r'\s+',' ',t.strip()))
 return out

def counts(ops):return dict(collections.Counter(x.split()[0] for x in ops))
def resources(s):return {k:int(v) for k,v in re.findall(r'^\s*\.amdhsa_(next_free_vgpr|next_free_sgpr|group_segment_fixed_size|accum_offset)\s+(\d+)',s,re.M)}
def diffwrite(a,b,path):
 path.parent.mkdir(exist_ok=True,parents=True);path.write_text(''.join(difflib.unified_diff(a.splitlines(True),b.splitlines(True),fromfile='timed-parent',tofile='branch-parent',n=3)))
gen=read(W/'results/generation.json');shapes=read(W/'specs/chain-inventory.json');indexed={r['id']:r for r in gen}
for r in gen:
 a=(W/r['timed_source']).read_text();r['timed_sha256_actual']=hashlib.sha256(a.encode()).hexdigest()
 if not r.get('valid') or r.get('writer_error'):
  r['classification']='branch rejects config';r['difference_summary']=r.get('diagnostic','').strip();continue
 b=(W/r['branch_source']).read_text();r['resource_delta']={k:[resources(a).get(k),resources(b).get(k)] for k in set(resources(a))|set(resources(b)) if k in resources(a) and resources(a).get(k)!=resources(b).get(k)}
 r['name_changed']=r['timed_kernel_name']!=r['branch_kernel_name'];old=asmops(a) if r['timed_source'].endswith('.s') else disops(a);new=asmops(b) if r['timed_source'].endswith('.s') else disops((W/r['branch_disasm']).read_text());r['instruction_counts']=[len(old),len(new)];r['opcode_counts_before']=counts(old);r['opcode_counts_after']=counts(new)
 if r['timed_source'].endswith('.s'):
  r['classification']='byte-identical' if a==b else 'identical after comment-whitespace normalization' if norm(a)==norm(b) else 'differs'
  r['diff']=f'results/diffs/{r["id"]}.diff';diffwrite(a,b,W/r['diff'])
 else:
  r['classification']='differs' if old!=new else 'byte-identical instruction stream (disassembly only)';r['diff']=f'results/diffs/{r["id"]}.diff';diffwrite('\n'.join(old)+'\n','\n'.join(new)+'\n',W/r['diff'])
 changed=[]
 for p,label in [('s_load','kernarg/prologue'),('s_wait','wait scheduling'),('ds_read','LDS reads'),('v_mfma','MFMA'),('buffer_load','VMEM loads'),('buffer_store','stores'),('v_lshr','scale/address shifts')]:
  x=sum(v for k,v in counts(old).items() if k.startswith(p));y=sum(v for k,v in counts(new).items() if k.startswith(p))
  if x!=y:changed.append(f'{label} {x}→{y}')
 r['difference_summary']='; '.join(([f'instructions {len(old)}→{len(new)}'] if old!=new else ['instruction sequence unchanged'])+changed+([f'resources {r["resource_delta"]}'] if r['resource_delta'] else [])+(['symbol/parameter name changes'] if r['name_changed'] else []))
 r['generated_parent_needs_real_port']=r['classification']=='differs' and old!=new
(W/'results/classifications.json').write_text(json.dumps(gen,indent=2)+'\n')
# Per-row analysis keeps immediate parent and nearest generated ancestor separate.
change_cache={}
for s in shapes:
 ancestor=None;prev=None
 for row in s['rows']:
  row['actual_timed_sha256']=hashlib.sha256((W/row['timed_source']).read_bytes()).hexdigest()
  if row['generated']:
   r=indexed[row['id']];row['generation']=r;row['classification']=r['classification'];row['patch_impact']='No patch on this row';ancestor=r;prev=row;continue
  row['generated_ancestor_id']=ancestor['id'] if ancestor else None;row['immediate_parent_id']=prev['id'] if prev else None;row['immediate_parent_sha256']=prev['actual_timed_sha256'] if prev else None
  row['classification']='hand-written loop' if 'hand-written' in row['produced_by'] else 'hand-patched assembly'
  a=(W/prev['timed_source']).read_text();b=(W/row['timed_source']).read_text();row['patch_diff']=f'results/patches/{row["id"]}.diff';diffwrite(a,b,W/row['patch_diff'])
  if ancestor['classification'] in ['byte-identical','identical after comment-whitespace normalization','byte-identical instruction stream (disassembly only)']:
   row['patch_impact']='applies unchanged';row['impact_reason']='Generated ancestor is unchanged; retain the existing intervening patch chain.'
  elif ancestor['classification']=='branch rejects config':
   row['patch_impact']='needs a real port';row['impact_reason']='Branch emits no parent for MT64x48; preserve the hand-written loop as a real port from a supported tile or change the generator guard/layout.'
  elif 'hand-written' in row['produced_by']:
   row['patch_impact']='needs a real port';row['impact_reason']='Independent loop emitter replaces the generated loop/ABI and needs explicit register, scale and scheduling reconciliation with the changed ancestor.'
  else:
   # Identify whether edited instructions themselves overlap the generated-parent changes.
   old=(W/ancestor['timed_source']).read_text();new=(W/ancestor['branch_source']).read_text();oldops=asmops(old) if ancestor['timed_source'].endswith('.s') else disops(old);newops=asmops(new)
   if ancestor['id'] not in change_cache:
    sm=difflib.SequenceMatcher(None,oldops,newops,autojunk=False);changed=set()
    for tag,i,j,k,l in sm.get_opcodes():
     if tag!='equal':changed.update(oldops[i:j])
    change_cache[ancestor['id']]=changed
   changed=change_cache[ancestor['id']]
   pa,pb=asmops(a),asmops(b);removed=[]
   for tag,i,j,k,l in difflib.SequenceMatcher(None,pa,pb,autojunk=False).get_opcodes():
    if tag!='equal':removed.extend(pa[i:j])
   overlaps=sorted(set(removed)&changed);row['modified_instruction_overlap_count']=len(overlaps);row['overlap_examples']=overlaps[:8]
   modifier_only=any(x in row.get('description','').lower() for x in ['output-store-hint','output-store hint','nt output stores','cache hint'])
   row['patch_impact']='needs a mechanical port' if modifier_only or (not overlaps and not ancestor.get('resource_delta')) else 'needs a real port';row['impact_reason']=(f'{len(overlaps)} edited instruction texts also change in generated parent; resource/ABI changes={ancestor.get("resource_delta",{})}. ' if overlaps or ancestor.get('resource_delta') else 'Edited instruction texts do not overlap generated-parent changes; relocate patch contexts and symbol names, then validate. ')+('Store cache modifiers can be relocated mechanically without changing operand dataflow; upstream real ports remain prerequisites. ' if modifier_only else '')+'This is a static assessment; no patch was applied or ported.'
  prev=row
(W/'results/row-impact.json').write_text(json.dumps(shapes,indent=2)+'\n')
print('classifications',dict(collections.Counter(r['classification'] for r in gen)))
print('patches',dict(collections.Counter(r['patch_impact'] for s in shapes for r in s['rows'] if not r['generated'])))
