"""Package this study's sources and evidence without raw captures or built ELF files."""
from pathlib import Path
import argparse,shutil,json,hashlib
p=argparse.ArgumentParser();p.add_argument('prefix');p.add_argument('folder');p.add_argument('kernel_dir');p.add_argument('capture_shape');a=p.parse_args();W=Path(__file__).resolve().parents[1];D=W/'deliveries'/a.folder;assert (D/'RESULTS.md').exists()
files=[]
def copy(src,relative):
 dst=D/relative;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(src,dst);files.append(dict(path=str(relative),bytes=dst.stat().st_size,sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
for src in (W/'kernels'/a.kernel_dir).rglob('*'):
 if src.is_file() and src.suffix in ['.s','.json']:copy(src,Path('kernels')/src.relative_to(W/'kernels'/a.kernel_dir))
for src in (W/'specs').glob(a.prefix+'*'):
 if src.is_file() and src.suffix=='.json':copy(src,Path('specs')/src.name)
for base in ['results','results/validation']:
 for src in (W/base).glob(a.prefix+'*'):
  if src.is_file() and src.suffix in ['.json','.jsonl','.log']:copy(src,Path(base)/src.name)
for src in (W/'results/cap'/('hipbmm-'+a.capture_shape)).rglob('*.json'):copy(src,Path('capture')/src.relative_to(W/'results/cap'/('hipbmm-'+a.capture_shape)))
for src in [W/'results/generator-python-install.json',W/'specs/largen-default-solution.json',W/'specs/python-packages.json',W/'specs/source-provenance.json']:
 if src.exists():copy(src,Path('provenance')/src.name)
if a.prefix=='largen1':
 for pattern in ['largen-generator*.log','largen-preparation.log','largen-library-summary.json']:
  for src in (W/'results').glob(pattern):copy(src,Path('results')/src.name)
if (W/'results/largen-gpu-static.json').exists():copy(W/'results/largen-gpu-static.json',Path('provenance/largen-gpu-static.json'))
for src in D.iterdir():
 if src.is_file() and src.name!='artifact-manifest.json':files.append(dict(path=src.name,bytes=src.stat().st_size,sha256=hashlib.sha256(src.read_bytes()).hexdigest()))
(D/'artifact-manifest.json').write_text(json.dumps(files,indent=2)+'\n');print('CURATED',a.folder,len(files),sum(f['bytes'] for f in files),flush=True)
