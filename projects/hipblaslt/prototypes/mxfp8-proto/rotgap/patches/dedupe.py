#!/usr/bin/env python3
"""dedupe.py SPEC: print SPEC's variant args (lines 2..), dropping --v variants whose kernel file is byte-identical to the
kernels/orig/ file of the same name (no hazard site of that rule set)."""
import sys, re
from pathlib import Path
toks = ' '.join(Path(sys.argv[1]).read_text().split('\n')[1:]).split()
out = []; k = 0
while k < len(toks):
    if toks[k] == '--v':
        m = re.match(r'^[^=]+=[^:]+:(kernels/(m0|hz|hs|prodsrc-m0|prodsrc-hz)/[^:]+):', toks[k + 1])
        if m and Path(m.group(1)).read_bytes() == Path(m.group(1).replace('-m0/', '/').replace('-hz/', '/').replace('kernels/m0/', 'kernels/orig/').replace('kernels/hz/', 'kernels/orig/').replace('kernels/hs/', 'kernels/orig/')).read_bytes():
            k += 2; continue
        out += toks[k:k + 2]; k += 2
    else: out.append(toks[k]); k += 1
print(' '.join(out))
