# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Specialized K6144 single LDS buffer: capture all current operands before overwriting, overlap next DMA with current MFMA."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/four-wave-final.s';q=w/'kernels/four-single-buffer.s';t=p.read_text();a=t.index('s_cmp_eq_u32 s[sgprLoopCounterL], 0                // K < DepthU? initC done');b=t.index('label_SkipTailLoopL:');pre=t[:a]
pre=re.sub(r'^s_xor_b32 s\[sgprLocalWriteBaseAddr(?:A|B)\].*\n','',pre,flags=re.M)
grs=t[t.index('/* PRELOOP start */'):t.index('s_add_u32 s[sgprSrdA], s[sgprSrdA], 128',t.index('/* PRELOOP start */'))].splitlines();grs=[l for l in grs if l.startswith(('s_add_u32 m0,','s_mov_b32 m0,','buffer_load','s_nop'))]
blocks=[]
for i in range(0,len(grs),3):
 block=grs[i:i+3];assert len(block)==3 and block[-1].startswith('buffer_load');blocks.append(block)
assert len(blocks)==18
c0=t[t.index('/* MAINLOOP_C0 start */'):t.index('/* MAINLOOP_C0 end */')]
# Initial A0..3/B0..3 reads are in the old preloop; append remaining operands and scales.
readarea=t[t.index('label_SubtilePreloopWaitDone:'):t.index('/* MAINLOOP_C0 end */')];reads=[];seen=set()
for l in readarea.splitlines():
 if l.startswith('ds_read'):
  key=l.split('//')[0].strip()
  if key not in seen:reads.append(l);seen.add(key)
assert len(reads)==40,len(reads)
reads.sort(key=lambda l:0 if l.startswith('ds_read_b32') else 1)
m0=re.findall(r'^v_mfma_scale.*$',c0,re.M);assert len(m0)==64
m1=[l.replace('op_sel_hi:[0,0]','op_sel_hi:[1,1]') for l in m0]
update_data=['s_add_u32 s[sgprSrdA], s[sgprSrdA], 128','s_addc_u32 s[sgprSrdA+1], s[sgprSrdA+1], 0','s_add_u32 s[sgprSrdB], s[sgprSrdB], 128','s_addc_u32 s[sgprSrdB+1], s[sgprSrdB+1], 0']
update_scales=[]
for operand in ['MXSA','MXSB']:
 update_scales+=['s_add_u32 s[sgprSrd'+operand+'], s[sgprSrd'+operand+'], 256','s_addc_u32 s[sgprSrd'+operand+'+1], s[sgprSrd'+operand+'+1], 0','s_sub_u32 s[sgprSrd'+operand+'+2], s[sgprSrd'+operand+'+2], 256']
body=['label_LoopBeginL:']
for cp in range(2):
 body+=['/* SINGLE_BUFFER_C%d start */'%cp,'s_waitcnt vmcnt(0)','s_mov_b32 m0, 73728','s_barrier // all current DMAs globally visible']+[l for l in reads if cp==0 or l.startswith('ds_read_b128')]+['s_waitcnt lgkmcnt(0)','s_barrier // all waves captured old LDS before overwrite','s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1']
 if cp==0:body+=update_scales
 else:body+=['s_cmp_eq_u32 s[sgprLoopCounterL], 0','s_cbranch_scc1 label_SingleFinalMFMA']
 # Frontload writes; retained register operands allow reuse of one LDS buffer.
 for i,mfma in enumerate(m0 if cp==0 else m1):
  if i< len(blocks if cp==0 else blocks[:16]):body+=blocks[i]
  if i==18:body+=update_data
  body.append(mfma)
 if cp==1:body+=['s_branch label_LoopBeginL','label_SingleFinalMFMA:',*m1,'s_branch label_SkipTailLoopL']
 body+=['/* SINGLE_BUFFER_C%d end */'%cp]
new=pre+'\n'.join(body)+'\n'+t[b:];new=new.replace('147456','73728');q.write_text(new)
q.with_suffix('.parent.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),new.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))));q.with_suffix('.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),description='K6144/nosk=1, 73728B true single LDS buffer. Capture all current A/B/scales, drain old reads and barrier, launch next-tile DMA during current MFMA. C0 loads scales for two K tiles; C1 preserves scale regs and uses high bytes. Last C1 skips lookahead loads.'),indent=2)+'\n');print('SINGLE_BUFFER_PREPARED')
