# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Fix owned hazardous rows from immutable historical bytes; shipped baselines are exempt."""
import difflib, hashlib, importlib.util, json, os, shutil, tempfile
from pathlib import Path

W = Path('/workspace')
tool = Path('/prototypes/round7/hazsweep/patches/hazscan.py')
tool_sha = hashlib.sha256(tool.read_bytes()).hexdigest()
assert tool_sha == '83048511e6784b7523989fad667b4f2bd7a2f164104eed7558ed4d0c397124db', tool_sha
tmp = W / 'results/haz-tmp'
tmp.mkdir(parents=True, exist_ok=True)
os.environ['TMPDIR'] = str(tmp)
tempfile.tempdir = str(tmp)
spec = importlib.util.spec_from_file_location('hazscan', tool)
hz = importlib.util.module_from_spec(spec)
spec.loader.exec_module(hz)
jobs = json.loads((W / 'specs/manifest.json').read_text())
ledger_path = Path('/prototypes/round7/r512fix/results/static-required.json')
ledger = json.loads(ledger_path.read_text())
by_hash = {s['sha256']: s for s in ledger['scans'] if s.get('symbol') is None}
fixed = {}
for j in jobs:
    for v in j['variants']:
        if v['source'] == 'prod':
            continue
        original = v.get('original_assembly', v['assembly'])
        path = Path(original)
        sha = hashlib.sha256(path.read_bytes()).hexdigest()
        assert sha == v['source_sha256'], (original, sha)
        entry = by_hash[sha]
        v['as_shipped_baseline'] = (j['src'] == 'big16k' and v['label'] == 'tw8') or (j['id'] == 'n2048b-original-chain' and v['label'] in ('base', 'A1w8'))
        v['static_sites_before'] = entry['sites']
        v['static_rules_before'] = entry['counts']
        v['ledger_sha256'] = sha
        if not v['static_sites_before'] or v['as_shipped_baseline']:
            v['static_sites_after'] = v['static_sites_before']
            continue
        if original not in fixed:
            free = shutil.disk_usage('/').free
            print('DISK_HAZFIX', free, original, flush=True)
            assert free >= 100 * 2**30, 'PAUSE_DISK below 100 GiB'
            dest = W / 'fixed' / j['src'] / (path.stem + '-' + sha[:12] + '.s')
            dest.parent.mkdir(parents=True, exist_ok=True)
            result = hz.fix(path, dest)
            after = hz.scan(dest)
            assert result['remaining'] == after['sites'] == 0, (original, result, after['counts'])
            assert after['pk_f32_invalid_opsel'] == 0
            fsha = hashlib.sha256(dest.read_bytes()).hexdigest()
            delta = W / 'patches/hazard-diffs' / (sha[:12] + '.patch')
            delta.parent.mkdir(parents=True, exist_ok=True)
            delta.write_text(''.join(difflib.unified_diff(path.read_text().splitlines(keepends=True), dest.read_text().splitlines(keepends=True),
                                                        fromfile=original, tofile=str(dest))))
            fixed[original] = dict(original=original, original_sha256=sha, fixed=str(dest), fixed_sha256=fsha,
                                   sites_before=v['static_sites_before'], sites_after=after['sites'],
                                   fix=result, scanner_sha256=tool_sha, rescan_counts=after['counts'])
            print('FIXED', original, v['static_sites_before'], '->', after['sites'], fsha, flush=True)
        f = fixed[original]
        v['original_assembly'] = original
        v['unfixed_spec'] = v.get('unfixed_spec', v['spec'])
        v['spec'] = v['unfixed_spec'].replace(original, f['fixed'])
        v['assembly'] = f['fixed']
        v['actual_sha256'] = f['fixed_sha256']
        v['fixed_sha256'] = f['fixed_sha256']
        v['static_sites_after'] = 0
        v['hazard_fixed'] = True
for j in jobs:
    safe = {v['label'] for v in j['variants'] if not v.get('static_sites_before') or v.get('as_shipped_baseline')}
    safe.update(f.split('=')[0] for f in j['fly'])
    safe.update(('prod', 'flydsl'))
    for old in j['old']:
        old['timing'] = {k: v for k, v in old['timing'].items() if k in safe}
(W / 'specs/manifest.json').write_text(json.dumps(jobs, indent=2) + '\n')
(W / 'specs/hazard-fixes.json').write_text(json.dumps(list(fixed.values()), indent=2) + '\n')
print('ALL_FIXED', len(fixed), flush=True)
