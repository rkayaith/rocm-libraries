"""Trap source-domain fallback and compare preserved paths with the frozen sources."""
from pathlib import Path
import json,sys,os,re,hashlib
manifest_path=sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json';rows=json.loads((Path(__file__).resolve().parents[1]/manifest_path).read_text());sys.argv=['batch','specs/empty.json'];import batch
W=batch.W;diags=[]
for r in rows:
 specs=[];pairs=[];audit=[]
 for v in r['variants']:
  specs+=['--v',v['spec']]
  if v['label'] in ['prod','previous_final','final_without_copy_issue_order']:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
  frozen=W/'inputs'/p.name
  if not frozen.exists():continue
  z=v['spec'].split(':');z[0]='frozen_'+v['label']+'='+z[0].split('=')[1];z[1]='/workspace/'+str(frozen.relative_to(W));specs+=['--v',':'.join(z)];pairs.append(v['label']+'=frozen_'+v['label'])
  if 'native current half0 operands' in s:
   # Only guarded optimized-domain entries are trapped. Original parent
   # loop exits and generated reduction routes remain valid consumers.
   n=s.count('label_SKKOriginalRing:')+s.count('label_SP_Generic:')
   if not n:continue
   ds=s.replace('label_SKKOriginalRing:\n','label_SKKOriginalRing:\ns_trap 2 // splitkkeep native domain proof\n').replace('label_SP_Generic:\n','label_SP_Generic:\ns_trap 2 // splitkkeep native domain proof\n');dp=W/'kernels'/(r['shape']+'-proof_'+v['label']+'.s');dp.write_text(ds);z=v['spec'].split(':');z[0]='proof_'+v['label']+'='+z[0].split('=')[1];z[1]='/workspace/'+str(dp.relative_to(W));specs+=['--v',':'.join(z)];pairs.append('proof_'+v['label']+'='+v['label']);audit.append(dict(label=v['label'],source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),diagnostic_sha256=hashlib.sha256(dp.read_bytes()).hexdigest(),trap_sites=n))
 cap='results/cap/hipbmm-'+r['shape'];out='results/validation/'+r['shape']+'-active-bitwise.json';env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_REPEAT=20,RT_STRESS=300,RT_BUS=batch.BUS,RT_BITWISE_BASE=','.join(pairs));before=batch.wait_idle();ret,ss=batch.invoke(['python','patches/rt.py','check',cap,'--out',out,*specs],env,out.replace('.json','.log'));after=batch.wait_idle();assert ret==0,('active proof',r['shape'])
 d=json.loads((W/out).read_text());assert all(x['ok'] and x['deterministic'] and x['stress_mismatches']==0 for x in d['check'].values());assert all(d['check'][p.split('=')[0]]['bitwise_equal_frozen'] for p in pairs)
 foreign={};vmax=0
 for s in [before,*ss,after]:
  for p in s['procs']:
   if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(x)-min(x) for x in foreign.values()] or [0]);assert vmax==0 and growth==0
 (W/out.replace('.json','-proof.json')).write_text(json.dumps(dict(pass_=True,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,diagnostics=audit,bitwise_pairs=pairs),indent=2)+'\n');print('ACTIVE_BITWISE_PASS',r['shape'],len(pairs),flush=True)
