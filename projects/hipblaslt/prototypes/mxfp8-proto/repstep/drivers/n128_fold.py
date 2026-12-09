from pathlib import Path
import re,json,copy,hashlib,subprocess as sp,difflib
from native128 import transform
W=Path(__file__).resolve().parents[1];raw=W/'inputs/n128raw';S=W/'inputs/n128chain';sha=lambda s:hashlib.sha256(s.encode()).hexdigest()

def dynamic4(s):
 a=s.index('/* ===== t128 ring hack:');b=s.index('/* ===== end t128 ring hack ===== */',a);q=s[a:b]
 assert '3p2i' in q
 q=q.replace('3p2i','4p3i').replace('101376','135168')
 # Extend entry issue from two to three tiles, each through the same descriptor/mapped atoms.
 a1=q.index('/* prologue tile 1 */');b1=q.index('label_R_PrologueDone:',a1);tile=q[a1:b1]
 q=q[:b1]+'s_cmp_le_u32 s[sgprLoopCounterL], 2\ns_cbranch_scc1 label_R_PrologueDone\n'+tile.replace('prologue tile 1','prologue tile 2')+q[b1:]
 q=q.replace('s_mov_b32 s60, 67584\ns_branch label_R_PrologueDone', 's_mov_b32 s60, 67584\n'+tile.replace('prologue tile 1','prologue tile 2')+'s_branch label_R_PrologueDone')
 q=q.replace('s_sub_u32 s59, s[sgprLoopCounterL], 2','s_sub_u32 s59, s[sgprLoopCounterL], 3')
 q=q.replace('s_cbranch_scc1 label_R_D2\n','s_cbranch_scc1 label_R_D2\ns_cmp_eq_u32 s[sgprLoopCounterL], 3\ns_cbranch_scc1 label_R_D3\n',1)
 q=q.replace('s_branch label_R_D2\n','s_branch label_R_D3\n',1)
 d2=q.index('label_R_D2:');d1=q.index('label_R_D1:',d2);copy=q[d2:d1].replace('label_R_D2:','label_R_D3:',1).replace('vmcnt(10)','vmcnt(20)')
 q=q[:d2]+copy+q[d2:]
 s=s[:a]+q+s[b:]
 # Four stage allocation, preserving all previous resource maxima.
 s=re.sub(r'(\.amdhsa_group_segment_fixed_size )\d+',r'\g<1>135168',s);s=re.sub(r'(\.group_segment_fixed_size:\s+)\d+',r'\g<1>135168',s)
 return s

def unroll(s):
 start=s.index('s_mov_b32 s61, 0\ns_cmp_eq_u32 s[sgprLoopCounterL], 1',s.index('/* ===== t128 ring hack:'));end=s.index('/* ===== earlyk: split-K exchange',start)
 main=s[s.index('label_R_Main:',start)+len('label_R_Main:\n'):s.index('label_R_D3:',start)];main=main[:main.index('s_sub_u32 s59, s59, 1')]
 def drain(n):
  a=s.index('label_R_D'+str(n)+':',start)+len('label_R_D'+str(n)+':\n');b=s.index('label_R_D'+str(n-1)+':',a) if n>1 else end;return s[a:b]
 body=[]
 for t,z in enumerate([main,main,drain(3),drain(2),drain(1)]):
  z=re.sub(r'^s_add_u32 s6[01], s6[01], 33792[^\n]*\ns_cmp_eq_u32 s6[01], 135168\ns_cselect_b32 s6[01], 0, s6[01]\n','',z,flags=re.M)
  z=re.sub(r'\bs61\b',str(t%4*33792),z);z=re.sub(r'\bs60\b',str((t+3)%4*33792),z)
  z=re.sub(r's_add_u32 (s\d+|m0), (\d+), (\d+)',lambda m:f's_mov_b32 {m[1]}, {int(m[2])+int(m[3])}',z)
  body.append(f'/* unbundle2: fixed K tile {t}, exact original refill/scale/MFMA order */\n'+z)
 fast='s_cmp_eq_u32 s[sgprLoopCounterL], 5\ns_cbranch_scc0 label_UNB_Rolled\n'+''.join(body)+'s_branch label_UNB_KDone\nlabel_UNB_Rolled:\n'
 return s[:start]+fast+s[start:end]+'label_UNB_KDone:\n'+s[end:]

r=copy.deepcopy(json.loads((W/'n128chain-manifest.json').read_text())[0]);r.update(id='repstep-128_5120_1152',source_task='n128chain',source_commit='eb147c62',orders=3,sustained_required=False)
descriptions={q['label']:q for q in json.loads((S/'results.json').read_text())['shapes'][0]['rows']}
# Full original direct-path baseline, kept as emitted metadata/fallback template.
base=(raw/'128_5120_1152-m128b_kp.s').read_text();a=base.index('/* ===== m128b specialized fast path');b=base.index('/* ===== end m128b fast path ===== */',a)+len('/* ===== end m128b fast path ===== */');bp=W/'specs/n128-no-fast.s';bp.write_text(base[:a]+base[b:])
changes={};raws={}
for q in r['path_rows']:
 label=q['label']
 if label=='prod':continue
 p=raw/(r['shape']+'-'+label+'.s')
 if not p.exists():p=S/q['kernel_path']
 s=p.read_text();t=s
 if label in ['initm128_lookahead2','initm128_p','initm128_special','initm128_xcd']:t=dynamic4(s)
 if label=='k_loop_unroll4':t=unroll(raws['initm128_xcd'])
 if label in ['direct_epilogue_wave0','m128b_sp','m128b_pss','m128b_kp','entry_fill_only']:
  opts=['--ring','4','--ahead','3']
  if label in ['m128b_pss','m128b_kp','entry_fill_only']:opts+=['--plain']
  if label=='m128b_kp':opts+=['--seq','A0,A1|B0,S0,B1,S1,A2,B2,S2']
  if label=='entry_fill_only':opts+=['--seq','A0,A1|B0,S0,B1,S1,B2,S2,A2,A3,B3,S3']
  dst=W/'results'/('raw-'+label+'.s');sp.run(['python3',str(W/'drivers/spec128.py'),str(bp),str(dst),*opts],check=True,capture_output=True)
  ns=dst.read_text();n0=ns.index('/* ===== m128b specialized fast path');n1=ns.index('/* ===== end m128b fast path ===== */',n0);block=ns[n0:n1]
  a=s.index('/* ===== m128b specialized fast path');b=s.index('/* ===== end m128b fast path ===== */',a)
  # Preserve each row's reduction/store implementation, changing the entry and K schedule only.
  e0=block.index('s_nop 7 // MFMA results -> accvgpr reads');e1=s.index('s_nop 7 // MFMA results -> accvgpr reads',a)
  if label=='direct_epilogue_wave0':
   # The incoming direct entry's scale-distribution subtraction is preserved.
   import sys
   # Convert the emitter's distributed scale copies back to the original wave0 two-row layout.
   setup=s[s.index('// unbundle2: original wave-0 scale layout',a):s.index('/* B0 (activations)',a)]
   i=block.index('/* B0 (activations)');block=block[:i]+setup+block[i:];e0=block.index('s_nop 7 // MFMA results -> accvgpr reads')
   pat=r'/\* S(\d) \(scales, 16 lanes per wave\) -> stage (\d) \*/\ns_mov_b64 exec, 0xffff\ns_add_u32 m0, s96, (\d+)\nbuffer_load_dwordx4 v11, s\[88:91\], 0 offen offset:0 lds\ns_mov_b64 exec, -1\ns_add_u32 s88, s88, 256\ns_addc_u32 s89, s89, 0\n'
   def scale(m):
    t,st,off=map(int,m.groups());return f'/* UNB S{t}: original two operand rows, wave 0 lanes 0-31 */\ns_cmp_eq_u32 s99, 0\ns_cselect_b32 s21, 0xffffffff, 0\ns_mov_b32 exec_lo, s21\ns_mov_b32 exec_hi, 0\ns_mov_b32 m0, {st*33792+32768}\nbuffer_load_dwordx4 v11, s[88:91], 0 offen offset:0 lds\ns_mov_b32 m0, {st*33792+33280}\nbuffer_load_dwordx4 v11, s[68:71], 0 offen offset:0 lds\ns_mov_b64 exec, -1\ns_add_u32 s88, s88, 256\ns_addc_u32 s89, s89, 0\ns_add_u32 s68, s68, 256\ns_addc_u32 s69, s69, 0\n'
   block,n=re.subn(pat,scale,block);assert n==5,(label,n)
   def wait(m):
    n,t=map(int,m.groups());assert n%9==0;younger=n//9
    return f's_cmp_eq_u32 s99, 0\ns_cbranch_scc0 label_UNB_WaitOther{t}\ns_waitcnt vmcnt({younger*10})\ns_branch label_UNB_WaitDone{t}\nlabel_UNB_WaitOther{t}:\ns_waitcnt vmcnt({younger*8})\nlabel_UNB_WaitDone{t}:'
   block,n=re.subn(r's_waitcnt vmcnt\((\d+)\) // K tile (\d) landed \(own loads\)',wait,block);assert n==5
   block=block.replace('s_add_u32 s21, s21, s22 // row w&1','// unbundle2: scales broadcast from row 0/1 by wave 0');e0=block.index('s_nop 7 // MFMA results -> accvgpr reads')
  t=s[:a]+block[:e0]+s[e1:]
  # Stage 3 addresses and scale offsets require four-stage allocation.
  t=re.sub(r'(\.amdhsa_group_segment_fixed_size )\d+',r'\g<1>135184',t);t=re.sub(r'(\.group_segment_fixed_size:\s+)\d+',r'\g<1>135184',t)
 raws[label]=t
 if t!=s:
  t,info=transform(t);changes[label]=info
 else:
  # Existing transformed source bytes, including exact final, are retained.
  t=(S/q['kernel_path']).read_text()
 dest=W/'kernels'/(r['shape']+'-'+label+'.s');dest.write_text(t)
 v=next(v for v in r['variants'] if v['label']==label);parts=v['spec'].split(':');parts[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(parts);v['sha256']=sha(t);v.pop('not_remeasured',None);q['kernel_path']=str(dest.relative_to(W));q['description']=descriptions[label]['description'];q['produced_by']=descriptions[label]['produced_by']
 (W/'diffs'/(dest.stem+'.diff')).write_text(''.join(difflib.unified_diff((S/descriptions[label]['kernel_url'].split('/n128chain/',1)[1]).read_text().splitlines(True),t.splitlines(True),fromfile='eb147c62/'+label,tofile=str(dest.relative_to(W)))))
 if label=='initm128_lookahead2':q['description']='prefetch-lookahead: three K tiles ahead in the retained four-stage LDS ring, with three initial tiles; all later rows retain this distance'
 if label=='entry_fill_only':q['description']='entry-fill: fill all four retained LDS stages at entry, activations/scales before the third weight tile; retained three-tile lookahead'
for q in r['path_rows']:
 if q['label']=='initm128_ring4':q['description']='lds-ring: four LDS stages; later lookahead, unrolled and direct-entry implementations inherit the same depth'
r['path_rows']=[q for q in r['path_rows'] if q['label'] not in ['entry_ring4','m128b_la']];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='old_final';v['spec']=v['spec'].replace(r['final']+'=','old_final=',1);r['variants'].append(v)
p=W/'specs/manifest-n128.json';p.write_text(json.dumps([r],indent=2)+'\n');(W/'specs/n128-changes.json').write_text(json.dumps(changes,indent=2)+'\n');print('N128_FOLDED',len(r['variants']))
