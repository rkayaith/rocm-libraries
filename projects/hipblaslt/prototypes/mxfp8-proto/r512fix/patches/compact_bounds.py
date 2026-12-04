# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Bound the report's legacy compact-scale final; no hazard-only changes."""
from pathlib import Path
import json,re,hashlib,shutil
W=Path('/workspace');assert shutil.disk_usage('/').free>=100*2**30
r=next(x for x in json.loads((W/'specs/manifest.json').read_text()) if x['tag']=='legacy_s1792')
src=Path(r['source']);assert hashlib.sha256(src.read_bytes()).hexdigest()==r['sha256']
s=src.read_text()
s,n=re.subn(r's_add_u32 s\[sgprSrdMXSA\+2\], s88, 16[^\n]*', 's_add_u32 s[sgprSrdMXSA+2], s88, s[sgprStrideMXSA0I] // r512fix: remaining compact row span',s);assert n==2
s,n=re.subn(r'(s_mul_i32 s88, s\[sgprStreamKLocalStart\], 8[^\n]*\n)',r'\1s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], s88 // r512fix: remove compact split-start span\ns_cselect_b32 s[sgprSrdMXSA+2], 0, s[sgprSrdMXSA+2]\n',s);assert n==2
pat=r'(s_add_u32 s\[sgprSrdMXSA\], s\[sgprSrdMXSA\], 8[^\n]*\n\s*s_addc_u32 s\[sgprSrdMXSA\+1\], s\[sgprSrdMXSA\+1\], 0[^\n]*\n)'
s,n=re.subn(pat,r'\1s_sub_u32 s[sgprSrdMXSA+2], s[sgprSrdMXSA+2], 8 // r512fix: compact SW bound follows base\ns_cselect_b32 s[sgprSrdMXSA+2], 0, s[sgprSrdMXSA+2]\n',s);assert n>0
dst=W/'kernels/fixed/legacy-s1792-compact-bounds.s';dst.write_text(s)
fixed=dict(r,tag='legacy_s1792_bound',spec=r['spec'].replace('legacy_s1792=','legacy_s1792_bound=').replace(str(src),str(dst)),original_spec=r['spec'],original_sha256=r['sha256'],sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),bounds_fix=dict(role='SW',k_step_bytes=8,load_bytes=16,descriptor_advances=n))
(W/'specs/compact-bounds.json').write_text(json.dumps([fixed],indent=2)+'\n')
print('COMPACT_BOUNDS',fixed['bounds_fix'],flush=True)

legacy=next(x for x in json.loads((W/'specs/manifest.json').read_text()) if x['tag']=='legacy_m128')
legacy=dict(legacy,spec=legacy['spec']+',arg.numWG=144',launch_correction=dict(numWG=144,launch_grid=160,source='remeasure/manifests/chain-m128.json'))
(W/'specs/bounds-rechecks.json').write_text(json.dumps([fixed,legacy]+[x for x in json.loads((W/'specs/guard-final-selections.json').read_text()) if x['shape']=='32_5120_1792' and x['tag']!='legacy_s1792'],indent=2)+'\n')

diagnostics=json.loads((W/'specs/diagnostics.json').read_text())
diag=next(x for x in diagnostics if x['tag']=='x_d2r4l_ewb')
selected=json.loads((W/'specs/guard-final-selections.json').read_text())
failed_batch=[x for x in selected if x['shape']=='512_5120_1152'][12:24]
for i,x in enumerate(failed_batch):
 if x['tag']=='r512_x_d2r4l_ewb_0x80006_fix':failed_batch[i]=dict(x,sha256=diag['sha256'],spec=x['tag']+'='+diag['spec'].split('=',1)[1],bounds_correction='SCC borrow selects zero')
rechecks=json.loads((W/'specs/bounds-rechecks.json').read_text())+failed_batch
(W/'specs/bounds-rechecks.json').write_text(json.dumps(rechecks,indent=2)+'\n')
