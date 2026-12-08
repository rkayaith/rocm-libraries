# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Map immutable generated baseline hazard patterns to the exact shipped defaults."""
from pathlib import Path
import hashlib, json, os, subprocess, sys
W = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(W / 'patches'))
sys.path.insert(0, str(W / 'asmlab/scripts'))
import hazscan
from lab import unbundle
identities = json.loads((W / 'specs/default-kernel-identity.json').read_text())
generated = [q for q in json.loads((W / 'results/exact-row-hazard-audit.json').read_text()) if q['unchanged_generated']]
def patterns(report):
    for hit in report['hits']:
        for rule, producer in hit['producer'].items():
            yield (rule, producer[1].split()[0], hit['text'].split()[0], producer[2]), hit
shipped = []
examples = {}
for identity in identities:
    meta = identity['metadata']
    cap = W / f"results/cap/hipbmm-{identity['N']}_{identity['K']}_{identity['M']}"
    co = cap / 'co' / Path(meta['code_object']).name
    elf = unbundle(co)
    assert hashlib.sha256(elf.read_bytes()).hexdigest() == identity['elf_sha256']
    os.environ['HZ_SYM'] = meta['name']
    scan = hazscan.scan(elf)
    for signature, hit in patterns(scan):
        examples.setdefault(signature, dict(M=identity['M'], source=identity['source'],
                                           elf_sha256=identity['elf_sha256'], hit=hit))
    shipped.append(dict(M=identity['M'], source=identity['source'], elf_sha256=identity['elf_sha256'], scan=scan))
os.environ.pop('HZ_SYM', None)
additional = W / 'results/additional-shipped-hazard-scans.json'
if additional.exists():
    extra = json.loads(additional.read_text())
    identity = identities[0]
    cap = W / f"results/cap/hipbmm-{identity['N']}_{identity['K']}_{identity['M']}"
    elf = unbundle(cap / 'co' / Path(identity['metadata']['code_object']).name)
    assert hashlib.sha256(elf.read_bytes()).hexdigest() == extra['elf_sha256']
    for row in extra['scans']:
        source = f"kernels/default-pattern-{hashlib.sha256(row['symbol'].encode()).hexdigest()[:12]}.disasm"
        used = False
        for signature, hit in patterns(row['scan']):
            if signature not in examples:
                examples[signature] = dict(symbol=row['symbol'], source=source,
                                           elf_sha256=row['elf_sha256'], hit=hit)
                used = True
        if used:
            flags = hazscan.sym_range(elf, row['symbol'])
            text = subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump', '-d', '--mcpu=gfx950', *flags, str(elf)], text=True)
            (W / source).write_text('// Exact shipped code-object SHA256: ' + row['elf_sha256'] + '\n// Kernel: ' + row['symbol'] + '\n' + text)
mapped = []
missing = []
for row in generated:
    pairs = []
    for signature, hit in patterns(row['scan']):
        if signature not in examples:
            missing.append(dict(M=row['M'], signature=signature, hit=hit))
            continue
        pairs.append(dict(signature=signature, generated_hit=hit, shipped_example=examples[signature]))
    mapped.append(dict(M=row['M'], source=row['source'], source_sha256=row['source_sha256'],
                       mapped_patterns=pairs, hazard_sites=row['scan']['sites']))
(W / 'results/shipped-pattern-equivalence.json').write_text(json.dumps(dict(
    method='same hazard rule, producer opcode, consumer opcode and intervening wait-state distance; exact instruction/register sites retained',
    shipped=shipped, generated=mapped, unmatched=missing), indent=2) + '\n')
assert not missing, [(q['M'], q['signature']) for q in missing]
print('GENERATED_SHIPPED_PATTERNS_VERIFIED', sum(len(q['mapped_patterns']) for q in mapped), flush=True)
