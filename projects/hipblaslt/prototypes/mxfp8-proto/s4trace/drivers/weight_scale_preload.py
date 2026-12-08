# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preload all native shuffled W scales once into 48 KiB additional LDS.

Only waves 0/1 load the eight native BLK32_UE8M0_32_8_EXT scale groups. Each 256-byte panel per group covers two DU128 tiles; 24 panels occupy 49152 B. A ring slots occupy [0,98304), B [98304,163840), W scales [163840,212992). Token scales retain direct register prefetch. No host layout change. W scale selectors and relative byte addresses are unchanged.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('SCALE_PARENT','a-load-lookahead-fixed.s');t=p.read_text();t=t.replace('.amdhsa_group_segment_fixed_size 163840','.amdhsa_group_segment_fixed_size 212992').replace('.group_segment_fixed_size:   163840','.group_segment_fixed_size:   212992')
# v12 becomes the immutable W-scale panel pointer; use freed v119 for A-ring wrapping.
t=t.replace('v_subrev_u32 v12, 98304,','v_subrev_u32 v119, 98304,').replace(', v12, vcc',', v119, vcc')
# Remove A packed-word VMEM prefetch and its three temporary address increments; B remains identical.
ls=t.splitlines(True);out=[]
for l in ls:
 if re.match(r'buffer_load_dword v(?:119|120|121|122),',l):continue
 if l.startswith('v_add_u32 v127,') and 'sgprScaleGroupSpanMXSA' in l:continue
 if l.startswith(('s_add_u32 s[sgprSrdMXSA]','s_addc_u32 s[sgprSrdMXSA+1]','s_sub_u32 s[sgprSrdMXSA+2]')):continue
 m=re.match(r'v_mov_b32 v(17|18|19|116), v(?:119|120|121|122)',l)
 if m:
  dest=int(m.group(1));g={17:0,18:1,19:2,116:3}[dest];out.append(f'ds_read_b32 v{dest}, v12 offset:{g*256} // s4trace: preloaded W scale panel\n')
  if dest==116:out.append('v_add_u32 v12, 2048, v12 // s4trace: next two-tile W scale panel\n')
  continue
 out.append(l)
t=''.join(out);marker='/* PRELOOP start */';preload='''// s4trace: all 24 native W-scale panels, waves 0/1 only
v_add_u32 v12, 98304, v12
s_add_u32 s[sgprLocalWriteBaseAddrMXSA], s[sgprLocalWriteBaseAddrMXSA], 98304
v_lshrrev_b32 v120, 6, v[vgprSerial]
v_readfirstlane_b32 s91, v120
s_cmp_lt_u32 s91, 2
s_cbranch_scc0 label_s4trace_WScalePreloadDone
'''
for panel in range(24):
 preload+=f's_mov_b32 s91, {panel*256}\ns_add_u32 m0, s[sgprLocalWriteBaseAddrMXSA], {panel*2048}\ns_nop 0\nbuffer_load_dwordx4 v11, s[sgprSrdMXSA:sgprSrdMXSA+3], s91 offen lds // W scale panel {panel}\n'
preload+='s_waitcnt vmcnt(0)\nlabel_s4trace_WScalePreloadDone:\ns_barrier // s4trace: all W scale panels visible before data pipeline\n'
t=t.replace(marker,preload+marker,1)
# Derive waits for the added W-scale LDS reads from the pending queue in the specialized main loop.
a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];out=[]
def regs(s):
 r=set()
 for a_,b_,c_ in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):r.update(range(int(a_),int(b_)+1) if a_ else [int(c_)])
 return r
for l in t[a:b].splitlines():
 if l.startswith('s_waitcnt lgkmcnt('):continue
 if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
 if l.startswith('s_barrier') and q:out.append('s_waitcnt lgkmcnt(0) // s4trace: full drain for existing reuse barrier');q=[]
 if l.startswith('v_mfma_scale'):
  needed=regs(l.split('//')[0]);hit=[i for i,r in enumerate(q) if r&needed]
  if hit:
   n=min(15,len(q)-max(hit)-1);out.append(f's_waitcnt lgkmcnt({n}) // s4trace: exact W-scale/operand readiness');q=q[len(q)-n:] if n else []
 out.append(l)
t=t[:a]+'\n'.join(out)+'\n'+t[b:];o=w/'kernels/weight-scale-preload.s';o.write_text(t);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
(w/'specs/weight-scale-preload-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__,LDS_bytes=212992),indent=2)+'\n');print('W_SCALE_PRELOAD_EMITTED')
