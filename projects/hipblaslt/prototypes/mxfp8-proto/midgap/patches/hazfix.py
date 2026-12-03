#!/usr/bin/env python3
"""hazfix.py IN.s [OUT.s]: insert missing gfx950 wait states into hand-written assembly (in place without OUT).

Rules (GCNHazardRecognizer, GFX9/gfx940+; the assembler does not insert them, llc does):
  m0-ldsdma  SALU/SMEM write of M0 -> LDS-DMA load (buffer_/global_load ... lds), s_sendmsg, ds_*addtid, s_moverel: 1 wait state
  valu-sgpr-vmem  VALU write of an SGPR (v_readfirstlane/v_readlane/v_cmp* sdst, VOP3 sdst) -> VMEM/LDS-DMA reading that SGPR: 5
  valu-vgpr-readlane  VALU write of a VGPR -> v_readlane/v_readfirstlane reading it: 1 (n2048b: stale values without it)
Linear scan: wait states are the instructions between producer and consumer (s_nop N counts N+1). Labels reset nothing
(conservative: a consumer right after a label is checked against the fall-through predecessor only; branch-target
predecessors are reported as 'label-entry' warnings when the label's first instruction is a consumer).
Prints one line: HAZFIX file rule=count ... warn=N."""
import re, sys
src = sys.argv[1]; dst = sys.argv[2] if len(sys.argv) > 2 else src
lines = open(src).read().split('\n')
def code(l):
    l = re.sub(r'//.*|;.*', '', l).strip()
    if not l or l.startswith('.') or l.endswith(':') or re.match(r'^[A-Za-z_.$][\w.$]*:\s*$', l): return None
    if re.match(r'^[A-Za-z_.$][\w.$]*:', l): l = l.split(':', 1)[1].strip()
    return l or None
def regs(ops, pfx):
    out = set()
    for o in ops:
        o = o.strip()
        m = re.match(rf'^{pfx}\[(\d+):(\d+)\]$', o)
        if m: out |= set(range(int(m.group(1)), int(m.group(2)) + 1)); continue
        m = re.match(rf'^{pfx}(\d+)$', o)
        if m: out.add(int(m.group(1)))
    return out
def parse(c):
    op, _, rest = c.partition(' ')
    ops = [x.strip() for x in re.split(r',(?![^\[]*\])', rest)] if rest else []
    return op, ops
def waits(op, ops):
    if op == 's_nop': return int(ops[0], 0) + 1
    return 1
LDSDMA = lambda op, c: (op.startswith('buffer_load') or op.startswith('global_load')) and re.search(r'\blds\b', c)
M0CONS = lambda op, c: LDSDMA(op, c) or op.startswith('s_sendmsg') or 'addtid' in op or op.startswith('s_movrel') or op.startswith('ds_gws')
VMEM = lambda op: op.startswith(('buffer_', 'global_', 'flat_', 'scratch_'))
VALU = lambda op: op.startswith('v_') and not op.startswith(('v_mfma', 'v_smfma'))
cnt = {'m0-ldsdma': 0, 'valu-sgpr-vmem': 0, 'valu-vgpr-readlane': 0}; warn = 0
hist = []   # recent (op, ops, text) of real instructions, newest last
out = []
prev_label = False
for l in lines:
    c = code(l)
    if c is None:
        if re.match(r'^\s*[A-Za-z_.$][\w.$]*:\s*(//.*)?$', l): prev_label = True
        out.append(l); continue
    op, ops = parse(c)
    need = 0; rule = None
    # distance (wait states) back to producers
    def dist_to(pred):
        d = 0
        for hop, hops, hc in reversed(hist):
            if pred(hop, hops, hc): return d
            d += waits(hop, hops)
            if d > 8: return None
        return None
    if M0CONS(op, c):
        d = dist_to(lambda hop, hops, hc: (hop.startswith('s_') and hops and hops[0] == 'm0') or (hop.startswith('s_load') and hops and hops[0] == 'm0'))
        if d is not None and d < 1: need, rule = 1 - d, 'm0-ldsdma'
        if prev_label: warn += 1
    if VMEM(op):
        used = regs(ops[1:], 's')
        if used:
            def wsg(hop, hops, hc):
                if not VALU(hop) or not hops: return False
                w = regs(hops[:1], 's')
                if hop.startswith(('v_add_co', 'v_sub_co', 'v_subrev_co', 'v_addc_co', 'v_subb_co', 'v_mad_u64', 'v_mad_i64', 'v_div_scale')) and len(hops) > 1:
                    w |= regs(hops[1:2], 's')
                return bool(w & used)
            d = dist_to(wsg)
            if d is not None and d < 5 and 5 - d > need: need, rule = 5 - d, 'valu-sgpr-vmem'
    if op in ('v_readfirstlane_b32', 'v_readlane_b32'):
        used = regs(ops[1:2], 'v')
        d = dist_to(lambda hop, hops, hc: VALU(hop) and hops and regs(hops[:1], 'v') & used)
        if d is not None and d < 1 and 1 - d > need: need, rule = 1 - d, 'valu-vgpr-readlane'
    if need:
        ind = re.match(r'^\s*', l).group(0)
        out.append(f'{ind}s_nop {need - 1} // hazfix: {rule}'); cnt[rule] += 1
        hist.append(('s_nop', [str(need - 1)], 's_nop'))
    out.append(l); hist.append((op, ops, c)); hist[:] = hist[-16:]; prev_label = False
open(dst, 'w').write('\n'.join(out))
print('HAZFIX', dst, ' '.join(f'{k}={v}' for k, v in cnt.items()), f'label-entry-m0-consumers={warn}')
