from pathlib import Path
import re,json,copy,hashlib,difflib
W=Path(__file__).resolve().parents[1];S=W/'inputs/finalchk1';sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
# Reuse only the four-small-activation-stage instruction mapper, not its earlier full-stage allocation.
ns={};txt=(W/'drivers/n25600_fold.py').read_text();exec(txt[txt.index('def dtv4('):txt.index('\nr=copy.deepcopy')],globals(),ns);dtv4=ns['dtv4']
def dual(s):
 a=s.index('/* ===== s25600 ring:');b=s.index('/* ===== end s25600 ring ===== */',a);q=s[a:b]
 q=q.replace('N=3 P=2','weights=3x32768 activation_scales=4x16384 P=2')
 q=q.replace('s_mov_b32 s88, 0\n','s_mov_b32 s88, 0\ns_mov_b32 s96, 98304 // four activation/scale stages follow three weight stages\ns_mov_b32 s97, 98304 // activation/scale read stage\n',1)
 # Independent write rings keep the native load atoms and their current spreading slots.
 q=re.sub(r'(^s_add_u32 (s9[1-3]), s\[sgprLocalWriteBaseAddr\w+\], )s88([^\n]*\n)',lambda m:m[1]+'s96'+m[3]+f's_sub_u32 {m[2]}, {m[2]}, 32768 // relocate activation/scale segment\n',q,flags=re.M)
 q=q.replace('s_add_u32 s88, s88, 49152','s_add_u32 s88, s88, 32768').replace('s_cmp_eq_u32 s88, 147456','s_cmp_eq_u32 s88, 98304')
 q=q.replace('s_cselect_b32 s88, 0, s88\n','s_cselect_b32 s88, 0, s88\ns_add_u32 s96, s96, 16384\ns_cmp_eq_u32 s96, 163840\ns_cselect_b32 s96, 98304, s96\n')
 # Operand reads retain their byte/lane mapping; only their ring base differs.
 q=q.replace('v_add_u32 v88, s89, v8','s_sub_u32 s98, s97, 32768 // activation/scale base relative to original lane map\nv_add_u32 v88, s98, v8')
 for v,base in [(89,10),(90,13),(91,16)]:q=q.replace(f'v_add_u32 v{v}, s89, v{base}',f'v_add_u32 v{v}, s98, v{base}')
 q=q.replace('s_add_u32 s89, s89, 49152','s_add_u32 s89, s89, 32768').replace('s_cmp_eq_u32 s89, 147456','s_cmp_eq_u32 s89, 98304')
 q=q.replace('s_cselect_b32 s89, 0, s89\n','s_cselect_b32 s89, 0, s89\ns_add_u32 s97, s97, 16384\ns_cmp_eq_u32 s97, 163840\ns_cselect_b32 s97, 98304, s97\n')
 starts=list(re.finditer(r'/\* unbundle2: constant preshuffled LDS K tile (\d+) \*/',q))
 if starts:
  end=q.index('label_UNB256_Rolled:',starts[-1].end());chunks=[]
  for i,m in enumerate(starts):
   z=q[m.start():(starts[i+1].start() if i+1<len(starts) else end)];t=int(m[1]);old=t%3*49152;weight=t%3*32768;act=65536+t%4*16384
   z=re.sub(r'(^v_add_u32 v8[67], )'+str(old)+r'(, v\d+)',lambda m:m[1]+str(weight)+m[2],z,flags=re.M)
   z=re.sub(r'(^v_add_u32 v(?:8[89]|9[01]), )'+str(old)+r'(, v\d+)',lambda m:m[1]+str(act)+m[2],z,flags=re.M)
   z=re.sub(r'(^s_add_u32 s90, s\[sgprLocalWriteBaseAddrA\], )\d+',lambda m:m[1]+str((t+2)%3*32768),z,flags=re.M)
   z=re.sub(r'(^s_add_u32 s9[1-3], s\[sgprLocalWriteBaseAddr\w+\], )\d+',lambda m:m[1]+str(65536+(t+2)%4*16384),z,flags=re.M)
   chunks.append(z)
  q=q[:starts[0].start()]+''.join(chunks)+q[end:]
 s=s[:a]+q+s[b:]
 s=s.replace('.amdhsa_group_segment_fixed_size 147456','.amdhsa_group_segment_fixed_size 163840');s=re.sub(r'(\.group_segment_fixed_size:\s+)147456',r'\g<1>163840',s)
 return s
r=copy.deepcopy(next(r for r in json.loads((W/'finalchk1-manifest.json').read_text()) if r['M']==25600));r.update(id='repstep-dual-32_6144_25600',source_task='finalchk1',source_commit='b0fea2c2',orders=3,sustained_required=False)
descriptions={q['label']:q for q in next(r for r in json.loads((S/'results.json').read_text())['shapes'] if r['M']==25600)['rows']};audit=[]
for q in r['path_rows']:
 label=q['label'];v=next(v for v in r['variants'] if v['label']==label)
 if label=='prod':v.pop('sha256',None);q['kernel_path']='kernels/'+r['shape']+'-prod.disasm';continue
 p=S/q['kernel_path'];s=p.read_text();t=s
 if label!='n25600_tuned':
  t=dual(t)
  if label=='dtv_only':t=dtv4(t)
 dest=W/'kernels'/(r['shape']+'-'+label+'-dual.s');dest.write_text(t);parts=v['spec'].split(':');parts[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(parts);v['sha256']=sha(t);v.pop('not_remeasured',None);q['kernel_path']=str(dest.relative_to(W));q['description']=descriptions[label]['description'];q['produced_by']=descriptions[label]['produced_by'];q['required_by']=descriptions[label].get('required_by')
 if label=='n25600_ring3':
  q['description']='lds-ring: four activation/scale stages and three weight stages, with two-tile lookahead; independent segment rings fit the 163840-byte MI355X limit'
  q['required_by']=None
 if label=='lds_k_loop_unroll4':q['description']='k-loop-unroll4: twenty-four K tiles with exact waits and constant addresses in the retained independent four-stage activation/scale and three-stage weight rings'
 if label=='dtv_only':q['description']='preshuffle-to-registers: weights in three register buffers; two-tile lookahead and four activation/scale stages retained'
 if label=='n25600_dtv3':q['description']='prefetch-lookahead: weights three K tiles ahead in four register buffers; four activation/scale stages retained'
 (W/'diffs'/(dest.stem+'.diff')).write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='b0fea2c2/'+str(p.relative_to(S)),tofile=str(dest.relative_to(W)))))
 audit.append(dict(label=label,parent_commit='b0fea2c2',parent_sha256=sha(s),sha256=sha(t),changed=s!=t))
r['path_rows']=[q for q in r['path_rows'] if q['label']!='dtv_ring4'];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='old_final';old=W/'kernels'/(r['shape']+'-old_final.s');old.write_bytes((S/'kernels'/(r['shape']+'-'+r['final']+'.s')).read_bytes());v['spec']=v['spec'].replace(r['final']+'=','old_final=',1).replace(v['spec'].split(':')[1],'/workspace/'+str(old.relative_to(W)));v['sha256']=sha(old.read_text());r['variants'].append(v)
(W/'specs/manifest-n25600-dual.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/n25600-dual-lineage.json').write_text(json.dumps(audit,indent=2)+'\n');print('N25600_DUAL',len(r['variants']))
