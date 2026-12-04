"""Read-only source/code-object audit; no GPU launch, compilation or artifact copies."""
import hashlib,json,re
from pathlib import Path
W=Path(__file__).resolve().parents[1]
base=W.parent
audit=json.loads((W/'specs/kernel-audit.json').read_text())
out=[]
for e in audit:
    asm=base/e['study']/e['source']; src=asm.read_bytes()
    assert hashlib.sha256(src).hexdigest()==e['sha256'],str(asm)
    tid=re.search(rb'^\s*\.amdgcn_target\s+"([^"]+)"',src,re.M)
    triple=tid.group(1).decode().rsplit('-',1)[0].rstrip('-') if tid else 'amdgcn-amd-amdhsa'
    flags=['-x','assembler','-target',triple,'-mcpu=gfx950']
    has_cov=re.search(rb'^\s*\.amdhsa_code_object_version',src,re.M)
    if not has_cov:flags.append('-mcode-object-version=4')
    key=hashlib.sha256(src+' '.join(flags).encode()).hexdigest()[:16]
    binary=base/e['study']/'results/build'/f'{asm.stem}.{key}.hsaco'
    if not binary.exists():
        candidates=list((base/e['study']).glob(f'**/{asm.stem}.{key}.hsaco'))
        binary=candidates[0] if candidates else binary
    r=dict(e,key=key,binary=str(binary),exists=binary.exists())
    if binary.exists():
        r['binary_sha256']=hashlib.sha256(binary.read_bytes()).hexdigest()
        r['recorded_match']=e['recorded_binaries'].get(binary.name)==r['binary_sha256']
        r['pass_']=r['recorded_match'] or bool(e['verification'])
    else:r['pass_']=False
    out.append(r)
    print('OK' if r['pass_'] else 'MISSING',e['study'],e['source'],key,flush=True)
(W/'results/preflight.json').write_text(json.dumps(out,indent=2)+'\n')
print('AUDIT',sum(r['pass_'] for r in out),'/',len(out),flush=True)
