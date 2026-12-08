# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1]
def sha(s):return hashlib.sha256(s.encode()).hexdigest()
def split(s):
 a=s.index('/* ===== ',s.index('label_Preload_Offset_Start:'));b=s.index('/* ===== end ',a);b=s.index('\n',b)+1
 return s[:a],s[a:b],s[b:]
def raw_weights(s,M,N,K):
 pre,f,post=split(s)
 a=f.index('v_mov_b32 v20, s99') if N==128 else f.index('v_lshrrev_b32 v20, 6, v0')
 b=f.index('\n',f.index('// + 256*(lane/16) + 16*(lane%16)',a))+1
 wave='s99' if N==128 else '0'
 f=f[:a]+(f'v_mov_b32 v20, {wave}\n' if N==128 else 'v_lshrrev_b32 v20, 6, v0\n')+f'''
v_mul_u32_u24 v20, {16*K}, v20
v_and_b32 v100, 15, v0
v_mul_u32_u24 v100, {K}, v100
v_add_u32 v20, v20, v100
v_bfe_u32 v101, v0, 4, 2
v_lshl_add_u32 v20, v101, 4, v20 // raw row gather, same MFMA operand order
'''+f[b:]
 f=re.sub(r'(buffer_load_dwordx4 v\[\d+:\d+\], v20, s\[88:91\], 0 offen offset:)(1024|2048|3072)',lambda m:m[1]+str(int(m[2])//16),f)
 f=f.replace('s_add_u32 s88, s88, 4096','s_add_u32 s88, s88, 256')
 return pre+f+post

def serial_lds(s):
 pre,f,post=split(s);pat=r'/\* (?:activations|B \+ scales) K tile (\d+) -> stage \d+ \*/\n'
 matches=list(re.finditer(pat,f));groups={}
 for m in reversed(matches):
  e=m.end()
  if m!=matches[-1]:e=matches[matches.index(m)+1].start()
  else:e=f.index('/* weights K tile ',m.end())
  groups[int(m[1])]=f[m.start():e];f=f[:m.start()]+f[e:]
 for t,g in groups.items():
  wait=re.search(r's_waitcnt vmcnt\(\d+\) // weights \+ (?:activations/scales|B/scales) of K tile '+str(t),f)
  assert wait,t
  f=f[:wait.start()]+g+f[wait.start():]
 # Only older global loads have to retire; a full wait is the serial baseline.
 f=re.sub(r's_waitcnt vmcnt\(\d+\)( // weights \+ (?:activations/scales|B/scales) of K tile \d+)',r's_waitcnt vmcnt(0)\1',f)
 return pre+f+post

def stock_epilogue(s,M,N,K):
 pre,f,post=split(s)
 a=f.index('s_nop 7\n')
 reg=['s_nop 7','s_nop 7','s_nop 3 // preserve final MFMA dependency wait',
      's_mov_b32 s2, s96' if N==128 else 's_mov_b32 s2, s13',
      's_mov_b32 s3, s97' if N==128 else 's_mov_b32 s3, 0',
      's_mov_b32 s4, 0','s_mov_b32 s5, 0','s_mov_b32 s6, 0',
      f's_mov_b32 s16, {M}',f's_mov_b32 s17, {N}','s_mov_b32 s18, 1',f's_mov_b32 s19, {K}',
      's_mov_b64 s[36:37], 0',f's_mov_b32 s38, {K//256}','s_mov_b32 s43, 1','s_mov_b32 s45, 0',
      f's_mov_b32 s68, {K//256}','s_mov_b32 s69, 0','s_mov_b32 s70, 0','s_mov_b32 s71, 0',
      's_add_u32 s0, s0, 16','s_addc_u32 s1, s1, 0','s_branch label_Summation_End_6']
 f=f[:a]+'\n'.join(reg)+'\n'+f[f.index('label_FP_Fallback:',a):]
 return pre+f+post

def lookahead_one(s):
 pre,f,post=split(s)
 matches=list(re.finditer(r'/\* weights K tile (\d+) -> v\[\d+:\d+\] \*/\n',f));groups={}
 for m in reversed(matches):
  e=m.start();lines=f[m.end():].splitlines(True);n=0
  for l in lines:
   n+=len(l)
   if l.startswith('s_addc_u32 s89'):break
  e=m.end()+n;groups[int(m[1])]=f[m.start():e];f=f[:m.start()]+f[e:]
 for t,g in groups.items():
  b=re.search(r'/\* (?:activations|B \+ scales) K tile '+str(t)+r' -> stage \d+ \*/',f)
  assert b,t
  f=f[:b.start()]+g+f[b.start():]
 return pre+f+post

def rolled(s,K):
 pre,f,post=split(s);a=f.index('/* weights K tile 0');b=f.index('/* weights K tile 1',a);end=f.index('s_nop 7\n',b)
 body=f[a:b]
 # Shared 0th LDS stage and register operands: the barrier before reuse waits
 # until both waves have finished the previous tile's LDS reads.
 f=f[:a]+f's_mov_b32 s92, {K//256}\nlabel_UNB_KLoop:\ns_barrier // before reusing the operand stage\n'+body+'s_sub_u32 s92, s92, 1\ns_cmp_gt_u32 s92, 0\ns_cbranch_scc1 label_UNB_KLoop\n'+f[end:]
 return pre+f+post

def generic_prologue(s):
 pre,f,post=split(s)
 # Keep the generated argument processing, tile decomposition and per-lane
 # offset setup, replacing only its K schedule with the specialized schedule.
 s=pre+post
 # Reuse arguments already loaded by the generated prologue: no duplicate
 # SMEM reload is charged to the specialized-prologue comparison.
 f=re.sub(r'^s_load_dword s23, s\[86:87\], 28\n|^s_load_dwordx16 s\[24:39\], s\[86:87\], 32\n|^s_load_dwordx16 s\[40:55\], s\[86:87\], 96\n','',f,flags=re.M)
 bridge="""s_mov_b32 s13, s72 // original persistent workgroup rank
s_sub_u32 s0, s0, 16 // return to preloaded argument base
s_subb_u32 s1, s1, 0
s_mov_b32 s2, 1 // single GEMM, already decoded by generated prologue
s_mov_b32 s4, s7 // WGM
s_mov_b32 s5, s42 // grid
s_mov_b32 s6, s16 // M
s_mov_b32 s7, s17 // N
s_mov_b32 s8, s18 // batch
s_mov_b32 s9, s19 // K
s_mov_b32 s10, s20 // W lo
s_mov_b32 s11, s21 // W hi
s_mov_b32 s12, s22 // SW lo; SW hi is still s23
s_branch label_UNB_FixedSchedule
"""
 start=s.index('/* PRELOOP start */')
 s=s[:start]+bridge+s[start:]
 end=s.index('label_ASM_End:')
 return s[:end]+'label_UNB_FixedSchedule:\n'+f+s[end:]

inventory=[]
for shape in ['128_1280_4096','32_2048_5120']:
 N,K,M=map(int,shape.split('_'));src=(W/'kernels'/f'{shape}-bundle.s').read_text()
 modes=[
  ('raw_rolled_generic',lambda s:generic_prologue(stock_epilogue(rolled(lookahead_one(serial_lds(raw_weights(s,M,N,K))),K),M,N,K)),'plain'),
  ('raw_rolled_specialized',lambda s:stock_epilogue(rolled(lookahead_one(serial_lds(raw_weights(s,M,N,K))),K),M,N,K),'plain'),
  ('raw_unrolled_specialized',lambda s:stock_epilogue(lookahead_one(serial_lds(raw_weights(s,M,N,K))),M,N,K),'plain'),
  ('preshuffle_lookahead1',lambda s:stock_epilogue(lookahead_one(serial_lds(s)),M,N,K),'p'),
  ('preshuffle_serial_stock',lambda s:stock_epilogue(serial_lds(s),M,N,K),'p'),
  ('preshuffle_ring_stock',lambda s:stock_epilogue(s,M,N,K),'p'),
  ('preshuffle_ring_lean',lambda s:s,'p')]
 previous=None
 for name,fn,layout in modes:
  text=fn(src);path=W/'kernels'/f'{shape}-{name}.s';path.write_text(text)
  rec=dict(shape=shape,M=M,N=N,K=K,label=name,layout=layout,path=str(path.relative_to(W)),sha256=sha(text),frozen_bundle_sha256=sha(src),parent_sha256=sha(previous) if previous else None)
  if previous:
   patch=W/'kernels'/f'{shape}-{name}.diff';patch.write_text(''.join(difflib.unified_diff(previous.splitlines(True),text.splitlines(True),fromfile=inventory[-1]['path'],tofile=rec['path'])));rec['diff']=str(patch.relative_to(W))
  inventory.append(rec);previous=text
(W/'evidence/split-sources.json').write_text(json.dumps(inventory,indent=2)+'\n')
print('Prepared',len(inventory),'single-feature stages including explicit unroll and lookahead prerequisites')
