# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib,sys
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/fixed-chain.json').read_text())[0];f=json.loads((w/'specs/fused-tuning.json').read_text())[0];m=json.loads((w/'specs/memory-tuning.json').read_text())[0];winner=sys.argv[1] if len(sys.argv)>1 else 'fused_overlap_pack';assert winner in ['fused_overlap_pack','fused_overlap_pack_w_nt','fused_overlap_pack_b_nt','fused_tail','fused_tail_w_nt','fused_tail_b_nt'],winner
rr=copy.deepcopy(r);rr.update(id='final-chain',path_rows=r['path_rows'][:17],variants=[],sustained_required=True,final=winner,final_candidates=[winner]);labels={q['label'] for q in rr['path_rows']};rr['variants']=[copy.deepcopy(v) for v in r['variants'] if v['label'] in labels]
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def add(v,description=None):
 if not any(q['label']==v['label'] for q in rr['variants']):rr['variants'].append(copy.deepcopy(v))
 if description:rr['path_rows'].append(dict(label=v['label'],description=description,produced_by='hand-patched assembly',kernel_path=path(v)))
vo=next(v for v in f['variants'] if v['label']=='fused_address_overlap');vp=next(v for v in f['variants'] if v['label']=='fused_overlap_pack');add(vo,'terminal-address-overlap: cover the first terminal accumulator-read dependency with unchanged generated output address setup (beyond FlyDSL); preserve terminal MFMA/read/pack/LDS/store order');add(vp,'terminal-pack-direct: convert finite MXFP8 terminal accumulators directly to BF16 as in FlyDSL, retaining generated terminal MFMA/read/pack/LDS/store interleave')
tail=winner.startswith('fused_tail');cache=winner.endswith(('w_nt','b_nt'))
if tail:
 tt=json.loads((w/'specs/fused-tail.json').read_text())[0];tv=next(v for v in tt['variants'] if v['label']=='fused_tail');add(tv,'fused-tail-store: allow the nine 32-token tail tiles to use the existing generated fused store; its dynamic D SRD clips masked stores to valid rows, matching FlyDSL masked-tail stores')
if cache:
 pool=tt if tail else m;v=next(v for v in pool['variants'] if v['label']==winner);add(v,('nontemporal-weights: mark existing weight loads sc1 nt; native PLR, waits, request cohorts and generated fused stores retained' if winner.endswith('w_nt') else 'nontemporal-activations: mark existing direct-to-LDS activation loads sc1 nt; native PLR, waits, request cohorts and generated fused stores retained'))
add(next(v for v in f['variants'] if v['label']=='fused_pack_only'))
add(next(v for v in f['variants'] if v['label']=='fused_overlap_pack_byte'))
add(next(v for v in f['variants'] if v['label']=='fused_byte_sa'))
# Corrected exact previous and swapped-store endpoints: only disjoint scratch rename.
orig=json.loads((w/'specs/complete-manifest.json').read_text())[0]
for n in ['previous_final','direct_terminal']:
 v=next(v for v in orig['variants'] if v['label']==n);p=path(v);s=(w/p).read_text();a=s.index('v_and_b32 v193, 63, v0',s.index('// W(1) kh1 i1 h1'));b=s.index('v_and_b32 v197, 63, v0',a);t=s[:a]+re.sub(r'\bv191\b','v194',s[a:b])+s[b:];label=n+'_fixed';dst=w/'kernels/final-controls'/f'{label}.s';dst.parent.mkdir(exist_ok=True);dst.write_text(t);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(dst.relative_to(w)))));q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(p,str(dst.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());add(q)
if tail or cache:
 for base in [vo,next(v for v in f['variants'] if v['label']=='fused_pack_only')]:
  p=path(base);s=(w/p).read_text()
  if tail:s=s.replace('s_cmp_lt_u32 s3, 21','s_cmp_lt_u32 s3, 22')
  role='W' if winner.endswith('w_nt') else 'B';a=s.index('/* PRELOOP start */');b=s.index('/* Epilogue argument reads',a);sec=s[a:b];sec,n=re.subn(r'^(buffer_load[^\n]+?)(\s+// '+role+r'\(\d+\)[^\n]*)$',lambda m:(m[1]+' sc1 nt' if role=='W' else m[1].replace(' lds',' sc1 nt lds'))+m[2],sec,flags=re.M);assert n>100
  if not cache:sec=s[a:b]
  t=s[:a]+sec+s[b:];label=base['label']+('_tail' if tail else '')+('_'+role.lower()+'_nt' if cache else '');dst=w/'kernels/final-controls'/f'{label}.s';dst.write_text(t);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(dst.relative_to(w)))));q=copy.deepcopy(base);q.update(label=label,spec=label+'='+base['spec'].split('=',1)[1].replace(p,str(dst.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());add(q)
rr['fused_tail']=tail
rr['final_removal_controls']=dict(terminal_address_overlap='fused_pack_only'+('_tail' if tail else '')+('' if not cache else ('_w_nt' if winner.endswith('w_nt') else '_b_nt')),terminal_pack_direct='fused_address_overlap'+('_tail' if tail else '')+('' if not cache else ('_w_nt' if winner.endswith('w_nt') else '_b_nt')))
(w/'specs/final-chain.json').write_text(json.dumps([rr],indent=2)+'\n')
extended=copy.deepcopy(rr);extended.update(id='repair-extended',path_rows=[],variants=[v for v in rr['variants'] if v['label'].endswith('_fixed') and 'widerow' in v['label'] or v['label'] in ['nt2048-r1-2048_5120_1152_nt_fixed','final_load_spread_fixed','epilogue_overlap_fixed','fused_address_overlap','fused_overlap_pack',winner,'previous_final_fixed']]);(w/'specs/repair-extended.json').write_text(json.dumps([extended],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text().replace("'race-forward'","'repair-forward'").replace("'race-reverse'","'repair-reverse'").replace("'race-random-load'","'repair-random-load'").replace('1000,10000','3000,50000');(w/'drivers/repair_batch.py').write_text(x)
# Different independently generated inputs, same dimensions and metadata bridge.
x=(w/'drivers/seed_batch.py').read_text();a=x.index("\nwhile (Path('/proc')/'3961851')");b=x.index('r=rows[0]',a);x=x[:a]+x[b:];x=x.replace("name=f'safe-seed{seed}'","name=f'final-seed{seed}'");x=x.replace("['widerow-JN-fwd_w1fc','nt2048-r1-2048_5120_1152_nt','final_load_spread','epilogue_overlap','direct_terminal']","[r['final']]");x=x.replace("env=dict(base,RT_SEED=seed,","env=dict(base,RT_SEED=seed,");x=x.replace("gate=dict(returncode=ret,","gate=dict(seed=seed,returncode=ret,");(w/'drivers/final_seed_batch.py').write_text(x)
print('FINAL_CHAIN_BUILT',winner,len(rr['variants']),len(extended['variants']))
