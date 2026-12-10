# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Collect reproducible module size and external call-site metrics against mxopt-v4."""
from pathlib import Path
import subprocess as sp, json, re
from functools import lru_cache
W=Path(__file__).resolve().parents[1]; R=W/'checkout'
def git(*args):return sp.check_output(['git',*args],cwd=R,text=True)
pre='projects/hipblaslt/tensilelite/tensilelite/'
changed=git('diff','--name-only','mxopt-v4','HEAD').splitlines()
modules=[p for p in changed if '/Components/Subtile/mxopt/' in p and Path(p).stem not in ('common','__init__')]
commits={s.split(' ',1)[1].split()[1].rstrip(':'):(s.split(' ',1)[0],s.split(' ',1)[1]) for s in git('log','--format=%H %s','0dc576dd..HEAD').splitlines() if s.split(' ',1)[1].startswith('mxopt ') and not s.split(' ',1)[1].startswith(('mxopt common:','mxopt fix:','mxopt results '))}
files=git('ls-tree','-r','--name-only','HEAD',pre).splitlines(); external=[p for p in files if p.endswith('.py')]
@lru_cache(maxsize=None)
def source(tag,path):
 p=sp.run(['git','show',tag+':'+path],cwd=R,text=True,capture_output=True);return p.stdout if p.returncode==0 else ''
def hooks(tag,mod):
 rows=[]
 for path in external:
  if path.endswith('/mxopt/'+mod+'.py'):continue
  lines=source(tag,path).splitlines()
  for n,line in enumerate(lines,1):
   if re.search(r'mxopt\.'+re.escape(mod)+r'\.\w+\(',line):rows.append(dict(file=path,line=n,text=line.strip(),length=len(line)))
 return rows
records=[]
for path in modules:
 mod=Path(path).stem;opt=next(k for k in commits if k.lower().replace('-','_')==mod);sha,subj=commits[opt]
 before=source('mxopt-v4',path);after=source('HEAD',path); hb,ha=hooks('mxopt-v4',mod),hooks('HEAD',mod)
 num=git('diff','--numstat','mxopt-v4','HEAD','--',path).split();added,removed=map(int,num[:2])
 records.append(dict(opt=opt,variant='mt128' if opt!='specialized-epilogue' else None,module=path,squashed_sha=sha,subject=subj,lines_added=added,lines_removed=removed,module_lines_before=len(before.splitlines()),module_lines_after=len(after.splitlines()),module_nonblank_before=sum(bool(s.strip()) for s in before.splitlines()),module_nonblank_after=sum(bool(s.strip()) for s in after.splitlines()),hook_sites=ha,hook_count_before=len(hb),hook_count_after=len(ha),longest_hook_line_before=max([h['length'] for h in hb] or [0]),longest_hook_line_after=max([h['length'] for h in ha] or [0]),used_by=['m25600-n32-k6144'],gate='MxOpts selection; lds_ring_mt128_gate exact gfx950 MT128x32x256 PGR2 PLR1 LSU1 four-wave descriptor M25600,N32,K6144, plus runtime guards. specialized-epilogue only preserves the existing coordinate path for the mt128 specialized-prologue variant.' if opt=='specialized-epilogue' else 'MxOpts selection with the exact lds_ring_mt128_gate configuration; no all-off change.'))
(W/'evidence/hack-metrics.json').write_text(json.dumps(records,indent=2)+'\n')
print('METRICS',len(records))
