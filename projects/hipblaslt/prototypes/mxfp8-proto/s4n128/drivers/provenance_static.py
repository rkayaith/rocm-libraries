# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,collections,re,subprocess as sp
w=Path('/workspace');sys.path.insert(0,str(w/'patches'));sys.path.insert(0,str(w/'asmlab/scripts'));import hazscan;from lab import unbundle
expected=json.loads((w/'specs/generator-source-audit.json').read_text());diff=[]
for rel,h in expected['files'].items():
 p=w/'generator'/rel;actual=hashlib.sha256(p.read_bytes()).hexdigest()
 if actual!=h:diff.append(dict(path=rel,parent_sha256=h,sha256=actual))
assert len(diff)==2,diff
(w/'results/generator-source-check.json').write_text(json.dumps(dict(parent=expected['commit'],files=len(expected['files']),differences=diff,check_only_changes=['results/generator-check-lift.diff','results/generator-scheduler-check-lift.diff']),indent=2)+'\n')
refs=json.loads((w/'specs/aiter-source-reference-hashes.json').read_text());bad=[]
for rel,h in refs.items():
 p=Path('/env/sources/aiter')/rel
 if not p.is_file() or hashlib.sha256(p.read_bytes()).hexdigest()!=h:bad.append(rel)
assert not bad,bad
(w/'results/aiter-source-check.json').write_text(json.dumps(dict(commit='78f416704fa989cc9db3765bcdccc10f89e8afb8',files=len(refs),differences=bad),indent=2)+'\n')
# Exact native sources: current default and the two historical tuned/base captures.
r=json.loads((w/'specs/status-manifest.json').read_text())[0];native=[];d=w/'kernels/native';d.mkdir(exist_ok=True)
for v in r['variants']:
 if v['spec'].split('=',1)[1].split(':')[1]!='prod':continue
 cap=Path(v['spec'].split('cap=')[1]) if 'cap=' in v['spec'] else w/'results/cap'/('hipbmm-'+r['shape'])
 dirs=sorted((cap/'caps').iterdir(),key=lambda p:int(p.name));assert len(dirs)==1
 meta=json.loads((dirs[0]/'meta.json').read_text());co=Path(meta['code_object'])
 if not co.exists():co=cap/'co'/co.name
 elf=unbundle(co);flags=hazscan.sym_range(elf,meta['name']);dis=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*flags,str(elf)],text=True)
 out=d/(v['label']+'.disasm');out.write_text('// Exact ELF SHA256: '+hashlib.sha256(elf.read_bytes()).hexdigest()+'\n// Kernel '+meta['name']+'\n'+dis);native.append(dict(label=v['label'],source=str(out.relative_to(w)),elf_sha256=hashlib.sha256(elf.read_bytes()).hexdigest(),source_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),kernel=meta['name'],metadata=meta))
(w/'results/native-source-identities.json').write_text(json.dumps(native,indent=2)+'\n')
counts=[]
for v in r['variants']:
 if not v.get('sha256'):continue
 p=Path(v['spec'].split('=',1)[1].split(':')[1]);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];q=hazscan.scan(p);assert not q['sites'],(p,q['counts'])
 text=p.read_text();hot=text.split('/* ===== m4096n128 fast path:',1)[-1].split('/* ===== end m4096n128 fast path',1)[0] if '/* ===== m4096n128 fast path:' in text else text
 ops=collections.Counter(x.split()[0] for x in hot.splitlines() if x.strip() and re.match(r'^[sv]_|^buffer_|^ds_',x));resources={k:int(re.search(r'\.amdhsa_'+k+r'\s+(\d+)',text).group(1)) for k in ['next_free_vgpr','next_free_sgpr','accum_offset','group_segment_fixed_size']}
 counts.append(dict(label=v['label'],sha256=v['sha256'],hazard_sites=q['sites'],resources=resources,hot_path_instruction_counts=dict(ops),hot_path_barriers=ops['s_barrier'],hot_path_mfma=sum(n for k,n in ops.items() if k.startswith('v_mfma')),hot_path_weight_loads=sum(1 for line in hot.splitlines() if line.startswith('buffer_load_') and 's[88:91]' in line),hot_path_lds_reads=sum(n for k,n in ops.items() if k.startswith('ds_read'))))
(w/'results/static-audit.json').write_text(json.dumps(counts,indent=2)+'\n');print('SOURCE_STATIC_OK',len(refs),len(counts))
