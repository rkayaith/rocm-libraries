# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Use a six-tile loop period to encode three-slot A phases as static pointer increments.

The scale-word period is two tiles, and A slot period is three tiles. Their six-tile common period removes per-wave modulo/select work from both A pointers. The 46-tile main loop exits after every even copy when two tiles remain. A dynamic six-copy control isolates instruction-footprint effects.
"""
from pathlib import Path
import re,json,hashlib,difflib,os
w=Path(__file__).resolve().parents[1];p=w/'kernels'/os.environ.get('STATIC_PARENT','output-sc1-chained-fixed.s');t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');body=re.findall(r'/\* MAINLOOP_C([01]) start \*/(.*?)/\* MAINLOOP_C\1 end \*/',t[a:b],flags=re.S);assert len(body)==4
assert body[0][1]==body[2][1] and body[1][1]==body[3][1]
write='s_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], 32768\ns_cmp_ge_u32 s[sgprLocalWriteBaseAddrA], 98304\ns_cselect_b32 s[sgprSwapA], 98304, 0\ns_sub_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], s[sgprSwapA]'
read='s_and_b32 s[sgprSwapA], s[sgprLocalWriteBaseAddrA], 98304\ns_cmp_eq_u32 s[sgprSwapA], 32768\ns_cselect_b32 s[sgprSwapA], -98304, 0\ns_add_i32 s[sgprSwapA], s[sgprSwapA], 32768\nv_add_u32 v2, s[sgprSwapA], v2\nv_add_u32 v4, s[sgprSwapA], v4'
for name,static in [('ring-period6-control',False),('static-a-ring-phase',True)]:
 ls=['label_LoopBeginL:\n']
 for i in range(6):
  q=body[i%2][1]
  if static:
   assert write in q and read in q
   wi=-65536 if i%3==1 else 32768;ri=-65536 if i%3==2 else 32768
   q=q.replace(write,f's_add_u32 s[sgprLocalWriteBaseAddrA], s[sgprLocalWriteBaseAddrA], {wi} // static A write phase')
   q=q.replace(read,f'v_add_u32 v2, {ri}, v2 // static A read phase\nv_add_u32 v4, {ri}, v4')
  ls.append(f'/* MAINLOOP_C{i%2} start */'+q+f'/* MAINLOOP_C{i%2} end */\ns_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1\n')
  if i%2:ls.append('s_cmp_eq_u32 s[sgprLoopCounterL], 2\ns_cbranch_scc1 label_SkipMainloop\n')
 ls.append('s_branch label_LoopBeginL\n');out=t[:a]+''.join(ls)+t[b:];o=w/'kernels'/(name+'.s');o.write_text(out);o.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),out.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(o.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(o.relative_to(w)),output_sha256=hashlib.sha256(o.read_bytes()).hexdigest(),description=__doc__,static=static),indent=2)+'\n')
