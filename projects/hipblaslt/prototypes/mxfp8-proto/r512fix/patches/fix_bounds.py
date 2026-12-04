# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Keep route512 X and SX descriptor byte limits synchronized with every base advance."""
from pathlib import Path
import re,json,hashlib,subprocess,shutil
def bounds(s,src):
 counts={}
 # Generic prologue sets (rows-1)*K + one K slice; retain entire remaining K row.
 s,n=re.subn(r's_add_u32 s76, s76, 256(\s*// \+ DepthU[^\n]*\n)(s_lshl_b32 s\[sgprSrdB\+2\])',r's_add_u32 s76, s76, s[sgprStrideB1J] // r512fix: full K row bound\n\2',s);counts['x_generic']=n
 # Specialized prologue uses the preload K register.
 s,n=re.subn(r's_add_u32 s62, s88, 256\b', 's_add_u32 s62, s88, s19 // r512fix: full K row bound',s);counts['x_specialized']=n
 s,n=re.subn(r's_add_u32 s\[sgprSrdMXSB\+2\], s76, 256\b','s_add_u32 s[sgprSrdMXSB+2], s76, s[sgprStrideMXSB1J] // r512fix: full K scale row bound',s);counts['sx_generic']=n
 if 's_cmov_b32 s70, 256' in s:
  s=s.replace('s_add_u32 s70, s19, 256','s_lshl_b32 s70, s19, 1 // r512fix: two full K scale rows').replace('s_cmov_b32 s70, 256','s_cmov_b32 s70, s19 // r512fix: last scale row full K');counts['sx_specialized']=1
 for role,reg in [('X','sgprSrdB'),('SX','sgprSrdMXSB')]:
  pat=re.compile(r'(s_add_u32 s\['+reg+r'\], s\['+reg+r'\], 256[^\n]*\n(?:[^\n]*\n){0,2}?\s*s_addc_u32 s\['+reg+r'\+1\], s\['+reg+r'\+1\], 0[^\n]*\n)')
  s,n=pat.subn(lambda m:m[1]+f's_sub_u32 s[{reg}+2], s[{reg}+2], 256 // r512fix: {role} bound follows base\n',s);counts[role+'_advances']=n
 if 'x-d2r4l' in src.name or 'x-r4-sps' in src.name:
  s=re.sub(r'(s_sub_u32 s\[(sgprSrdB|sgprSrdMXSB)\+2\], s\[\2\+2\], 256[^\n]*\n)',lambda m:m[1]+f's_cselect_b32 s[{m[2]}+2], 0, s[{m[2]}+2] // r512fix: saturate exhausted bound\n',s)
 assert counts['X_advances'] and (counts['x_generic'] or counts['x_specialized']),counts
 return s,counts

def main():
 W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());fixes=[]
 assert shutil.disk_usage('/').free>=100*2**30,'PAUSED_DISK_LT_100_GIB'
 for r in rows:
  if r['kind']!='chain512':continue
  src=W/r['spec'].split(':')[1];assert hashlib.sha256(src.read_bytes()).hexdigest()==r['sha256'],r['tag'];s=src.read_text()
  if 't48-d2r3l' not in src.name and not ('route512-r6-' in src.name or 'align512-r6-' in src.name or 'route512-x-' in src.name):continue
  s,counts=bounds(s,src)
  dst=W/'kernels/fixed'/src.name;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_text(s)
  f=r['spec'].split(':');f[1]=str(dst.relative_to(W));nr=dict(r,tag=r['tag']+'_fix',spec=':'.join(f).replace(r['tag']+'=',r['tag']+'_fix=',1),original_spec=r['spec'],original_sha256=r['sha256'],sha256=hashlib.sha256(s.encode()).hexdigest(),fix_counts=counts)
  fixes.append(nr)
 (W/'specs/fixed.json').write_text(json.dumps(fixes,indent=2)+'\n');print('FIXED',[(r['tag'],r['fix_counts']) for r in fixes],flush=True)

if __name__=="__main__":main()
