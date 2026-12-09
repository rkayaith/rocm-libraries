# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];gen=json.loads((W/'results/round2-padded-generation.json').read_text());comparators=json.loads((W/'specs/comparators.json').read_text());out=[]
for x in gen:
 M,N,K=x['M'],x['N'],x['K'];base=W/'specs'/f'{M}_{N}_{K}-base.json';config=W/x['config'];cfgdiff=config.with_suffix('.diff');cfgdiff.write_text(''.join(difflib.unified_diff(base.read_text().splitlines(True),config.read_text().splitlines(True),fromfile=str(base.relative_to(W)),tofile=x['config'])))
 row=dict(id=x['id'],generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',generator_working_tree_differences=[],base_config=str(base.relative_to(W)),base_config_sha256=hashlib.sha256(base.read_bytes()).hexdigest(),config=x['config'],config_sha256=hashlib.sha256(config.read_bytes()).hexdigest(),config_diff=str(cfgdiff.relative_to(W)))
 if x.get('assembly_rc')==0:
  c=next(c for c in comparators if [c['M'],c['N'],c['K']]==[M,N,K]);v=next(v for v in c['variants'] if v['label']=='current_tuned');raw=W/x['raw_source'];parent=W/v['kernel_path'];rawdiff=raw.with_name('kernel-tuned.diff');rawdiff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),raw.read_text().splitlines(True),fromfile=v['kernel_path'],tofile=x['raw_source'])))
  row.update(parent_kernel=v['kernel_path'],parent_kernel_sha256=v['sha256'],parent_artifact_revision=v['artifact_revision'],raw_source=x['raw_source'],raw_source_sha256=x['raw_source_sha256'],raw_assembly_diff=str(rawdiff.relative_to(W)),source=x['source'],source_sha256=x['source_sha256'],padded_parent_sha256=x['raw_source_sha256'],padding_diff=x['padding_diff'],padding=x['padding'],remaining_unmatched=x['remaining_unmatched'],source_changes='minimum s_nop safety padding only')
 out.append(row)
(W/'specs/round2-lineage.json').write_text(json.dumps(out,indent=2)+'\n');print('ROUND2_LINEAGE',len(out))
