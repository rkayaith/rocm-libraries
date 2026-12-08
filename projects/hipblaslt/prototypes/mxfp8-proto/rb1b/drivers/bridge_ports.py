# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,hashlib,difflib
W=Path(__file__).resolve().parents[1]
manifest=json.loads((W/'specs/manifest.json').read_text());ledger=[]
for r in manifest:
 prev=None
 for v in r['variants']:
  if not v.get('sha256'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();original=s;notes=[]
  base=int(re.search(r'\.amdhsa_accum_offset (\d+)',s)[1]);used=base
  if '/* ===== pipeline hack:' in s or '/* ===== s25600 ring:' in s:
   old=W/'intermediate-plsin0/kernels'/p.name;os=old.read_text()
   pat=r'/\* ===== '+('s25600 ring:.*?' if r['M']==25600 else 'pipeline hack:.*?')+r'/\* ===== end '+('s25600 ring' if r['M']==25600 else 'pipeline hack')+r' ===== \*/'
   m=re.search(pat,os,re.S);assert m,p
   ns=re.search(pat,s,re.S);assert ns,p
   bodymax=max([int(x) for x in re.findall(r'\bv(\d+)',m[0])]+[int(x) for x in re.findall(r'v\[\d+:(\d+)\]',m[0])]);cache=bodymax+1;tmp=32 if r['M']==25600 else bodymax-18
   assert cache+6<=255
   # Snapshot all branch live-in address registers before any destination overwrites v1:v7.
   enter='// rb1b: branch-default cache/address compatibility bridge\n'
   enter+='s_mov_b32 s[sgprPostLoopFusedStore], 0 // rb1b: custom loop does not execute fused NLL store\n'
   if 's56 offen' in m[0]:enter+='s_mul_i32 s56, 16, s[sgprStrideA0I] // rb1b: original ring 16-row A soffset\n'
   enter+=''.join(f'v_mov_b32 v{cache+i-1}, v{i}\n' for i in range(1,8))
   enter+=''.join(f'v_mov_b32 v{tmp+i-1}, v{i+7}\n' for i in range(1,20))
   enter+=''.join(f'v_mov_b32 v{i}, v{tmp+i-1}\n' for i in range(1,20))
   leave='// rb1b: restore branch cache/address layout after original-layout loop\n'
   leave+=''.join(f'v_mov_b32 v{tmp+i-1}, v{i}\n' for i in range(1,20))
   leave+=''.join(f'v_mov_b32 v{i+7}, v{tmp+i-1}\n' for i in range(1,20))
   leave+=''.join(f'v_mov_b32 v{i}, v{cache+i-1}\n' for i in range(1,8))
   body=m[0]
   if r['M']==25600 and 'compact weight scales:' in body:
    body=re.sub(r'\bs(73|74|80|81|82|83)\b',lambda q:'s'+str({73:100,74:101,80:76,81:77,82:78,83:79}[int(q[1])]),body)
    body=body.replace('s[80:83]','s[76:79]')
    notes.append('Compact scale-panel SRD s80:s83 collided with branch MXSB; moved it to retired MXSA s76:s79. Wave/panel scratch s73/s74 overlapped branch B SRD s72:s75; moved to s100/s101.')
   if r['M']==25600 and '/* lean epilogue */' in body:
    body=body.replace('s_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]',f'v_readfirstlane_b32 s100, v{cache} // rb1b: cached iters across custom ring\ns_cmp_eq_u32 s[sgprStreamKLocalEnd], s100')
    body=body.replace('s_cmp_eq_u32 s[sgprskGrid], s[sgprskTiles]',f'v_readfirstlane_b32 s100, v{cache+5} // rb1b: cached tiles\nv_readfirstlane_b32 s101, v{cache+4} // rb1b: cached grid\ns_cmp_eq_u32 s101, s100')
    notes.append('Lean-epilogue guards read cached persistent values from bridge holders rather than undefined original SGPR aliases or loop-clobbered v1:v7.')
   s=s[:ns.start()]+enter+body+s[ns.end():]
   assert s.count('label_SkipToEnd:\n')==1
   s=s.replace('label_SkipToEnd:\n','label_SkipToEnd:\n'+leave)
   if r['M']==25600 and '/* lean epilogue */' in body:
    s=re.sub(r'(\.amdhsa_next_free_sgpr )\d+',r'\g<1>102',s);s=re.sub(r'(\.sgpr_count:\s*)\d+',r'\g<1>102',s)
   used=cache+7;notes.append('Bridge snapshots use dead v32:v50 on M25600 so the live early-weight address v232 and preloaded v96:v191 survive.' if r['M']==25600 else 'Bridge snapshots use loop-dead temporaries.')
   notes.append('Original validated ring/DTV body retained with explicit branch-cache and physical address-register entry/exit bridge; symbols and generated surrounding code remain on PLSIN1 parent.')
  if 's_branch label_FP_Join // FP: join at PRELOOP' in s:
   op=(W/'intermediate-plsin0/kernels'/p.name).read_text();fp_pat=r'/\* ===== prologue hack:.*?s_branch label_FP_Join[^\n]*\n';fm=re.search(fp_pat,op,re.S);nm=re.search(fp_pat,s,re.S);assert fm and nm
   s=s[:nm.start()]+fm[0]+s[nm.end():]
   # The optimized prologue constructs the original register layout and skips the generated cache setup.
   fp='// rb1b: optimized prologue enters branch-default PRELOOP ABI\n'
   fp+=''.join(f'v_mov_b32 v{120+i-1}, v{i}\n' for i in range(1,20))
   for i,reg in enumerate([38,39,40,41,42,43,72],1):fp+=f'v_mov_b32 v{i}, s{reg}\n'
   fp+=''.join(f'v_mov_b32 v{i+7}, v{120+i-1}\n' for i in range(1,20))
   fp+='s_mov_b64 s[40:41], s[12:13]\ns_mov_b64 s[42:43], s[14:15]\n'
   fp+='s_mov_b64 s[72:73], s[76:77]\ns_mov_b64 s[74:75], s[78:79]\n'
   fp+='s_mov_b64 s[76:77], s[80:81]\ns_mov_b64 s[78:79], s[82:83]\n'
   fp+='s_mov_b64 s[80:81], s[84:85]\ns_mov_b64 s[82:83], s[86:87]\n'
   fp+='s_mov_b32 s12, s11\ns_mov_b32 s11, s10\ns_mov_b32 s10, 0\ns_mul_i32 s13, 16, s[sgprStrideA0I] // rb1b: branch A 16-row soffset\n'
   if v['label'] in ['initm32_fast','inits1792_fast']:fp+='s_mul_i32 s14, 16, s[sgprStrideB1J] // rb1b: branch B 16-row soffset\n'
   fp+=''.join(f'.set {name}, {reg}\n' for name,reg in [('sgprNumWorkGroups0',11),('sgprNumWorkGroups1',12),('sgprSrdA',40),('sgprSrdB',72),('sgprSrdMXSA',76),('sgprSrdMXSB',80)])
   s=s.replace('s_branch label_FP_Join // FP: join at PRELOOP',fp+'s_branch label_FP_Join // FP: join at PRELOOP',1)
   notes.append('Optimized prologue bypasses branch cache initialization and leaves old SRD/VGPR layout. Added explicit branch PRELOOP cache/address/SRD bridge on fast path only.')
  if r['M']==25600 and 's_branch label_FlyEntry' in s:
   bridge='// rb1b: specialized prologue constructs original SRDs, hand loop uses branch SRD aliases\n'
   bridge+='s_mov_b64 s[72:73], s[76:77]\ns_mov_b64 s[74:75], s[78:79]\ns_mov_b64 s[80:81], s[84:85]\ns_mov_b64 s[82:83], s[86:87]\n'
   bridge+=''.join(f'v_mov_b32 v{cache+i}, s{38+i} // rb1b: specialized prologue initializes persistent guard cache\n' for i in range(6))
   bridge+=f'v_mov_b32 v{cache+6}, s2 // rb1b: specialized mapped tile\n'
   bridge+='s_mov_b32 s10, 0 // rb1b: no generated fused NLL store on direct hand path\n'
   s=s.replace('s_branch label_FlyEntry',bridge+'s_branch label_FlyEntry',1)
   notes.append('Specialized prologue skips generic PRELOOP; moved its original B and MXSB SRDs to branch s72:s75 and s80:s83 before entering the validated original-address hand body.')
  if v['label']=='fixed_schedule_generic':
   restore=''.join(f'v_readfirstlane_b32 s{38+i}, v{i+1} // rb1b: specialized wrapper restores persistent scalar ABI\n' for i in range(6))
   s=s.replace('label_FP_Join:\n','label_FP_Join:\n'+restore,1)
   notes.append('Specialized fixed-schedule wrapper requires original scalar s38:s43 guards and reduction ABI; restore all six cached persistent values before argument marshalling. Branch SRDs had overwritten s40:s43.')
  if '// ===== tail: early split-K' in s:
   # Avoid the branch generic bias SRD s88:s91, preserve state across generic epilogue setup.
   def remap(m):return re.sub(r'\bs(89|90|91)\b',lambda q:'s'+str(int(q[1])+7),m[0])
   s=re.sub(r'// ===== tail: early split-K.*?// ===== end tail early =====',remap,s,flags=re.S)
   s=re.sub(r'// ===== tail: late split-K.*?// ===== end tail late =====',remap,s,flags=re.S)
   if 'label_TE_PLSys:' in s:
    # Early parallel preloads must survive the branch lane preamble and bias setup.
    def panels(m):
     t=re.sub(r'\bv([2-7][0-9]|8[0-3])\b',lambda q:'v'+str(int(q[1])+172),m[0])
     return re.sub(r'v\[(\d+):(\d+)\]',lambda q:'v['+str(int(q[1])+172)+':'+str(int(q[2])+172)+']' if 20<=int(q[1]) and int(q[2])<=83 else q[0],t)
    s=re.sub(r'// ===== tail: early split-K.*?// ===== end tail early =====',panels,s,flags=re.S)
    s=re.sub(r'// ===== tail: late split-K.*?// ===== end tail late =====',panels,s,flags=re.S)
    used=128;notes.append('PLSIN1 lane preamble clobbered early preload v24:v25. Relocated all partial panels v20:v83 to v192:v255 across generic setup; state saved at v128:v130.')
   save=''.join(f'v_mov_b32 v{used+i}, s{96+i} // rb1b: early state survives epilogue setup\n' for i in range(3))
   restore=''.join(f'v_readfirstlane_b32 s{96+i}, v{used+i} // rb1b: early state outside bias SRD\n' for i in range(3))
   s=s.replace('label_TE_Skip:\n','label_TE_Skip:\n'+save,1)
   marker=re.search(r'// ===== tail: late split-K[^\n]*\n',s);assert marker
   s=s[:marker.end()]+restore+s[marker.end():]
   s=s.replace('s_mov_b32 s62, s[sgprAlpha]                        // GW_End restores alpha from s62','s_mov_b32 s15, s[sgprAlpha] // rb1b: branch GW_End alpha save')
   used=256 if 'label_TE_PLSys:' in s else used+3;notes.append('Early state s89:s91 collided with PLSIN1 bias SRD s88:s91. Remapped to s96:s98 and saved across generic setup in unused VGPRs; not-last alpha now matches branch s15 restore.')
  if used>base:
   acc=max(base,(used+7)//8*8);assert acc<=256;total=acc+int(re.search(r'\.amdhsa_next_free_vgpr (\d+)',s)[1])-base
   s=re.sub(r'(\.amdhsa_accum_offset )\d+',lambda m:m[1]+str(acc),s)
   s=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',lambda m:m[1]+str(total),s)
   s=re.sub(r'(\.vgpr_count:\s*)\d+',lambda m:m[1]+str(total),s)
  q=p.with_name(p.stem+'-port.s');q.write_text(s);v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(q.relative_to(W)));v['sha256']=hashlib.sha256(s.encode()).hexdigest()
  dp=q.with_suffix('.diff');dp.write_text(''.join(difflib.unified_diff((prev or '').splitlines(True),s.splitlines(True),fromfile='ported-parent',tofile=q.name)))
  ledger.append(dict(M=r['M'],N=r['N'],K=r['K'],label=v['label'],source=str(q.relative_to(W)),source_sha256=v['sha256'],parent_sha256=hashlib.sha256(prev.encode()).hexdigest() if prev else None,diff=str(dp.relative_to(W)),corrections=notes,settings={'PostLoopStoreInNll':True}));prev=s
(W/'evidence/bridge-ports.json').write_text(json.dumps(ledger,indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
