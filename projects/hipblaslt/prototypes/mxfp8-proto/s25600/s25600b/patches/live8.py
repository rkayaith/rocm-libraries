"""live8.py KERNEL.s [START_MARKER] [END_MARKER] (s25600b: region-limited copy of route512 live.py): registers read before written after START_MARKER (default PRELOOP start),
scanning the text linearly (all paths, conservative). Prints live-in SGPRs and VGPRs."""
import re, sys
t = open(sys.argv[1]).read().split('\n'); mark = sys.argv[2] if len(sys.argv) > 2 else '/* PRELOOP start */'
endm = sys.argv[3] if len(sys.argv) > 3 else None
sym = {}
for l in t:
    m = re.match(r'^\.set (\w+), (.+)$', l.strip())
    if m:
        v = m.group(2).split('//')[0].strip()
        try: sym[m.group(1)] = int(v, 0)
        except ValueError:
            mm = re.match(r'(\w+)\+(\d+)$', v)
            if mm and mm.group(1) in sym: sym[m.group(1)] = sym[mm.group(1)] + int(mm.group(2))
def ev(x):
    return int(eval(x.strip(), {}, sym))
def regs(op):
    out = []
    for m in re.finditer(r'\b([sv]|acc)\[([^\]:]+)(?::([^\]]+))?\]|\b([sv])(\d+)\b', op):
        if m.group(4): out.append((m.group(4), int(m.group(5)))); continue
        k = m.group(1); a = ev(m.group(2)); b = ev(m.group(3)) if m.group(3) else a
        if k in 'sv': out += [(k, r) for r in range(a, b + 1)]
    return out
first = {}
i0 = next(i for i, l in enumerate(t) if l.startswith(mark))
i1 = next((i for i, l in enumerate(t) if endm and l.startswith(endm) and i > i0), len(t))
for l in t[i0:i1]:
    code = l.split('//')[0].strip()
    if not code or code.startswith(('.', '/*', 'label_')) or code.endswith(':'): continue
    op, _, rest = code.partition(' ')
    ops = [o.strip() for o in re.split(r',(?![^\[]*\])', rest)] if rest else []
    dst = []
    lds_dma = op.startswith('buffer_load') and re.search(r'\blds\b', code)
    if ops and not (op.startswith(('buffer_store', 'ds_write', 's_cmp', 's_waitcnt', 's_cbranch', 's_branch', 'buffer_atomic', 'global_store', 's_bitcmp')) or lds_dma
                    or op.startswith('v_cmp') and '_e32' in op):
        dst = regs(ops[0]); src = ops[1:]
    else:
        src = ops
    for o in src:
        for r in regs(o): first.setdefault(r, 'R')
    if op.startswith('v_mfma') and len(ops) > 3:  # accumulate: src C may equal dst
        pass
    for r in dst: first.setdefault(r, 'W')
live = sorted(r for r, e in first.items() if e == 'R')
print('live-in SGPRs:', [r for k, r in live if k == 's'])
print('live-in VGPRs:', [r for k, r in live if k == 'v'])
