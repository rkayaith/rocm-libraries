"""Rebuild the N128 chain after removing four-stage ring and extra lookahead rows."""
from pathlib import Path
import re,json,copy,hashlib,difflib,shutil
from native128 import transform
W=Path(__file__).resolve().parents[1];S=W/'inputs/n128chain';V=W/'inputs/repstep-v1';V.mkdir(exist_ok=True)
mp=W/'specs/manifest-n128.json'
if not (V/'manifest-n128.json').exists():
 shutil.copy2(mp,V/'manifest-n128.json')
 for q in json.loads(mp.read_text())[0]['path_rows']:
  if q['label']!='prod':p=V/q['kernel_path'];p.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(W/q['kernel_path'],p)
r=copy.deepcopy(json.loads((V/'manifest-n128.json').read_text())[0]);r['id']='repstep-pruned-128_5120_1152'
def smaller(s):
 a=s.index('/* ===== m128');b=s.index('s_nop 7 // MFMA results -> accvgpr reads',a);q=s[a:b]
 tiles=len(re.findall(r'^v_mfma',q,re.M))//8;assert tiles in [4,5]
 blocks=[]
 for tile in range(3,tiles):
  for op in ['A','B']:
   reg='81' if op=='A' else '85';pat=r'/\* '+op+str(tile)+r' \([^\n]*\n.*?s_addc_u32 s'+reg+r', s'+reg+r', 0\n'
   m=re.search(pat,q,re.S);assert m,(tile,op);block=m[0];residual=''.join(l for l in block.splitlines(True) if l.startswith('v_mfma'));block=''.join(l for l in block.splitlines(True) if not l.startswith('v_mfma'));q=q[:m.start()]+residual+q[m.end():]
   old=(tile%4)*33792;new=(tile%3)*33792
   block=re.sub(r'(s_add_u32 m0, s5[89], )(\d+)',lambda m:m[1]+str(int(m[2])-old+new),block)
   block=block.replace('stage '+str(tile%4),'stage '+str(tile%3));blocks.append(((tile-2)*8+(0 if op=='A' else 2),block))
 mf=list(re.finditer(r'^v_mfma[^\n]*\n',q,re.M));assert len(mf)==tiles*8
 for i,block in sorted(blocks,reverse=True):q=q[:mf[i].end()]+block+q[mf[i].end():]
 # Remove address registers for stage 3; retarget every mapped read by its actual K tile.
 q=re.sub(r'^v_add_u32 v11[2-5], 101376, v[2479]\n','',q,flags=re.M)
 n=0;current=None;last={};mfcount=0;out=[]
 for l in q.splitlines(True):
  m=re.search(r'/\* ([AB])(\d+) \(',l)
  if m:current=(m[1],int(m[2]))
  if l.startswith('/* P:'):current=None
  if l.startswith('buffer_load'):
   n+=1
   if current:last[current]=n
  m=re.search(r's_waitcnt vmcnt\((\d+)\) // (K tile (\d+) landed|native next-half availability)',l)
  if m:
   tile=int(m[3]) if m[3] else mfcount//8+1
   count=n-max(last[('A',tile)],last[('B',tile)])
   l=l.replace('vmcnt('+m[1]+')','vmcnt('+str(count)+')')
  if l.startswith('ds_read_b128'):
   tile=mfcount//8+(1 if mfcount%8>=5 else 0)
   l=re.sub(r', v1(?:0[0-9]|1[0-5]) offset:',lambda m:', v'+str(100+tile%3*4+(int(m[0].split('v')[1].split()[0])%4))+ ' offset:',l)
  if l.startswith('v_mfma'):mfcount+=1
  out.append(l)
 q=re.sub(r'\b(135168|136192|137216|137728|139264|140288)\b',lambda m:str(int(m[1])-33792),''.join(out))
 s=s[:a]+q+s[b:];s=s.replace('140304','106512');return s
for q in r['path_rows']:
 label=q['label']
 if label=='prod' or label in ['initm128_tuned','initm128_base','initm128_ring4','initm128_lookahead2']:continue
 before=(V/q['kernel_path']).read_text()
 if label in ['initm128_reduce','initm128_parallel','initm128_fast','initm128_lean','initm128_arrival','initm128_early']:
  raw=(W/'inputs/n128raw'/(r['shape']+'-'+label+'.s')).read_text()
  template=(W/'inputs/n128raw/128_5120_1152-initm128_lookahead2.s').read_text()
  a=raw.index('/* ===== t128 ring hack:');b=raw.index('/* ===== earlyk:',a) if label=='initm128_early' else raw.index('/* ===== end t128 ring hack',a)
  ta=template.index('/* ===== t128 ring hack:');tb=template.index('/* ===== earlyk:',ta)
  raw=raw[:a]+template[ta:tb]+('' if label=='initm128_early' else 's_branch label_SkipToEnd\n')+raw[b:];raw=raw.replace('135168','101376')
  t,_=transform(raw)
 elif label in ['initm128_p','initm128_special','initm128_xcd','k_loop_unroll4','direct_epilogue_wave0','m128b_sp','m128b_pss','m128b_kp','entry_fill_only']:
  t=(S/q['kernel_path']).read_text()
 else:t=smaller(before)
 dest=W/'kernels'/(r['shape']+'-'+label+'-pruned.s');dest.write_text(t)
 v=next(v for v in r['variants'] if v['label']==label);v['spec']=v['spec'].replace(v['spec'].split(':')[1],'/workspace/'+str(dest.relative_to(W)));v['sha256']=hashlib.sha256(dest.read_bytes()).hexdigest();q['kernel_path']=str(dest.relative_to(W))
 if label=='entry_fill_only':q['description']='entry-fill: activation/scale-first fill of the three LDS stages after two early weight requests; two-tile lookahead retained'
 (W/'diffs'/(dest.stem+'.diff')).write_text(''.join(difflib.unified_diff(before.splitlines(True),t.splitlines(True),fromfile='2e597a54/'+label,tofile=str(dest.relative_to(W)))))
r['path_rows']=[q for q in r['path_rows'] if q['label'] not in ['initm128_ring4','initm128_lookahead2']]
labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='old_final';p=W/'kernels/128_5120_1152-old_before_removal.s';p.write_bytes((V/'kernels/128_5120_1152-m128c_pq.s').read_bytes());v['spec']=v['spec'].replace(r['final']+'=','old_final=',1).replace(v['spec'].split(':')[1],'/workspace/'+str(p.relative_to(W)));v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();r['variants'].append(v)
mp.write_text(json.dumps([r],indent=2)+'\n');print('N128_PRUNED',len(r['path_rows']))
