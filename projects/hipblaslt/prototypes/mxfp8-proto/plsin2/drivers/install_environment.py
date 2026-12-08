# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify copied full-CI bytes and install pinned Python archives in tmpfs."""
from pathlib import Path
import hashlib,json,subprocess,urllib.parse,sys
W=Path('/workspace');P=Path('/opt/rocm');D=Path('/venv/archives')
def sha(p):
 with p.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
expected=json.loads((W/'specs/full-ci-file-manifest.json').read_text())
for n,h in expected['files'].items():assert sha(P/n)==h,n
for n,target in expected['symlinks'].items():assert str((P/n).readlink())==target,(n,target)
assert sorted(str(p) for p in Path('/opt').glob('rocm*'))==['/opt/rocm']
audit=dict(ci_run=46930039836,therock='38faae63e02b7050279a6897528409631a50b700',rocm='10.3.0.dev0',prefix='/opt/rocm',installed_files=len(expected['files']),manifest_sha256=sha(W/'specs/full-ci-file-manifest.json'),libamdhip64_sha256=sha(P/'lib/libamdhip64.so'),libhipblaslt_sha256=sha(P/'lib/libhipblaslt.so'),installation_method='All 297 pinned CI archives downloaded directly, SHA256 verified, flattened with pinned TheRock tools into task-owned executable host tmpfs; every installed file and symlink checked',versions={})
for n,cmd in [('hipcc',[str(P/'bin/hipcc'),'--version']),('clang',[str(P/'llvm/bin/clang'),'--version'])]:
 r=subprocess.run(cmd,text=True,capture_output=True);audit['versions'][n]=dict(returncode=r.returncode,output=r.stdout+r.stderr)
(W/'results/full-ci-install-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
rs=json.loads((W/'specs/python-packages.json').read_text());paths=[]
for r in rs:
 p=D/urllib.parse.unquote(r['url'].rsplit('/',1)[1]);assert sha(p)==r['hashes']['sha256'],p;paths.append(str(p))
for n,h in [('joblib-1.6.0-py3-none-any.whl','3dbbf9f6e4b592a2357b854608e980fe6390d131d7a82f011a377ef2ebef7aba'),('cloudpickle-3.1.3-py3-none-any.whl','1654f4f18e416447210a63c5c25a135d65a292156aa5fa519dfa4baf7726dddb')]:
 p=D/n;assert sha(p)==h,p;paths.append(str(p))
subprocess.run([sys.executable,'-m','pip','install','--no-cache-dir','--no-deps','--no-build-isolation','--no-index','--report','results/exact-python-install.json',*paths],check=True)
subprocess.run([sys.executable,'patches/repoint_rocm_packages.py'],check=True)
root=Path('/env/sources/aiter');hs=json.loads((W/'specs/aiter-source-reference-hashes.json').read_text())
assert all(sha(root/n)==h for n,h in hs.items())
(W/'results/aiter-source-check.json').write_text(json.dumps(dict(revision='78f416704fa989cc9db3765bcdccc10f89e8afb8',checked_files=len(hs),differences=[]),indent=2)+'\n')
print('EXACT_ENV_INSTALLED',flush=True)
