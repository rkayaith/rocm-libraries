from pathlib import Path
import shutil,json
W=Path(__file__).resolve().parents[1];R=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/invretime-b'
assert (W/'results.json').is_file()
allowed={'.json','.jsonl','.md','.py','.sh','.cpp','.s','.map','.sha256','.log'}
exclude={'casefix-source-provenance.json','install.log','first-three-manifest.json'}
for folder in ['specs','results','drivers','patches','asmlab']:
 for p in (W/folder).rglob('*'):
  if not p.is_file() or p.suffix not in allowed or p.name in exclude or any(k in p.parts for k in ['__pycache__','cache','cap']):continue
  if folder=='patches' and p.name not in {'env.sh','capture.sh','capture.py','fixture.py','rt.py','launch_bridge.py','relayout.py','sustained.py','hazscan.py','repoint_rocm_packages.py','smoke_torch.py','smoke_aiter.py'}:continue
  if folder=='results' and p.name.endswith('-attempt1.log'):continue
  d=R/p.relative_to(W);d.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,d)
for name in ['RESULTS.md','results.json','STATUS.md','prepare.py']:
 shutil.copyfile(W/name,R/name)
(R/'README.md').write_text('# MI355X investigated-family remeasurement\n\nRESULTS.md summarizes all 16 assigned family rows; results.json preserves every candidate/control result, paired delta and empirical noise. The exact 65 assembly sources remain identical to the frozen casefix manifest, and the original family/control associations are retained. The activation-lookahead prose discrepancy is recorded explicitly.\n\nThe pinned CI image and read-only /opt/rocm prefix are from mi355prep/ENV_READY.md. Each task uses its own container, workspace, Python environment, JIT cache, prototypes and fresh captures. Historical ABI captures are copied into the task-owned read-only prototypes mount; their textual metadata and archive checksum are recorded, while capture binaries/tensors and installed packages are excluded. drivers/setup.sh creates the owned GPU 7 environment from those immutable shared resources. drivers/static.py repeats the source/hazard audit, drivers/batch.py specs/investigated-manifest.json performs idle-gated validation and paired measurements, and drivers/summarize.py accepts complete gated sets only.\n')
files=[p for p in R.rglob('*') if p.is_file()];assert not any(p.suffix in {'.so','.bin','.pt','.hsaco','.o','.gz','.whl'} for p in files)
print('CURATED',len(files),'files',sum(p.stat().st_size for p in files),'bytes')
