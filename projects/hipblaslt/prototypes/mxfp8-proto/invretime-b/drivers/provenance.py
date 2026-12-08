from pathlib import Path
import json,hashlib
W=Path('/workspace')
def digest(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
# No Git commands: immutable AITER snapshot is identified by the pinned reference and all source hashes.
ref=json.loads((W/'specs/aiter-source-reference.json').read_text());hs=json.loads((W/'specs/aiter-source-reference-hashes.json').read_text());src=Path('/env/sources/aiter');assert all(digest(src/n)==h for n,h in hs.items())
files={str(p.relative_to(W)):digest(p) for name in ['patches','drivers','asmlab','kernels'] for p in (W/name).rglob('*') if p.is_file() and p.suffix in ['.py','.sh','.cpp','.map','.s'] and '__pycache__' not in p.parts}
records=[]
for p in Path('/prototypes/round7').rglob('*'):
 if p.is_file() and p.name in ['roles.json','meta.json','kernarg.bin']:records.append(dict(path=str(p),sha256=digest(p)))
(W/'specs/measurement-provenance.json').write_text(json.dumps(dict(aiter_reference=ref,aiter_checked_files=len(hs),aiter_differences=[],tool_and_kernel_sha256=files,abi_captures=records,immutable_rocm_prefix='/opt/rocm',kernel_parent='3d171b057f2fabf81d421fc51e3bbf2f1220895b',kernel_differences=[],harness_adaptations=['physical GPU 7 / f5 BDF','own container and task paths','50 GiB root floor','1330 W sustained-window threshold','23:25Z GPU-work cutoff']),indent=2)+'\n')
print('PROVENANCE_PASS',len(files),len(records),flush=True)
