"""Final one-tile distance control, retaining three LDS stages and scale panels."""
from pathlib import Path
import copy,json,re,hashlib,difflib
W=Path(__file__).resolve().parents[1];r=copy.deepcopy(json.loads((W/'specs/manifest-n128.json').read_text())[0]);v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('/* ===== m128c');b=s.index('s_nop 7 // MFMA results -> accvgpr reads',a);q=s[a:b];blocks=[]
for tile in [2,3]:
 for op in ['A','B']:
  reg='81' if op=='A' else '85';m=re.search(r'/\* '+op+str(tile)+r' \([^\n]*\n.*?s_addc_u32 s'+reg+r', s'+reg+r', 0\n',q,re.S);assert m,(tile,op)
  block=''.join(l for l in m[0].splitlines(True) if not l.startswith('v_mfma'));residual=''.join(l for l in m[0].splitlines(True) if l.startswith('v_mfma'));q=q[:m.start()]+residual+q[m.end():];blocks.append(((tile-1)*8+(0 if op=='A' else 2),block))
mf=list(re.finditer(r'^v_mfma[^\n]*\n',q,re.M));assert len(mf)==32
for i,block in sorted(blocks,reverse=True):q=q[:mf[i].end()]+block+q[mf[i].end():]
n=0;current=None;last={};mfcount=0;out=[]
for l in q.splitlines(True):
 m=re.search(r'/\* ([AB])(\d+) \(',l)
 if m:current=m[1],int(m[2])
 if l.startswith('/* P:'):current=None
 if l.startswith('buffer_load'):
  n+=1
  if current:last[current]=n
 m=re.search(r's_waitcnt vmcnt\((\d+)\) // (K tile (\d+) landed|native next-half availability)',l)
 if m:
  tile=int(m[3]) if m[3] else mfcount//8+1;count=n-max(last['A',tile],last['B',tile]);l=l.replace('vmcnt('+m[1]+')','vmcnt('+str(count)+')')
 if l.startswith('v_mfma'):mfcount+=1
 out.append(l)
t=s[:a]+''.join(out)+s[b:];dest=W/'kernels/128_5120_1152-no_native_lookahead.s';dest.write_text(t)
(W/'diffs/128_5120_1152-no_native_lookahead.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile='eafad7f0/final',tofile='final-one-ahead')))
r['id']='repstep-native-look-removal-128_5120_1152';r['path_rows']=[q for q in r['path_rows'] if q['label'] in ['prod',r['final']]];r['variants']=[next(v for v in r['variants'] if v['label']=='prod'),v];nv=copy.deepcopy(v);nv['label']='no_native_lookahead';parts=nv['spec'].split(':');parts[0]=parts[0].replace(r['final']+'=',nv['label']+'=',1);parts[1]='/workspace/'+str(dest.relative_to(W));nv['spec']=':'.join(parts);nv['sha256']=hashlib.sha256(dest.read_bytes()).hexdigest();r['variants'].append(nv)
(W/'specs/manifest-removal-native128.json').write_text(json.dumps([r],indent=2)+'\n');print('ONE_AHEAD_CONTROL_BUILT')
