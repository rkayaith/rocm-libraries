# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,copy,hashlib,difflib,os
import hazscan
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/fused-tuning.json').read_text())[0];rr=copy.deepcopy(r);rr.update(id='operand-priority',variants=[v for v in r['variants'] if v['label'] in ['prod','epilogue_overlap_fixed','fused_byte_sa']],path_rows=[],sustained_required=True)
def transform(sec):
 ls=sec.splitlines(True);keep=[];blocks=[];i=0
 while i<len(ls):
  line=ls[i];isw=line.startswith('buffer_load') and '// W(' in line;isb=line.startswith('s_add_u32 m0') and i+2<len(ls) and ls[i+1].startswith('s_nop') and ls[i+2].startswith('buffer_load') and '// B(' in ls[i+2]
  if isw or isb:
   n=1 if isw else 3;b=ls[i:i+n];i+=n
   while i<len(ls) and ls[i].startswith(('s_add_u32 s88','s_addc_u32 s89','s_add_u32 s[sgprSrdB]','s_addc_u32 s[sgprSrdB+1]')):b.append(ls[i]);i+=1
   blocks+=b
  else:keep.append(line);i+=1
 return ''.join(keep+blocks)
def priority(s):
 a=s.index('/* K tile 0 */');b=s.index('/* Epilogue argument reads',a);sec=s[a:b];out=[]
 # A cohort is exactly the interval after one MFMA and before the next MFMA/frontier.
 starts=[m.end() for m in re.finditer(r'^v_mfma[^\n]*\n',sec,re.M)];ends=[m.start() for m in re.finditer(r'^v_mfma[^\n]*\n',sec,re.M)][1:]+[len(sec)]
 for x,y in reversed(list(zip(starts,ends))):
  part=sec[x:y];end=next((m.start() for m in re.finditer(r'^/\* K tile|^s_waitcnt|^s_barrier',part,re.M)),len(part));sec=sec[:x]+transform(part[:end])+part[end:]+sec[y:]
 return s[:a]+sec+s[b:]
for n in ['epilogue_overlap_fixed','fused_byte_sa','fused_address_overlap','fused_overlap_pack_byte']:
 v=next(v for v in r['variants'] if v['label']==n);p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();t=priority(s);assert t!=s;label=n+'_operand_priority';f=w/'kernels/operand-priority'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t)
 if os.environ.get('SCAN_AS_BUILT'):
  if hazscan.scan(f)['sites']:
   hz=f.with_suffix('.hz.s');hazscan.fix(f,hz);f.write_bytes(hz.read_bytes());hz.unlink();t=f.read_text()
  assert hazscan.scan(f)['sites']==0
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q)
(w/'specs/operand-priority.json').write_text(json.dumps([rr],indent=2)+'\n');print('OPERAND_PRIORITY_BUILT',len(rr['variants']))
