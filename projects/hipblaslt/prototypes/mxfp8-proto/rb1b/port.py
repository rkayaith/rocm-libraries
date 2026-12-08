# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,subprocess as sp,difflib,re,shutil
W=Path(__file__).resolve().parent;B=W.parent;U=W/'port-inputs/unbundle' if (W/'port-inputs/unbundle').exists() else B/'unbundle';G=B/'branchgen'
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def charmerge(a,b,c):
 edits=[]
 for side,z in [('branch',a),('patch',c)]:
  for op,i,j,x,y in difflib.SequenceMatcher(None,b,z,autojunk=False).get_opcodes():
   if op!='equal':edits.append((i,j,z[x:y],side))
 edits.sort(key=lambda x:(x[0],x[1]))
 merged=[]
 for e in edits:
  if merged and e[:3]==merged[-1][:3]:continue
  if merged and (e[0]<merged[-1][1] or (e[0]==merged[-1][0] and e[1]==e[0] and merged[-1][1]==e[0])):raise ValueError('overlapping character edits')
  merged.append(e)
 z=b
 for i,j,t,_ in reversed(merged):z=z[:i]+t+z[j:]
 return z
for n in ['kernels','specs','results','evidence','drivers']:(W/n).mkdir(exist_ok=True)
old=json.loads((U/'results.json').read_text())['shapes'];man=json.loads((U/'drivers/smaller-manifest.json').read_text());gen=json.loads((W/'evidence/generation.json').read_text());out=[];ledger=[]
for s in old:
 if s['M'] not in [1152,1792,25600] or s['N']!=32:continue
 m=next(x for x in man if x['M']==s['M']);prev_old=prev_new=None
 for r,v in zip(s['rows'],m['variants']):
  assert r['label']==v['label'];n=r['label'];r['original_kernel_url']=r['kernel_url'];r['original_source_sha256']=r['source_sha256'];r['median_us']=None;r['paired_delta_vs_previous_us']=None
  if n=='prod':continue
  text=(U/r['kernel_path']).read_text();rec=dict(M=s['M'],N=s['N'],K=s['K'],label=n,original_sha256=sha(text),generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',parent_sha256=sha(prev_new) if prev_new else None)
  if 'generated' in r['produced_by']:
   g=next(x for x in gen if x['id']==f'{s["M"]}-{n}');p=W/g['source'];new=p.read_text();shutil.copyfile(W/g['config'],W/'specs'/f'{s["M"]}-{n}-config.json');shutil.copyfile(W/g['state'],W/'specs'/f'{s["M"]}-{n}-state.json');rec.update(config=g['config'],state=g['state'],generated_raw_source=g['source'],settings={'PostLoopStoreInNll':True},branchgen_sha256=sha(new),port='generated')
  else:
   assert prev_old is not None
   if n in ['initm32_p','inits1792_p','initm32_dtv4','m1792_dtv4']:
    # Translate physical operands in newly inserted preshuffle instructions; branch reserves v1:v7 for persistent state.
    ol=prev_old.splitlines(True);nl=text.splitlines(True);translated=[]
    def vrmap(x):
     x=re.sub(r'\bv([1-9][0-9]*)\b',lambda m:'v'+str(int(m[1])+(8 if int(m[1])>=20 else 7)),x)
     x=re.sub(r'v\[(\d+):(\d+)\]',lambda m:'v['+str(int(m[1])+(8 if int(m[1])>=20 else 7))+':'+str(int(m[2])+(8 if int(m[2])>=20 else 7))+']',x)
     return x
    for op,i,j,k,l in difflib.SequenceMatcher(None,ol,nl,autojunk=False).get_opcodes():
     translated.extend(nl[k:l] if op=='equal' else [vrmap(x) for x in nl[k:l]])
    # Do not alter the original-text ledger; this is the explicit port candidate only.
    porttext=''.join(translated)
    if n in ['initm32_dtv4','m1792_dtv4']:
     for fld in ['amdhsa_accum_offset','amdhsa_next_free_vgpr']:
      porttext=re.sub(r'(\.'+fld+r' )(\d+)',lambda m:m[1]+str(int(m[2])+8),porttext)
     porttext=re.sub(r'(\.vgpr_count:\s*)(\d+)',lambda m:m[1]+str(int(m[2])+8),porttext)
   else:porttext=text
   if s['M'] in [1152,1792]:
    porttext=porttext.replace('s[sgprItersPerTile]','s100').replace('s[sgprPersistentWorkGroupIndex]','s101').replace('label_GW_End_1','label_GW_End_3')
   # Three-way port: new parent, old parent, old child. Never resolve a conflict silently.
   a=W/'results/new-parent.s';b=W/'results/old-parent.s';c=W/'results/old-child.s';strip=lambda x:re.sub(r'^s_nop[^\n]*// hazscan:[^\n]*\n','',x,flags=re.M)
   oldport=strip(prev_old)
   if s['M'] in [1152,1792]:oldport=oldport.replace('s[sgprItersPerTile]','s100').replace('s[sgprPersistentWorkGroupIndex]','s101').replace('label_GW_End_1','label_GW_End_3')
   a.write_text(prev_new);b.write_text(oldport);c.write_text(strip(porttext))
   z=sp.run(['diff3','-m',str(a),str(b),str(c)],capture_output=True,text=True);new=z.stdout;rec.update(port='diff3 mechanical port',diff3_returncode=z.returncode)
   if z.returncode:
    pat=r'^<<<<<<<[^\n]*\n(.*?)^\|\|\|\|\|\|\|[^\n]*\n(.*?)^=======\n(.*?)^>>>>>>>[^\n]*\n'
    resolutions=[]
    def resolve(mm):
     aa,bb,cc=mm.groups()
     if n in ['initm32_reduce','inits1792_reduce']:
      if 'Save alpha value' in aa:
       prefix=aa[:aa.index('s_cmp_eq_u32 s[sgprStreamKLocalStart]')]
       # Restore only the two VGPR-cached values used by our reduction. s100/s101 are outside generated live SGPRs.
       prefix+='v_readfirstlane_b32 s100, v1 // port: cached ItersPerTile\nv_readfirstlane_b32 s101, v7 // port: cached mapped persistent rank\n'
       cc=cc[cc.index('// ===== reduce:'):]
       cc=cc.replace('s[sgprItersPerTile]','s100').replace('s[sgprPersistentWorkGroupIndex]','s101')
       resolutions.append('last-arrival reduction: restore VGPR-cached state; preserve branch alpha and store lane preamble');return prefix+cc
      if '// ===== end reduce =====' in cc:
       resolutions.append('last-arrival reduction replaces stock flag polling/fixup');return cc
     if n=='n25600_spro' and '/* lean epilogue */' in bb:
      resolutions.append('direct epilogue removes original guards and their cached-state restore');return cc
     if n=='specialized_stock_reduce' and 'label_UNB_M32Fixed' in bb and not cc.strip():
      resolutions.append('specialized prologue removes generic bridge including its cached-state port');return cc
     if n in ['initm32_dtv4','m1792_dtv4'] and not cc.strip() and 'preshuffle panel' in bb:
      resolutions.append('DTV removes obsolete LDS weight loads using branch operands');return cc
     if n in ['initm32_p','inits1792_p','initm32_dtv4','m1792_dtv4']:
      if 'preshuffle panel' in cc or 'lane16 = laneId' in cc:
       # Conflict includes unchanged old-context operands: map those to the same +7 branch VGPR allocation.
       raw=cc
       # Already translated inserted lines are identified by the original patch diff outside this resolver; normalize using old block matches.
       for line in bb.splitlines(True):
        if line in raw:raw=raw.replace(line,vrmap(line))
       resolutions.append('preshuffle address/load port to branch VGPR allocation');return raw
     if n in ['initm32_xcd','inits1792_xcd'] and ('remap workgroup to XCCs' in bb or 'only remap WGs in the range' in bb):
      resolutions.append('replace stock XCC remap with original standalone grouping using free s75:s79 scratch');return cc
     if re.search(r'^\s*\.(vgpr_count|sgpr_count):',aa):
      resolutions.append('preserve maximum descriptor register count')
      return re.sub(r'(\.\w+_count:\s*)(\d+)',lambda m:m[1]+str(max(int(m[2]),int(re.search(r'_count:\s*(\d+)',cc)[1]))),aa)
     if '.amdhsa_accum_offset' in aa and '.amdhsa_next_free_vgpr' in aa:
      resolutions.append('maximum branch/patch register allocation; keep branch SGPR extent')
      rr=cc
      for field in ['accum_offset','next_free_vgpr','next_free_sgpr']:
       am=re.search(r'amdhsa_'+field+r' (\d+)',aa);cm=re.search(r'amdhsa_'+field+r' (\d+)',cc)
       if am and cm:rr=re.sub(r'(amdhsa_'+field+r' )\d+',lambda m:m[1]+str(max(int(am[1]),int(cm[1]))),rr)
      return rr
     if '.amdhsa_next_free_sgpr' in aa and '.amdhsa_group_segment_fixed_size' in aa:
      resolutions.append('preserve branch SGPR allocation and apply LDS ring allocation');return re.sub(r'(group_segment_fixed_size )\d+',lambda q:q.group(1)+re.search(r'group_segment_fixed_size (\d+)',cc).group(1),aa)
     try:
      rr=charmerge(aa,bb,cc);resolutions.append('non-overlapping character edits within line conflict');return rr
     except ValueError:pass
     raise RuntimeError('unresolved real port '+str(s['M'])+' '+n+'\n'+mm.group(0)[:1000])
    try:new=re.sub(pat,resolve,new,flags=re.M|re.S)
    except RuntimeError as e:
     (W/'results'/f'{s["M"]}-{n}-CONFLICT.s').write_text(new);rec['conflict']=str(e);ledger.append(rec);print(e,flush=True);break
    assert '<<<<<<<' not in new
    rec['resolutions']=resolutions;rec['port']='real port with explicit conflict resolutions'
   if n in ['initm32_reduce','inits1792_reduce']:
    # Port the reduction by exact structural landmarks. The branch adds fused epilogues with similar text; diff3 must not duplicate those into the generic store.
    aa=prev_new.index('s_mov_b32 s15, s[sgprAlpha]');bb=prev_new.index('label_SK_Store:',aa)
    oa=text.index('s_mov_b32 s62, s[sgprAlpha]');ob=text.index('label_SK_Store:',oa)
    custom=strip(text[oa:ob]);custom=custom[custom.index('// ===== reduce:'):]
    custom=custom.replace('s[sgprItersPerTile]','s100').replace('s[sgprPersistentWorkGroupIndex]','s101').replace('label_GW_End_1','label_GW_End_3')
    lane=prev_new[prev_new.index('/* hoisted 16bit dwordx4 store lane math',aa):prev_new.index('s_cmp_eq_u32 s[sgprStreamKLocalStart]',aa)]
    prefix=prev_new[aa:aa+prev_new[aa:].index('s_cmp_eq_u32 s[sgprStreamKLocalStart]')]
    prefix+='v_readfirstlane_b32 s100, v1 // port: cached ItersPerTile\nv_readfirstlane_b32 s101, v7 // port: cached mapped persistent rank\n'
    new=prev_new[:aa]+prefix+custom+prev_new[bb:]
    new=new.replace('label_SK_Store:\n','label_SK_Store:\n'+lane,1)
    new=re.sub(r'(\.amdhsa_next_free_sgpr )\d+',r'\g<1>102',new)
    new=re.sub(r'(\.sgpr_count:\s*)\d+',r'\g<1>102',new)
    rec['structural_port']='replace only generic stock split-K fixup; preserve every fused/default epilogue block and remap generic end label'
  if 'hand' in r['produced_by']:
   # Hand code can use scratch registers beyond the branch parent's smaller allocation; retain both extents.
   for field in ['amdhsa_next_free_sgpr','amdhsa_next_free_vgpr','amdhsa_accum_offset']:
    oldm=re.search(r'\.'+field+r' (\d+)',text);newm=re.search(r'\.'+field+r' (\d+)',new)
    if oldm and newm:new=re.sub(r'(\.'+field+r' )\d+',lambda m:m[1]+str(max(int(oldm[1]),int(newm[1]))),new)
   if s['M'] in [1152,1792]:
    # Early partial stores precede the generic epilogue's cached-state restore.
    if 's_mov_b32 s89, 0' in new and '// port: early ItersPerTile' not in new:
     new=new.replace('s_mov_b32 s89, 0','v_readfirstlane_b32 s100, v1 // port: early ItersPerTile\nv_readfirstlane_b32 s101, v7 // port: early mapped rank\ns_mov_b32 s89, 0',1)
    if n=='fixed_schedule_generic':
     new=new.replace('s_mov_b32 s16, s72 // reuse generic XCD-mapped persistent slot','v_readfirstlane_b32 s16, v7 // port: reuse branch cached XCD-mapped rank')
     new=new.replace('s_mov_b32 s5, s42','v_readfirstlane_b32 s5, v5 // port: cached grid')
   if s['M']==25600 and '/* lean epilogue */' in new and 's[sgprItersPerTile]' in new[new.index('/* lean epilogue */'):]:
    # Restore cached guards at the custom lean-epilogue entry only; retain generated cache handling everywhere else.
    for mark in ['/* lean epilogue */']:
     if mark in new:
      idx=new.index(mark);tail=new[idx:];tail=tail.replace('s[sgprItersPerTile]','s100').replace('s[sgprskGrid]','s101').replace('s[sgprskTiles]','s100')
      tail=tail.replace('s_cmp_eq_u32 s101, s100','v_readfirstlane_b32 s100, v6 // port: cached tiles after ItersPerTile guard\ns_cmp_eq_u32 s101, s100')
      new=new[:idx]+'v_readfirstlane_b32 s100, v1 // port: cached ItersPerTile\nv_readfirstlane_b32 s101, v5 // port: cached grid\n'+tail
      new=re.sub(r'(\.amdhsa_next_free_sgpr )\d+',r'\g<1>102',new)
      break
   rec['resource_reconciliation']='retain maximum old-child and branch register extents; cached-state restores precede custom consumers'
  p=W/'kernels'/f'{s["M"]}-{n}.s';p.write_text(new);d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff((prev_new or '').splitlines(True),new.splitlines(True),fromfile='ported-parent',tofile=p.name)));rec.update(source_sha256=sha(new),source=str(p.relative_to(W)),diff=str(d.relative_to(W)));ledger.append(rec)
  parts=v['spec'].split(':');parts[1]='/workspace/'+str(p.relative_to(W));v['spec']=':'.join(parts);v['sha256']=sha(new);r['source_sha256']=sha(new);r['kernel_path']=str(p.relative_to(W));prev_old=text;prev_new=new
 else:out.append(m);continue
 m['variants']=m['variants'][:1+sum(x['M']==s['M'] and 'source' in x for x in ledger)];m['path_rows']=m['path_rows'][:len(m['variants'])];m['final']=m['variants'][-1]['label'];m['port_stopped']=n;out.append(m)
for row in out:row['id']='rb1b-'+row['shape']
(W/'evidence/ports.json').write_text(json.dumps(ledger,indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(out,indent=2)+'\n');(W/'specs/original-chains.json').write_text(json.dumps([s for s in old if s['M'] in [1152,1792,25600] and s['N']==32],indent=2)+'\n')
print('PORTS',len(ledger),'complete chains',len(out))
