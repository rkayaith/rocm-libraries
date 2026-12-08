from pathlib import Path
import re,json,subprocess as sp
W=Path(__file__).resolve().parents[1];R=W/'generator-checkout';T=R/'projects/hipblaslt/tensilelite/tensilelite';records=[]
for rel in ['Components/Subtile/InstructionEmitter.py','Components/Subtile/SubtileScaleEmit.py','KernelWriterAssembly.py']:
 p=T/rel;s=p.read_text();blocks=list(re.finditer(r'^<<<<<<< HEAD\n(.*?)^=======\n(.*?)^>>>>>>> 0dc576dd7fc\n',s,re.M|re.S));assert len(blocks)==1
 m=blocks[0];ours,theirs=m[1],m[2]
 if rel.endswith('InstructionEmitter.py'):
  extra=ours[ours.index('                # PROTOTYPE'):];resolved=theirs+extra;why='Use incoming odd-scale grouped byte selectors; retain prototype compact MXSA override and COMPRESS_NEG control after those selectors.'
 elif rel.endswith('SubtileScaleEmit.py'):
  extra=ours[ours.index('  if mxSubtileCompact'):];resolved=theirs+extra;why='Use incoming full-tile LocalSplitU scale SRD advance (multiply by ti.lsu); retain compact K-step override.'
 else:
  resolved=ours;why='Keep prototype mxReadVectorWidth and mxSubtileCompact imports required by retained generator features; all incoming nonconflicting code retained.'
 s=s[:m.start()]+resolved+s[m.end():];p.write_text(s);records.append(dict(path=str(p.relative_to(R)),conflict_hunks=1,resolution=why,ours=ours,theirs=theirs,resolved=resolved));sp.run(['git','-C',str(R),'add',str(p.relative_to(R))],check=True)
assert not sp.check_output(['git','-C',str(R),'diff','--name-only','--diff-filter=U'],text=True)
base=sp.check_output(['git','-C',str(R),'merge-base','HEAD','0dc576dd7fc'],text=True).strip()
(W/'specs/merge-resolutions.json').write_text(json.dumps(dict(prototype_parent=sp.check_output(['git','-C',str(R),'rev-parse','HEAD'],text=True).strip(),incoming='0dc576dd7fcbe34f99044e09748805557abd2e05',merge_base=base,resolutions=records),indent=2)+'\n')
sp.run(['git','-C',str(R),'commit','-m','Merge subtile LSU and odd-wave-tile generator into MXFP8 prototype branch'],check=True)
print('MERGE',sp.check_output(['git','-C',str(R),'rev-parse','HEAD'],text=True).strip())
