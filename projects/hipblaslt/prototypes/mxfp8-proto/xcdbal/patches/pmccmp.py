"""pmccmp.py LABEL...: (cwd = task root) side-by-side derived store/load-path metrics from results/pmc/LABEL (pmc2.sh groups).
Per-XCD cycles = GRBM_GUI_ACTIVE / 8; per-channel = /128 (16 L2 channels x 8 XCDs); per-CU = /256."""
import csv, glob, statistics, sys
from collections import defaultdict

def load(root):
    vals = {}
    for p in glob.glob(root + '/**/*counter_collection.csv', recursive=True):
        d = defaultdict(lambda: defaultdict(float))
        for r in csv.DictReader(open(p)):
            d[int(r['Dispatch_Id'])][r['Counter_Name']] += float(r['Counter_Value'])
        ks = sorted(d)[3:]
        for c in {c for k in ks for c in d[k]}:
            vals[c.replace('_sum', '')] = statistics.median(d[k][c] for k in ks)
    return vals

rows = [
    ('kernel cycles (per XCD)', lambda v: v['GRBM_GUI_ACTIVE'] / 8),
    ('L2 read req (M, 128 B)', lambda v: v['TCC_READ'] / 1e6),
    ('L2 write req (M, 64 B)', lambda v: v['TCC_WRITE'] / 1e6),
    ('L2 read hit rate', lambda v: 1 - v['TCC_EA0_RDREQ'] / v['TCC_READ']),
    ('EA read MB', lambda v: v['TCC_EA0_RDREQ'] * 128 / 1e6),
    ('EA write MB', lambda v: v['TCC_EA0_WRREQ'] * 64 / 1e6),
    ('EA read latency (cyc)', lambda v: v['TCC_EA0_RDREQ_LEVEL'] / v['TCC_EA0_RDREQ']),
    ('EA write latency (cyc)', lambda v: v['TCC_EA0_WRREQ_LEVEL'] / v['TCC_EA0_WRREQ']),
    ('TCP->L2 read latency (cyc)', lambda v: v['TCP_TCC_READ_REQ_LATENCY'] / v['TCP_TCC_READ_REQ']),
    ('TCP->L2 write latency (cyc)', lambda v: v['TCP_TCC_WRITE_REQ_LATENCY'] / v['TCP_TCC_WRITE_REQ']),
    ('L2 busy / channel cycles', lambda v: v['TCC_BUSY'] / v['TCC_CYCLE']),
    ('L2 tag stall / channel cycles', lambda v: v['TCC_TAG_STALL'] / v['TCC_CYCLE']),
    ('L2 input-buffer stall / ch cyc', lambda v: v['TCC_IB_STALL'] / v['TCC_CYCLE']),
    ('EA wr DRAM credit stall / ch cyc', lambda v: v['TCC_EA0_WRREQ_DRAM_CREDIT_STALL'] / v['TCC_CYCLE']),
    ('EA wr stall / ch cyc', lambda v: v['TCC_EA0_WRREQ_STALL'] / v['TCC_CYCLE']),
    ('EA rd DRAM credit stall / ch cyc', lambda v: v['TCC_EA0_RDREQ_DRAM_CREDIT_STALL'] / v['TCC_CYCLE']),
    ('L2 normal evict (M)', lambda v: v['TCC_NORMAL_EVICT'] / 1e6),
    ('L2 writeback (M)', lambda v: v['TCC_WRITEBACK'] / 1e6),
    ('TCP pending stall / CU / kernel cyc', lambda v: v['TCP_PENDING_STALL_CYCLES'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('TCP TCR stall / CU / kernel cyc', lambda v: v['TCP_TCR_TCP_STALL_CYCLES'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('TCP TA data stall / CU / kernel cyc', lambda v: v['TCP_TCP_TA_DATA_STALL_CYCLES'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('TCP UTCL1 inflight-max stall / CU', lambda v: v['TCP_UTCL1_STALL_INFLIGHT_MAX'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('TCP RFIFO stall / CU', lambda v: v['TCP_RFIFO_STALL_CYCLES'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('SQ wr TA data FIFO full (per CU cyc)', lambda v: v['SQ_VMEM_WR_TA_DATA_FIFO_FULL'] / 256),
    ('TD busy / CU / kernel cyc', lambda v: v['TD_TD_BUSY'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
    ('TD TC stall / CU / kernel cyc', lambda v: v['TD_TC_STALL'] / 256 / (v['GRBM_GUI_ACTIVE'] / 8)),
]
labs = sys.argv[1:]
data = {l: load(f'results/pmc/{l}') for l in labs}
print(f"{'':38s}" + ''.join(f'{l:>12s}' for l in labs))
for name, f in rows:
    out = []
    for l in labs:
        try: x = f(data[l]); out.append(f'{x:12.3f}' if abs(x) < 100 else f'{x:12.0f}')
        except (KeyError, ZeroDivisionError): out.append(f'{"-":>12s}')
    print(f'{name:38s}' + ''.join(out))
