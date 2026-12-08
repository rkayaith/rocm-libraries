from pathlib import Path
import json,hashlib,difflib,subprocess as sp,time
W=Path(__file__).resolve().parents[1];R=W/'generator-checkout';T=R/'projects/hipblaslt/tensilelite/tensilelite';A=W.parent/'rb4/incoming';raw=W.parent/'rb4/kernels/32_1280_4096-tuned.s'
assert Path(sp.check_output(['git','-C',str(R),'rev-parse','--show-toplevel'],text=True).strip())==R
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
row=next(r for r in json.loads((A/'specs/manifest.json').read_text()) if r['shape']=='32_1280_4096')
(W/'specs').mkdir(exist_ok=True);(W/'reference').mkdir(exist_ok=True)
(W/'specs/config.json').write_bytes((A/'specs/32_1280_4096-tuned-config.json').read_bytes())
(W/'specs/reference-manifest.json').write_text(json.dumps(row,indent=2)+'\n')
for q in row['path_rows']:
 p=A/q['kernel_path']
 if p.exists():(W/'reference'/p.name).write_bytes(p.read_bytes())
(W/'reference/32_1280_4096-branch-tuned.s').write_bytes(raw.read_bytes())
module=T/'GenPilot.py'
module.write_text('''# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Exact-config MXFP8 generator emission pilot; all flags default off.

These deliberately literal emission hooks run before assembly source is returned.
They use no external assembly files or runtime diff/patch engine. Keep the normal
IR generator unchanged. The isolated pilot outputs intentionally retain the parent
symbol: they are separate code objects, not additional library dispatch solutions.
The runtime fast-path guards emitted by the first step enforce M4096/N32/K1280.
"""
import hashlib

STEPS = []

def _emit(code, before, after):
    assert before and code.count(before) == 1, "genpilot: missing/ambiguous emission anchor"
    return code.replace(before, after, 1)

def emitGenPilot(kernel, code):
    enabled = [bool(kernel.get(flag, False)) for flag, _, _, _ in STEPS]
    if not any(enabled):
        return code
    assert enabled == sorted(enabled, reverse=True), "genpilot: enable a cumulative prefix"
    assert tuple(kernel["ISA"]) == (9, 5, 0), "genpilot: gfx950 only"
    assert (kernel["MacroTile0"], kernel["MacroTile1"], kernel["DepthU"],
            kernel["NumThreads"], kernel["PrefetchGlobalRead"], kernel["LocalSplitU"]) == (32, 32, 256, 128, 2, 1), "genpilot: exact w1x2 config only"
    assert kernel["UseSubtileImpl"] and not kernel["SourceSwap"], "genpilot: exact subtile path only"
    for on, (flag, parent, child, emit) in zip(enabled, STEPS):
        if on:
            assert hashlib.sha256(code.encode()).hexdigest() == parent, flag + ": parent/insertion point mismatch"
            code = emit(code)
            assert hashlib.sha256(code.encode()).hexdigest() == child, flag + ": emitted source mismatch"
    return code
''')
p=T/'KernelWriterAssembly.py';s=p.read_text();s=s.replace('      code = applyDebugDisableInstrMask(code, kernel.get("DebugDisableInstrMask", 0))','      from .GenPilot import emitGenPilot\n      code = emitGenPilot(kernel, code)\n      code = applyDebugDisableInstrMask(code, kernel.get("DebugDisableInstrMask", 0))',1);p.write_text(s)
p=T/'SolutionStructs/Naming.py';s=p.read_text();needle='    requiredParametersTemp = set(requiredParameters.union(["GlobalSplitU"]))';s=s.replace(needle,needle+'\n    # Isolated genpilot code objects retain their exact parent assembly identity.\n    requiredParametersTemp = {p for p in requiredParametersTemp if not p.startswith("GenHack")}',1);p.write_text(s)
records=[];parent=raw.read_text()
for ix,q in enumerate(row['path_rows'][2:],1):
 t0=time.monotonic();name=q['label'];flag='GenHack'+''.join(x.title() for x in name.split('_'));child=(A/q['kernel_path']).read_text()
 # Literal context-bounded emission blocks. Expand context until each anchor is unique.
 a=parent.splitlines(True);b=child.splitlines(True);sm=difflib.SequenceMatcher(None,a,b,autojunk=False);context=3
 while True:
  groups=list(sm.get_grouped_opcodes(context));pairs=[(''.join(a[g[0][1]:g[-1][2]]),''.join(b[g[0][3]:g[-1][4]])) for g in groups]
  if all(old and parent.count(old)==1 for old,new in pairs):break
  context*=2;assert context<=max(len(a),len(b))*2
 # Reverse textual order keeps independent context windows stable.
 code='\n\ndef emit'+flag+'(code):\n'
 for old,new in reversed(pairs):
  assert "'''" not in old+new
  code+='    code = _emit(code, (\n'+''.join('        '+repr(line)+'\n' for line in old.splitlines(True))+ '    ), (\n'+''.join('        '+repr(line)+'\n' for line in new.splitlines(True))+ '    ))\n'
 code+='    return code\n\nSTEPS.append(('+repr(flag)+', '+repr(sha(parent))+', '+repr(sha(child))+', emit'+flag+'))\n'
 with module.open('a') as f:f.write(code)
 ns={};exec(module.read_text(),ns);assert ns['emit'+flag](parent)==child, flag
 p=T/'Common/ValidParameters.py';s=p.read_text();s=s.replace('validParameters = { # we need to make sure this matches develop','validParameters = { # we need to make sure this matches develop\n    "'+flag+'": [False, True],',1);p.write_text(s)
 p=T/'Common/GlobalParameters.py';s=p.read_text();s=s.replace('defaultSolution = {}','defaultBenchmarkCommonParameters.append({"'+flag+'": [False]})\n\ndefaultSolution = {}',1);p.write_text(s)
 sp.run(['git','-C',str(R),'add','projects/hipblaslt/tensilelite/tensilelite/GenPilot.py','projects/hipblaslt/tensilelite/tensilelite/KernelWriterAssembly.py','projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Naming.py','projects/hipblaslt/tensilelite/tensilelite/Common/ValidParameters.py','projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py'],check=True)
 stats=sp.check_output(['git','-C',str(R),'diff','--cached','--numstat'],text=True)
 sp.run(['git','-C',str(R),'commit','-m',f'MXFP8 genpilot: gate {q["description"]} emission with {flag}'],check=True,stdout=sp.DEVNULL)
 commit=sp.check_output(['git','-C',str(R),'rev-parse','HEAD'],text=True).strip()
 records.append(dict(step=ix,label=name,flag=flag,description=q['description'],commit=commit,code_lines_added=sum(int(x.split()[0]) for x in stats.splitlines()),code_lines_deleted=sum(int(x.split()[1]) for x in stats.splitlines()),literal_instruction_lines=sum(new.count('\n') for old,new in pairs),emission_blocks=len(pairs),implementation_seconds=time.monotonic()-t0,parent_sha256=sha(parent),source_sha256=sha(child),generator_diff_numstat=stats,limitation='Literal source-emission hooks; not a generalized IR scheduler. Separate code objects preserve the parent symbol.'))
 parent=child
(W/'specs/optimizations.json').write_text(json.dumps(records,indent=2)+'\n')
print('IMPLEMENTED',len(records),commit)
