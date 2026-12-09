from pathlib import Path
import re,json,copy,hashlib,difflib
W=Path(__file__).resolve().parents[1];S=W/'inputs/finalchk1';sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def ring4(s):
 a=s.index('/* ===== s25600 ring:');b=s.index('/* ===== end s25600 ring ===== */',a);q=s[a:b]
 q=q.replace('N=3 P=2','N=4 P=2').replace('147456','196608')
 starts=list(re.finditer(r'/\* unbundle2: constant preshuffled LDS K tile (\d+) \*/',q))
 if starts:
  end=q.index('label_UNB256_Rolled:',starts[-1].end());chunks=[]
  for i,m in enumerate(starts):
   z=q[m.start():(starts[i+1].start() if i+1<len(starts) else end)];t=int(m[1]);old=t%3*49152;new=t%4*49152;future=(t+2)%4*49152
   z=re.sub(r'(^v_add_u32 v(?:8[6-9]|9[01]), )'+str(old)+r'(, v\d+)',lambda m:m[1]+str(new)+m[2],z,flags=re.M)
   z=re.sub(r'(^s_add_u32 s9[0-3], s\[sgprLocalWriteBaseAddr\w+\], )\d+',lambda m:m[1]+str(future),z,flags=re.M)
   chunks.append(z)
  q=q[:starts[0].start()]+''.join(chunks)+q[end:]
 s=s[:a]+q+s[b:]
 s=s.replace('.amdhsa_group_segment_fixed_size 147456','.amdhsa_group_segment_fixed_size 196608');s=re.sub(r'(\.group_segment_fixed_size:\s+)147456',r'\g<1>196608',s)
 return s

def dtv4(s):
 starts=list(re.finditer(r'/\* DTV iteration (\d+)[^\n]*\*/',s));end=s.index('/* ===== end DTV fast path',starts[-1].start());chunks=[]
 for i,m in enumerate(starts):
  z=s[m.start():(starts[i+1].start() if i+1<len(starts) else end)];t=int(m[1]);old=t%3*16384;new=t%4*16384
  z=re.sub(r'(^v_add_u32 v(?:8[89]|9[01]), )'+str(old)+r'(, v\d+)',lambda m:m[1]+str(new)+m[2],z,flags=re.M)
  def refill(m):
   j=int(m[1]);return '/* DTV tile '+str(j)+': LDS stage '+str(j%4)+', VGPR buffer '+m[2]+' */\n'+''.join('s_add_u32 s'+str(n)+', s'+str(b)+', '+str(j%4*16384)+'\n' for n,b in [(91,95),(92,96),(93,97)])
  z=re.sub(r'/\* DTV tile (\d+): LDS stage \d+, VGPR buffer (\d+) \*/\ns_add_u32 s91, s95, \d+\ns_add_u32 s92, s96, \d+\ns_add_u32 s93, s97, \d+\n',refill,z)
  chunks.append(z)
 return s[:starts[0].start()]+''.join(chunks)+s[end:]

r=copy.deepcopy(next(r for r in json.loads((W/'finalchk1-manifest.json').read_text()) if r['M']==25600));r.update(id='repstep-32_6144_25600',source_task='finalchk1',source_commit='b0fea2c2',orders=3,sustained_required=False)
descriptions={q['label']:q for q in next(r for r in json.loads((S/'results.json').read_text())['shapes'] if r['M']==25600)['rows']};audit=[]
for q in r['path_rows']:
 label=q['label'];v=next(v for v in r['variants'] if v['label']==label)
 if label=='prod':v.pop('sha256',None);q['kernel_path']='kernels/'+r['shape']+'-prod.disasm';p=S/descriptions[label]['kernel_url'].split('/finalchk1/',1)[1];(W/q['kernel_path']).write_bytes(p.read_bytes());continue
 p=S/q['kernel_path'];s=p.read_text();t=s
 if label!='n25600_tuned':
  t=ring4(t)
  if label=='dtv_only':t=dtv4(t)
 dest=W/'kernels'/(r['shape']+'-'+label+'.s');dest.write_text(t);parts=v['spec'].split(':');parts[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(parts);v['sha256']=sha(t);v.pop('not_remeasured',None);q['kernel_path']=str(dest.relative_to(W));q['description']=descriptions[label]['description'];q['produced_by']=descriptions[label]['produced_by']
 if label=='n25600_ring3':q['description']='lds-ring: four LDS stages and two-tile lookahead; preshuffled, unrolled and direct-register descendants retain four stages'
 if label=='lds_k_loop_unroll4':q['description']='k-loop-unroll4: all twenty-four K tiles with exact waits and constant four-stage addresses; two-tile lookahead and original preshuffled LDS weights retained'
 if label=='dtv_only':q['description']='preshuffle-to-registers: weights in three register buffers, retaining two-tile lookahead and the preceding four activation/scale LDS stages'
 if label=='n25600_dtv3':q['description']='prefetch-lookahead: weights three K tiles ahead in four register buffers; the preceding four activation stages retained'
 (W/'diffs'/(dest.stem+'.diff')).write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='b0fea2c2/'+str(p.relative_to(S)),tofile=str(dest.relative_to(W)))))
 audit.append(dict(label=label,parent_commit='b0fea2c2',parent_sha256=sha(s),sha256=sha(t),changed=s!=t))
r['path_rows']=[q for q in r['path_rows'] if q['label']!='dtv_ring4'];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='old_final';old=W/'kernels'/(r['shape']+'-old_final.s');old.write_bytes((S/'kernels'/(r['shape']+'-'+r['final']+'.s')).read_bytes());v['spec']=v['spec'].replace(r['final']+'=','old_final=',1).replace(v['spec'].split(':')[1],'/workspace/'+str(old.relative_to(W)));v['sha256']=sha(old.read_text());r['variants'].append(v)
(W/'specs/manifest-n25600-attempt.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/n25600-lineage.json').write_text(json.dumps(audit,indent=2)+'\n');print('N25600_FOLDED',len(r['variants']))
