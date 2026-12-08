# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,re,hashlib,difflib,subprocess as sp
w=Path('/workspace');sys.path.insert(0,'patches');import hazscan
D=w/'kernels/quarter/generated';p=D/'quarter-lean.s';alias=p.with_suffix('.betapad.s');alias.write_text(p.read_text().replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0'));base=D/'quarter-lean-fixed.s';f=hazscan.fix(alias,base);assert f['remaining']==0
alpha=D/'quarter-alpha.s';sp.run([sys.executable,'patches/generated_source_patch.py',str(base),str(alpha),'--alpha-one'],check=True)
lin=[]
def emit(name,parent,t,description):
 q=D/(name+'.s');q.write_text(t);fixed=D/(name+'-fixed.s');f=hazscan.fix(q,fixed);assert f['remaining']==0;scan=hazscan.scan(fixed);scan['vmcnt_ordering_hits']=hazscan.vmscan(fixed);assert not scan['sites'] and not scan['vmcnt_ordering_hits']
 df=fixed.with_suffix('.parent.diff');df.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),fixed.read_text().splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(fixed.relative_to(w)))));lin.append(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(fixed.relative_to(w)),output_sha256=hashlib.sha256(fixed.read_bytes()).hexdigest(),description=description,diff=str(df.relative_to(w)),hazards=scan));return fixed
lin.append(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(base.relative_to(w)),output_sha256=hashlib.sha256(base.read_bytes()).hexdigest(),description='Pinned generator four-wave MT128x128x128 lean output; allocated beta-pad alias and hazard padding.'))
lin.append(dict(parent=str(base.relative_to(w)),parent_sha256=hashlib.sha256(base.read_bytes()).hexdigest(),output=str(alpha.relative_to(w)),output_sha256=hashlib.sha256(alpha.read_bytes()).hexdigest(),description='Alpha=1 specialization'))
def regs(l):
 out=set()
 for a,b,c in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',l):out.update(range(int(a),int(b)+1) if a else [int(c)])
 return out
def partial(t):
 a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');ls=t[a:b].splitlines();init=t[t.index('label_SubtilePreloopWaitDone:'):a];q=[regs(l.split(',')[0]) for l in init.splitlines() if l.startswith('ds_read')];assert len(q)==8
 out=[]
 for l in ls:
  if l.startswith('s_waitcnt') and 'lgkmcnt(' in l:continue
  if l.startswith('s_barrier') and q:out.append('s_waitcnt lgkmcnt(0) // all old reads before barrier');q=[]
  if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
  if l.startswith('v_mfma_scale'):
   hit=[j for j,s in enumerate(q) if s&regs(l.split('//')[0])]
   if hit:
    n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // only this MFMA operands');q=q[len(q)-n:] if n else []
  out.append(l)
 assert len(q)==8
 return t[:a]+'\n'.join(out)+'\n'+t[b:]
t=alpha.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');chunk=t[a:b].splitlines();j=next(i for i,l in enumerate(chunk) if l.startswith('ds_read_b32'));k=next(i for i in range(j,len(chunk)) if chunk[i].startswith('s_waitcnt'));i=next(i for i,l in enumerate(chunk) if l.startswith('ds_read'));chunk[i:k]=chunk[j:k]+chunk[i:j]
p1=emit('quarter-partial',alpha,partial(t[:a]+'\n'.join(chunk)+'\n'+t[b:]),'Scales first; dependency-derived partial LDS waits; preserve full drain before barriers.')
t=p1.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');ls=t[a:b].splitlines()
for cp in range(2):
 lo=ls.index(f'/* MAINLOOP_C{cp} start */');hi=ls.index(f'/* MAINLOOP_C{cp} end */');chunk=ls[lo:hi+1];extra=[l for l in chunk if l.startswith('ds_read_b128') and re.search(r'v\[(48|52):',l)];assert len(extra)==2
 chunk=[l for l in chunk if l not in extra];idx=next(i for i,l in enumerate(chunk) if l.startswith('v_mfma_scale'));chunk[idx:idx]=extra;bars=[i for i,l in enumerate(chunk) if l.startswith('s_barrier')];assert len(bars)==3
 chunk=[l for i,l in enumerate(chunk) if i not in bars[:2] and not ('s_waitcnt' in l and 'lgkmcnt(' in l)];idx=next(i for i,l in enumerate(chunk) if l.startswith('buffer_load'));chunk[idx:idx]=['s_waitcnt lgkmcnt(0)','s_barrier // single reuse barrier'];ls[lo:hi+1]=chunk
p2=emit('quarter-coalesced',p1,partial(t[:a]+'\n'.join(ls)+'\n'+t[b:]),'Capture A3 before first overwrite; merge two reuse barriers.')
rows=json.loads((w/'specs/manifest.json').read_text());r=rows[0];r.update(id='s4eight-quarter',variants=[v for v in r['variants'] if v['label'] in ['prod','four_final']],path_rows=[])
for label,pth in [('quarter_lean',base),('quarter_alpha',alpha),('quarter_partial',p1),('quarter_coalesced',p2)]:
 r['variants'].append(dict(label=label,spec=f'{label}=plain:{pth}:12800:8196:block=256,info0=0,nosk=1,sk=25600/8192/6144/128/128/128/0',sha256=hashlib.sha256(pth.read_bytes()).hexdigest()));r['path_rows'].append(dict(label=label,description=label,produced_by='generated (TensileLite)' if label=='quarter_lean' else 'hand-patched assembly'))
r['final']='four_final';(w/'specs/quarter-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/quarter-lineage.json').write_text(json.dumps(lin,indent=2)+'\n');print('QUARTER_PREPARED')
