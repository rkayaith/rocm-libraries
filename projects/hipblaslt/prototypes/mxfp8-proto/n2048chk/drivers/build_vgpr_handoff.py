# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,re,hashlib,difflib,os
import hazscan
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/fused-tail.json').read_text())[0];v=next(v for v in r['variants'] if v['label']=='fused_tail');p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();rr=copy.deepcopy(r);rr.update(id='vgpr-handoff',variants=[r['variants'][0],v],path_rows=[],sustained_required=True)
def reads(group):return ''.join(f'v_accvgpr_read_b32 v{52+i}, acc{i}\n' for i in range(group*8,group*8+8))
for mode in ['postcopy','overlap']:
 a=s.index('label_PLSKEEP_Fused_Loop:');b=s.index('label_SkipPreloopGR:',a);body=s[a:b]
 # Only the fused arm changes accumulator banks; the generic arm stays on AGPRs.
 def change(m):
  line=m[0];dest=re.search(r'a\[(\d+):(\d+)\]',line);x,y=map(int,dest.groups());return line.replace(dest[0],f'v[{52+x}:{52+y}]',2)
 body,n=re.subn(r'^v_mfma[^\n]+',change,body,flags=re.M);assert n==24
 body,n=re.subn(r'^v_accvgpr_read_b32 v\d+, acc\d+\n','',body,flags=re.M);assert n==48
 t=s[:a]+body+s[b:];a=t.index('/* K tile 18 */');b=t.index('/* K tile 19 */',a);sec=t[a:b]
 if mode=='postcopy':sec+='/* Terminal C handoff after K18; B18 low-half VGPRs are dead. */\n'+''.join(reads(i) for i in range(6))
 else:
  lines=sec.splitlines(True);out=[];j=0
  for line in lines:
   out.append(line)
   if line.startswith('v_mfma'):
    j+=1
    if j in [18,20,22,24]:out.append('/* Penultimate C handoff into dead B18 low-half VGPRs. */\n'+reads((j-18)//2))
  assert j==24;sec=''.join(out)+reads(4)+reads(5)
 t=t[:a]+sec+t[b:];label='fused_tail_vgpr_'+mode;f=w/'kernels/vgpr-handoff'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t)
 if os.environ.get('SCAN_AS_BUILT'):
  if hazscan.scan(f)['sites']:
   hz=f.with_suffix('.hz.s');hazscan.fix(f,hz);f.write_bytes(hz.read_bytes());hz.unlink();t=f.read_text()
  assert hazscan.scan(f)['sites']==0
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q)
(w/'specs/vgpr-handoff.json').write_text(json.dumps([rr],indent=2)+'\n');print('VGPR_HANDOFF_BUILT')
