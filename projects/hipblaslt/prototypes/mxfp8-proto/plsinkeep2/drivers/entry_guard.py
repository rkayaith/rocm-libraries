# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Use an exact guarded specialized entry; ineligible epilogues use original setup."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
for label in ['specialized_guarded_epilogue','n25600_spro']:
 p=W/'kernels'/f'{r["shape"]}-{label}.s';s=p.read_text();old=s;a=s.index('/* s25600b specialized prologue:');b=s.index('/* remap workgroup to XCCs */',a)
 guard='/* PLSKEEP exact specialized-entry guard; original setup on ineligible args */\nv_mov_b32 v240, 0\n'
 for reg,val in [('sgprArgType',0),('sgprSizeI',25600),('sgprSizeJ',32),('sgprSizesFree+2',1),('sgprSizesSum',6144),('sgprAlpha','0x3f800000'),('sgprBeta',0),(38,24),(41,24),(42,200),(43,200),(59,200)]:
  rr=f's[{reg}]' if isinstance(reg,str) else 's'+str(reg);guard+=f's_cmp_eq_u32 {rr}, {val}\ns_cbranch_scc0 label_KEEP_SpecializedGeneric\n'
 guard+='s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160\ns_load_dword s100, s[sgprKernArgAddress:sgprKernArgAddress+1], 208\ns_waitcnt lgkmcnt(0)\n'
 for reg in range(89,96):guard+=f's_or_b32 s88, s88, s{reg}\n'
 guard+='s_or_b32 s88, s88, s100\ns_cmp_eq_u32 s88, 0\ns_cbranch_scc0 label_KEEP_SpecializedGeneric\nv_mov_b32 v240, 1 // immutable launch eligibility survives original setup and the hand loop\n'
 s=s[:a]+guard+s[a:b]+'label_KEEP_SpecializedGeneric:\n'+s[b:]
 # A successful exact entry guard proves all terminal eligibility conditions.
 a=s.index('/* DTV iteration 23 */');x=s.index('/* PLSKEEP: whole-tile',a);y=s.index('s_mov_b32 s[sgprPostLoopFusedStore], 1',x)
 s=s[:x]+'v_readfirstlane_b32 s100, v240\ns_cmp_eq_u32 s100, 1\ns_cbranch_scc1 label_KEEP_SpecializedEligible\n'+s[x:y]+'label_KEEP_SpecializedEligible:\n'+s[y:]
 p.write_text(s);p.with_suffix('.entry-guard.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),s.splitlines(True),fromfile='before/'+p.name,tofile='kernels/'+p.name)))
 for v in r['variants']:
  if v['label']==label or (label=='n25600_spro' and v['label']=='probe_load_spread'):v['sha256']=hashlib.sha256(s.encode()).hexdigest()
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('EXACT_ENTRY_GUARDS_DONE')
