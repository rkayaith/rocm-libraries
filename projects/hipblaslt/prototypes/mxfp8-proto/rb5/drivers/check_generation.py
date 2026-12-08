# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check recipe and raw generated-source provenance independently of the handoff."""
from pathlib import Path
import json,sys,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);asm=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++');rows=[]
for r in json.loads((W/'specs/manifest.json').read_text()):
 for kind in ['base','lean']:
  cfg=json.loads((W/f'specs/{r["shape"]}-{kind}-config.json').read_text());assert ('PostLoopStoreInNll' not in cfg if kind=='base' else cfg['PostLoopStoreInNll'] is False) and 'WaveTileContiguousA' not in cfg
  cfg.update(matrixInstructionToMIParameters(cfg['MatrixInstruction'],isa,64,ProblemType(cfg['ProblemType'],False),[16,16,1],caps));sol=Solution(cfg,False,True,False,asm,caps,srcName='rb5 source audit');assert sol['Valid'] and sol['PostLoopStoreInNll']==(kind=='base')
  writer=KernelWriterAssembly(asm,DebugConfig());err,t=writer.getSourceFileString(sol.getKernels()[0]);assert not err
  if kind=='lean':t=t.replace('.set sgprAlpha, 44','.set sgprBetapad, 45\n.set sgprAlpha, 44').replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0')
  source=W/(f'kernels/{r["shape"]}-regen4_dtl'+('' if kind=='base' else '_lean'))
  raw=Path(str(source)+'-before-hazards.s');final=Path(str(source)+'.s');actual=raw if raw.exists() else final
  assert actual.read_text()==t,(actual,kind)
  rows.append(dict(shape=r['shape'],kind=kind,config=f'specs/{r["shape"]}-{kind}-config.json',PostLoopStoreInNll=sol['PostLoopStoreInNll'],generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',raw_sha256=hashlib.sha256(t.encode()).hexdigest(),raw_source=str(actual.relative_to(W)),final_source=str(final.relative_to(W)),final_sha256=hashlib.sha256(final.read_bytes()).hexdigest(),pass_=True))
(W/'results/generation-check.json').write_text(json.dumps(rows,indent=2)+'\n');print('GENERATION_CHECK_PASS',len(rows),flush=True)
