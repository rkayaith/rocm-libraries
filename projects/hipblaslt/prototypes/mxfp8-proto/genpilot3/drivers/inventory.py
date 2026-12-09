from pathlib import Path
import hashlib,json
W=Path('/workspace');root=W/'generator';files={str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted((root/'projects/hipblaslt/tensilelite/tensilelite').rglob('*.py')) if '__pycache__' not in p.parts}
(W/'results/generator-source-inventory.json').write_text(json.dumps(files,indent=2)+'\n');print('SOURCE_INVENTORY',len(files))
