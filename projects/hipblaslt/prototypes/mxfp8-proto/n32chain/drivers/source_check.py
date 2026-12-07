# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import hashlib,json
W=Path('/workspace');C=W;hashes=json.loads((C/'specs/aiter-source-reference-hashes.json').read_text());root=Path('/env/sources/aiter')
changed=[n for n,h in hashes.items() if not (root/n).is_file() or hashlib.file_digest((root/n).open('rb'),'sha256').hexdigest()!=h];assert not changed,changed
r=dict(aiter_reference=json.loads((C/'specs/aiter-source-reference.json').read_text()),checked_files=len(hashes),current_changed_files=changed,reference_manifest_sha256=hashlib.sha256((C/'specs/aiter-source-reference-hashes.json').read_bytes()).hexdigest(),rocm_libraries_revision='e20e1a01de21200e6f926f13deddd8243dcd2d6c',therock_revision='38faae63e02b7050279a6897528409631a50b700',full_install_audit=json.loads((W/'results/full-ci-install-audit.json').read_text()))
(W/'specs/environment-source-audit.json').write_text(json.dumps(r,indent=2)+'\n');print('SOURCE_CHECK_PASS',flush=True)
