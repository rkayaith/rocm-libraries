# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only native emission, compilation and byte-identity checks for corrected chains."""
from pathlib import Path
import copy, difflib, hashlib, json, os, subprocess as sp, sys, time

W = Path(__file__).resolve().parents[1]
os.environ['GENOVERHEAD_FASTPATH'] = '0'
ROOT = Path(os.environ.get('GENFOLD_GENERATOR_ROOT', str(W / 'checkout')))
ROCM = Path(os.environ.get('GENFOLD_CPU_ROCM', str(W.parent / 'casefix/environment/rocm-ci'))).resolve()
sys.path.insert(0, str(ROOT / 'projects/hipblaslt/tensilelite'))
sys.path.append(str(W / 'cpu-deps'))
sys.path.append(str(ROCM / 'share/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution, ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig, IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
from tensilelite.Common.GlobalParameters import defaultSolution

isa = IsaVersion(9, 5, 0)
assembler = Assembler(ROCM / 'llvm/bin/clang', '4')
caps = makeIsaInfoMap([isa], str(ROCM / 'llvm/bin/clang++'))


def sha(data):
    return hashlib.sha256(data).hexdigest()


def build(flags, plsin, updates, config, n):
    c = copy.deepcopy(config)
    c.update(Mxfp8GenDescriptorM=4096, Mxfp8GenDescriptorN=n,
             MaxOccupancy=40, StaggerU=0, InnerUnroll=1, PostLoopStoreInNll=plsin)
    c.update(copy.deepcopy(updates))
    c.update(matrixInstructionToMIParameters(c['MatrixInstruction'], isa, 64,
             ProblemType(c['ProblemType'], False), [16, 16, 1], caps))
    if 'Mxfp8GenCompactScales' in flags:
        c['ProblemType']['MXBlockFreeA'] = 32
    c.update({f: True for f in flags})
    s = Solution(c, False, True, False, assembler, caps, srcName='genfold')
    assert s.get('Valid'), s.get('RejectReason')
    k = s.getKernels()[0]
    err, asm = KernelWriterAssembly(assembler, DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k)
    assert not err, err
    return asm, k


def rows(chain, config, n, mode):
    flags = []
    updates = {'ProblemType': dict(config['ProblemType'])}
    if n == 32:
        updates['ProblemType']['ActivationType'] = 'none'
    for q in chain:
        if n == 128 and q['label'] == 'tuned':
            updates['MatrixInstruction'] = [16, 16, 128, 1, 1, 2, 2, 1, 2]
        if q.get('flag'):
            flags.append(q['flag'])
        flags.extend(q.get('extra_flags', []))
        assert len(set(flags)) == len(flags), ('duplicate flag', q['label'])
        updates.update(copy.deepcopy(q['updates']))
        asm, k = build(flags, mode, updates, config, n)
        yield q, list(flags), copy.deepcopy(updates), asm, k


def main():
    for n, pilot in [(32, 5), (128, 7)]:
        config = json.loads((W / f'specs/genpilot{pilot}-config.json').read_text())
        chain = json.loads((W / f'specs/n{n}-chain.json').read_text())
        original = json.loads((W / f'specs/genpilot{pilot}-chain.json').read_text())
        expected = {(q['label'], q['plsin']): q['source_sha256'] for q in
                    json.loads((W / f'specs/genpilot{pilot}-generation.json').read_text())}
        assert all(defaultSolution[f] is False for q in chain for f in
                   ([q['flag']] if q.get('flag') else []) + q.get('extra_flags', []))
        outdir = W / f'kernels/n{n}'
        outdir.mkdir(parents=True, exist_ok=True)
        generated, identity = [], []
        for mode in (1, 0):
            # Check restored existing flags against the already measured corrected source bytes.
            premerge = {(r['label'], r['plsin']): r['source_sha256'] for r in
                        json.loads((W / f'specs/premerge-n{n}-generation.json').read_text())}
            previous = None
            for q, flags, updates, asm, k in rows(chain, config, n, mode):
                t = time.monotonic()
                p = outdir / f"{q['label']}-plsin{mode}.s"
                p.write_text(asm)
                p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(previous.splitlines(True), asm.splitlines(True), fromfile='previous', tofile=q['label'])) if previous else '')
                sp.run([str(ROCM / 'llvm/bin/clang'), '-x', 'assembler', '-target', 'amdgcn-amd-amdhsa', '-mcode-object-version=4', '-mcpu=gfx950', '-c', str(p), '-o', str(p.with_suffix('.o'))], check=True)
                sp.run([str(ROCM / 'llvm/bin/ld.lld'), '-shared', str(p.with_suffix('.o')), '-o', str(p.with_suffix('.co'))], check=True)
                digest = sha(asm.encode())
                assert digest == premerge[q['label'], mode], ('corrected chain changed output', n, q['label'], mode)
                identity.append(dict(label=q['label'], plsin=mode, sha256=digest, match=True))
                old = expected.get((q['label'], mode))
                generated.append(dict(label=q['label'], plsin=mode, flags=flags, updates=updates,
                    source_sha256=digest, parent_sha256=sha(previous.encode()) if previous else None,
                    kernel_path=str(p.relative_to(W)), threads=k['NumThreads'], macro_tile0=k['MacroTile0'], macro_tile1=k['MacroTile1'],
                    assembled=True, changed=previous != asm, original_sha256=old, identical_to_original=digest == old,
                    code_object_sha256=sha(p.with_suffix('.co').read_bytes()), seconds=time.monotonic()-t))
                print('GENERATED', n, q['label'], mode, digest, flush=True)
                previous = asm
            assert generated[-1]['identical_to_original'], ('final changed', n, mode)
        (W / f'results/n{n}-generation.json').write_text(json.dumps(generated, indent=2)+'\n')
        (W / f'results/n{n}-original-identity.json').write_text(json.dumps(identity, indent=2)+'\n')
    print('GENERATION_DONE', flush=True)

if __name__ == '__main__':
    main()
