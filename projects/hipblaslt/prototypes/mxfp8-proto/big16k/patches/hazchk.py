#!/usr/bin/env python3
"""hazchk.py KERNEL.s...: scan a hand-written gfx950 kernel body for the software-managed hazards our emitters can
produce (straight-line order; a loop body is also checked across its back edge by appending its head).
  m0-ldsdma : M0 write followed by an LDS-DMA (buffer_load ... lds) within 1 wait state (gfx9: 1)
  valu-sgpr-vmem : VALU write of an SGPR (v_readfirstlane, v_cmp) read by a VMEM within 5 wait states
  store-data : VMEM store with > 8 bytes of data whose data VGPRs a VALU writes within 1 wait state
  mfma-accread : v_accvgpr_read of an MFMA destination within 11 wait states of that MFMA (16-pass upper bound)
  valu-mfma-srcc : VALU / v_accvgpr_write of a register read as MFMA srcC within 2 wait states
Wait states counted as instructions in between (s_nop N counts N+1). Prints every hit; exit 1 if any.
"""
import re, sys


def regs(tok):
    m = re.match(r'([vsa])\[(\d+):(\d+)\]', tok) or re.match(r'([vsa])(\d+)$', tok)
    if not m:
        return set()
    k, lo = m.group(1), int(m.group(2)); hi = int(m.group(3)) if m.lastindex == 3 else lo
    return {(k, r) for r in range(lo, hi + 1)}


def parse(path):
    body, on = [], False
    for l in open(path):
        l = l.split('//')[0].strip()
        if re.match(r'^Cijk\w*:', l):
            on = True; continue
        if not on or not l or l.startswith('/*') or l.startswith('.'):
            continue
        body.append(l)
    return body


def ws(ins):
    m = re.match(r's_nop (\d+)', ins)
    return int(m.group(1)) + 1 if m else 1


def check(code):
    hits = []
    ops = [(x.split()[0], [t.strip() for t in ' '.join(x.split()[1:]).split(',')]) for x in code if not x.endswith(':')]
    for i, (op, a) in enumerate(ops):
        def ahead(n):
            out, w = [], 0
            for j in range(i + 1, len(ops)):
                if w >= n:
                    break
                out.append((j, ops[j])); w += ws(ops[j][0] + ' ' + ' '.join(ops[j][1]))
            return out
        if op.startswith('s_') and a and a[0] == 'm0':
            for j, (o2, a2) in ahead(1):
                if o2.startswith('buffer_load') and 'lds' in ' '.join(a2):
                    hits.append(('m0-ldsdma', i, j))
        if op in ('v_readfirstlane_b32', 'v_readlane_b32') or op.startswith('v_cmp'):
            d = regs(a[0])
            for j, (o2, a2) in ahead(5):
                if o2.startswith(('buffer_', 'global_')) and any(regs(t) & d for t in a2):
                    hits.append(('valu-sgpr-vmem', i, j))
        if op.startswith('buffer_store_dwordx') and op[-1] in '34':
            d = regs(a[0])
            for j, (o2, a2) in ahead(1):
                if o2.startswith('v_') and not o2.startswith('v_mfma') and regs(a2[0]) & d:
                    hits.append(('store-data', i, j))
        if op.startswith('v_mfma'):
            d = regs(a[0])
            for j, (o2, a2) in ahead(11):
                if o2 == 'v_accvgpr_read_b32' and regs(a2[1]) & d:
                    hits.append(('mfma-accread', i, j))
        if (op.startswith('v_') and not op.startswith('v_mfma')) and a:
            d = regs(a[0])
            for j, (o2, a2) in ahead(2):
                if o2.startswith('v_mfma') and len(a2) > 3 and regs(a2[3]) & d:
                    hits.append(('valu-mfma-srcc', i, j))
    return ops, hits


bad = 0
for path in sys.argv[1:]:
    code = parse(path)
    lab = [k for k, x in enumerate(code) if x.endswith(':')]
    if lab:   # loop: append the loop head after the back edge
        code = code + code[lab[0] + 1:lab[0] + 40]
    ops, hits = check(code)
    kinds = {}
    for k, i, j in hits:
        kinds[k] = kinds.get(k, 0) + 1
    print(path, 'instructions', len(ops), 'hazards', kinds or 'none')
    for k, i, j in hits[:5]:
        print('  ', k, ops[i][0], ' '.join(ops[i][1])[:60], '->', ops[j][0], ' '.join(ops[j][1])[:60])
    bad += len(hits)
sys.exit(1 if bad else 0)
