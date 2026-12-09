# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Remove measured unnecessary steps from descendants, retaining paired controls."""
import re,json
from pathlib import Path
W=Path(__file__).resolve().parents[1]
def decisions(shape):
 p=W/'specs/rebuild-decisions.json'
 return json.loads(p.read_text()).get(shape,{}) if p.exists() else {}
def source(s,shape,label):
 d=decisions(shape);flags={}
 for row,q in d.items():
  if label!=row and not (row=='stores' and shape=='32_1280_4096' and label in ['onewave_store_hint','preshuffle_lds','no_entry_register_weights','lookahead_only','entry_window','partial_lds_wait']):flags.update(q.get('flags',{}))
 if label=='partial_lds_wait':flags['lgp']='1'
 if not flags:return s
 a=re.search(r'/\* ===== (?:s5120|m4096n128) fast path:',s)
 if not a:return s
 b=s.index('/* ===== end ',a.start());f=s[a.start():b]
 for k,value in flags.items():f=re.sub(r'(?<= )'+k+r'=[^ ]*',k+'='+str(value),f,count=1)
 if flags.get('a1')=='0':
  # Inherited MIArchVgpr remains. Undo only immediate-zero initialization;
  # native re-emission discards the old hand wait placements.
  first={}
  for m in re.finditer(r'^v_mfma[^\n]+',f,re.M):
   parts=m[0].split(', ');dest=parts[0].split()[-1]
   if dest not in first:first[dest]=(m,parts)
  init=[]
  for dest,(m,parts) in reversed(list(first.items())):
   if parts[3]=='0':
    parts[3]=dest;f=f[:m.start()]+', '.join(parts)+f[m.end():]
    z=re.fullmatch(r'v\[(\d+):(\d+)\]',dest);assert z
    init.extend(f'v_mov_b32 v{j}, 0 // retained parent accumulator zero initialization\n' for j in range(int(z[1]),int(z[2])+1))
  if init:
   mark='s_waitcnt lgkmcnt(0) // kernargs\n';assert mark in f;f=f.replace(mark,mark+''.join(init),1)
 return s[:a.start()]+f+s[b:]
def manifest(rows):
 p=W/'specs/removed-rows.json';removed=json.loads(p.read_text())
 for r in rows:
  d=decisions(r['shape']);r['path_rows']=[q for q in r['path_rows'] if q['label'] not in d]
  for v in r['variants']:
   if v['label'] not in d:continue
   old=v['label'];q=d[old];v['audit_control']=True;v['removed_label']=old
   if not q.get('retain_label'):
    v['label']='removed_'+old+'_control';v['spec']=v['spec'].replace(old+'=',v['label']+'=',1)
   removed.append(dict(shape=r['shape'],label=old,before_label=q['before_label'],reason=q['reason']))
 p.write_text(json.dumps(list({(q['shape'],q['label']):q for q in removed}.values()),indent=2)+'\n')
 return rows
