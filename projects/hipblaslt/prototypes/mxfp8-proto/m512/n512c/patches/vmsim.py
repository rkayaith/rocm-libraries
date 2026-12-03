"""vmsim.py: dynamic VMEM-issue simulator from PRELOOP start for the tile48 chain-B kernels.

recount(lines, removed, counter) runs the PRELOOP/main loop/NGLL/NLL control flow (branches depend only on the
loop counter; the counter starts at `counter` and changes only by `s_sub_u32 s[sgprLoopCounterL], ..., 1`),
records every VMEM issue (line index) and every `s_waitcnt vmcnt(N)`. For each wait instance the ops that must
be complete are those older than the N most recent. With the line indices in `removed` deleted, the new count
of that instance is the number of kept ops more recent than the newest kept required op. A static wait gets the
minimum over its dynamic instances (never weaker than the original requirement on kept ops).
Returns {line index: (old N, new N, instances)}.
"""
import re


def recount(L, removed, counter=20, start='/* PRELOOP start */', stop='label_SkipToEnd:'):
    labels = {l[:-1].split()[0]: i for i, l in enumerate(L) if re.match(r'^label_\w+:', l)}
    i = L.index(start); scc = None; issued = []; waits = {}; steps = 0
    while True:
        steps += 1; assert steps < 200000
        l = L[i]; c = l.split('//')[0].strip()
        if c == stop: break
        if c.startswith(('buffer_load', 'global_load', 'buffer_store', 'global_store', 'buffer_atomic')):
            issued.append(i)
        m = re.match(r'^s_waitcnt\b.*vmcnt\((\d+)\)', c)
        if m:
            n = int(m.group(1))
            p = len(issued) - n - 1          # position of the newest op that must be complete
            while p >= 0 and issued[p] in removed: p -= 1
            nn = sum(1 for x in issued[p + 1:] if x not in removed)
            o, prev, k = waits.get(i, (n, None, 0))
            waits[i] = (n, nn if prev is None else min(prev, nn), k + 1)
        if c.startswith('s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1'): counter -= 1
        m = re.match(r'^s_cmp_(eq|le|lg)_u32 s\[sgprLoopCounterL\], (\d+)$', c)
        if m:
            v = int(m.group(2)); scc = {'eq': counter == v, 'le': counter <= v, 'lg': counter != v}[m.group(1)]
        m = re.match(r'^s_cbranch_scc([01]) (label_\w+)', c)
        if m:
            assert scc is not None, (i, l)
            if bool(int(m.group(1))) == scc: i = labels[m.group(2)]; continue
        m = re.match(r'^s_branch (label_\w+)', c)
        if m: i = labels[m.group(1)]; continue
        if c.startswith('s_endpgm'): break
        i += 1
    return waits
