"""trace2: deep ATT analysis of warm dispatches (rocprofv3 1.3.2 + rocprof-trace-decoder 0.1.6).

Usage: att_deep.py <out.json> <ui_output dir> [<ui_output dir> ...]
Dirs may mix kernels (FlyDSL and the Tensile combined kernel) and target CUs; each dir is
one dispatch. Kernel is identified from occupancy.json "dispatches".

Per dispatch:
  * occupancy.json (only selected shader engines): every wave's start/end -> per-WG launch time,
    end time, SE, CU, XCD (= SE // 4). t0 = earliest wave start in the dispatch.
  * se*_sm*_sl*_wv*.json (instruction trace, target CU only): phase marks per wave, vmem
    issue/retire timeline. A vmem op is retired at the release of the first
    `s_waitcnt vmcnt(N)` that requires it (in-order counter; loads, stores and atomics all
    count on gfx9). Release = wait issue + its duration. Exposed latency of a wait that
    stalled > STALL cycles = release - issue time of the youngest op it retired.
Clock: per-SE shader cycles -> ns via realtime.json (100 MHz reference), as asm's att_timeline.
"""
import glob
import json
import re
import statistics
import sys
from collections import defaultdict

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from att_summary import klass  # noqa: E402

STALL = 40  # cycles; waits shorter than this are not "exposed"
LANES = 64
WIDTH = {"dword": 4, "dwordx2": 8, "dwordx3": 12, "dwordx4": 16, "ubyte": 1, "sbyte": 1,
         "ushort": 2, "sshort": 2, "short": 2, "byte": 1}


def vmem_bytes(asm):
    m = re.match(r"(buffer|global)_(load|store|atomic)_?(\w+)?", asm)
    if not m:
        return None
    op = m.group(2)
    suf = (m.group(3) or "").split()[0]
    for k in sorted(WIDTH, key=len, reverse=True):
        if suf.endswith(k):
            return op, WIDTH[k] * LANES
    if op == "atomic":
        return op, 4 * LANES
    return op, 4 * LANES


def load_dispatch(d):
    occ = json.load(open(f"{d}/occupancy.json"))
    names = occ["dispatches"]
    rt = json.load(open(f"{d}/realtime.json"))
    conv = {}
    for se, pts in rt.items():
        if se.startswith("SE") and isinstance(pts, list):
            (s0, r0), (s1, r1) = pts[0], pts[-1]
            conv[int(se[2:])] = (s0, r0 * 10.0, (s1 - s0) / ((r1 - r0) * 10.0))
    ns = lambda se, t: conv[se][1] + (t - conv[se][0]) / conv[se][2]  # noqa: E731
    ghz = statistics.median(c[2] for c in conv.values())
    # occupancy: pair start/end per (se, cu, simd, wave_id)
    waves = []
    open_ = {}
    kid = None
    for se in range(32):
        for t, cu, simd, wid, start, k, *_ in sorted(occ.get(str(se), [])):
            kid = k
            key = (se, cu, simd, wid)
            if start:
                open_[key] = t
            elif key in open_:
                waves.append((se, cu, simd, ns(se, open_.pop(key)), ns(se, t)))
    name = names.get(str(kid), "?")
    kern = "flydsl" if "flydsl" in name.lower() or "bmm_a8w8" in name else ("single_buffer" if "single_buffer" in d else ("quarter" if "att-quarter" in d else "four_final"))
    if "/c-cu" in d:  # TensileLite client runs (att_client.sh): solution order is MO33 then MO26
        disp = sorted(int(x.rsplit("_", 1)[1]) for x in glob.glob(d.rsplit("/", 1)[0] + "/ui_output*"))
        first = int(d.rsplit("_", 1)[1]) == disp[0]
        kern = "client-" + ("ring3+reduce (MO33)" if first else "fplc+ring3+reduce (MO26)")
    t0 = min(w[3] for w in waves)
    # WG = waves on one CU starting within 40 ns (one WG per CU in both kernels)
    wgs = defaultdict(list)
    for se, cu, simd, b, e in waves:
        wgs[(se, cu)].append((b - t0, e - t0))
    wg = []
    for (se, cu), ws in wgs.items():
        ws.sort()
        groups = [[ws[0]]]
        for w in ws[1:]:
            (groups[-1].append(w) if w[0] - groups[-1][0][0] < 40 else groups.append([w]))
        for g in groups:
            wg.append({"se": se, "xcd": se // 4, "cu": cu, "start": min(x[0] for x in g),
                       "end": max(x[1] for x in g), "nwaves": len(g)})
    # instruction traces
    code = {r[2]: r[0] for r in (json.load(open(f"{d}/code.json"))["code"] or [])}
    traced = []
    for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
        se = int(re.search(r"se(\d+)_", f).group(1))
        w = json.load(open(f))["wave"]
        if len(w["instructions"]) < 50:
            continue
        T = lambda t: ns(se, t) - t0  # noqa: E731
        marks = {}
        pend = []  # outstanding vmem: (issue ns, bytes, op, asm)
        events = []  # (issue, retire, bytes, op, asm)
        waits = []
        for t, typ, st, dur, idx in w["instructions"]:
            a = code.get(idx, "?")
            k = klass(a)
            marks.setdefault("first " + k, T(t))
            marks["last " + k] = T(t)
            vb = vmem_bytes(a)
            if vb:
                pend.append((T(t), vb[1], vb[0], a))
            m = re.match(r"s_waitcnt.*vmcnt\((\d+)\)", a)
            if m:
                n = int(m.group(1))
                rel = T(t + dur)
                retired = pend[:max(0, len(pend) - n)]
                pend = pend[len(retired):]
                for p in retired:
                    events.append((p[0], rel, p[1], p[2], p[3]))
                if retired and dur > STALL:
                    waits.append({"t": T(t), "release": rel, "stall_ns": dur / ghz,
                                  "youngest_issue": retired[-1][0], "latency": rel - retired[-1][0],
                                  "oldest_issue": retired[0][0], "n": len(retired),
                                  "kind": retired[-1][2], "asm": retired[-1][3][:60],
                                  "wait": a})
        end = T(w["end"])
        for p in pend:  # never waited: retire at wave end
            events.append((p[0], end, p[1], p[2], p[3]))
        traced.append({"se": se, "cu": w["cu"], "simd": w["simd"], "begin": T(w["begin"]), "end": end,
                       "marks": marks, "events": events, "waits": waits})
    return {"dir": d, "kernel": kern, "name": name, "ghz": ghz, "wgs": wg, "traced": traced}


def pct(v, p):
    v = sorted(v)
    return v[min(len(v) - 1, int(round(p / 100 * (len(v) - 1))))]


def summarize(ds, kern):
    out = {}
    D = [d for d in ds if d["kernel"] == kern]
    # --- dispatch / occupancy (all WGs) ---
    occ = []
    for d in D:
        real = [g for g in d["wgs"] if g["end"] - g["start"] > 300]  # drop FlyDSL xcd-padding WGs
        st = [g["start"] for g in real]
        en = [g["end"] for g in real]
        per_xcd = defaultdict(list)
        for g in real:
            per_xcd[g["xcd"]].append(g)
        cus_per_se = defaultdict(set)
        for g in real:
            cus_per_se[g["se"]].add(g["cu"])
        occ.append({
            "wgs": len(real), "padding_wgs": len(d["wgs"]) - len(real),
            "launch_p50": statistics.median(st), "launch_max": max(st),
            "end_min": min(en), "end_p50": statistics.median(en), "end_max": max(en),
            "dur_p50": statistics.median(g["end"] - g["start"] for g in real),
            "per_xcd": {x: {"n": len(v), "launch_max": max(g["start"] for g in v),
                            "end_max": max(g["end"] for g in v)} for x, v in sorted(per_xcd.items())},
            "wgs_per_se": sorted(len(v) for v in cus_per_se.values()),
            "ses": len(cus_per_se)})
    out["dispatch"] = occ
    # --- per-wave phases (traced) ---
    ph = defaultdict(list)
    for d in D:
        for w in d["traced"]:
            m = w["marks"]
            if "first vmem->lds" not in m or "first mfma" not in m:
                continue
            b = w["begin"]
            ph["launch"].append(b)
            ph["prologue"].append(m["first vmem->lds"] - b)
            ph["first-data"].append(m["first mfma"] - m["first vmem->lds"])
            ph["mfma-span"].append(m["last mfma"] - m["first mfma"])
            ph["post-mfma"].append(w["end"] - m["last mfma"])
            ph["total"].append(w["end"] - b)
            ph["end"].append(w["end"])
            loads = [e for e in w["events"] if e[3] == "load"]
            ph["last-load-issue"].append(max(e[0] for e in loads) - b)
            ph["n-loads"].append(len(loads))
            ph["load-bytes"].append(sum(e[2] for e in loads))
    out["phases_p50"] = {k: statistics.median(v) for k, v in ph.items()}
    # post-MFMA sub-phases for waves that issue the split-K atomic; "last" = loads after the atomic
    sub = defaultdict(lambda: defaultdict(list))
    for d in D:
        for w in d["traced"]:
            m = w["marks"]
            if "last mfma" not in m:
                continue
            lm = m["last mfma"]
            ev = sorted(w["events"])
            at = [e for e in ev if e[3] == "atomic" and e[0] > lm]
            if not at:
                continue
            at = at[0]
            ps = [e for e in ev if e[3] == "store" and lm < e[0] < at[0]]
            post_ld = [e for e in ev if e[3] == "load" and e[0] > at[0]]
            outst = [e for e in ev if e[3] == "store" and e[0] > at[1]]
            cls = "last" if post_ld else "nonlast"
            S = sub[cls]
            S["lastmfma->partial store"].append((ps[0][0] if ps else at[0]) - lm)
            S["partial store->atomic issue"].append(at[0] - (ps[0][0] if ps else at[0]))
            S["atomic issue->return"].append(at[1] - at[0])
            if post_ld:
                S["atomic return->partials loaded"].append(max(e[1] for e in post_ld) - at[1])
                S["partials loaded->first out store"].append((outst[0][0] if outst else w["end"]) - max(e[1] for e in post_ld))
                S["first out store->end"].append(w["end"] - (outst[0][0] if outst else w["end"]))
            else:
                S["atomic return->end"].append(w["end"] - at[1])
            S["launch"].append(w["begin"])
            S["prologue"].append(m["first vmem->lds"] - w["begin"])
            S["first-data"].append(m["first mfma"] - m["first vmem->lds"])
            S["mfma-span"].append(lm - m["first mfma"])
            S["last mfma"].append(lm)
            S["post-mfma total"].append(w["end"] - lm)
            S["end"].append(w["end"])
    out["post_sub_p50"] = {c: {k: statistics.median(v) for k, v in S.items()} | {"n": len(S["end"])}
                           for c, S in sub.items()}
    out["tail"] = [o["end_max"] - o["end_p50"] for o in occ]
    out["phases_n"] = len(ph["total"])
    # --- exposed latency per wait class ---
    lat = defaultdict(list)
    for d in D:
        for w in d["traced"]:
            for i, x in enumerate(w["waits"]):
                key = x["kind"] + ("-first" if i == 0 else "")
                lat[key].append((x["latency"], x["stall_ns"], x["n"]))
    out["exposed_waits"] = {k: {"count": len(v), "latency_p50": statistics.median(a for a, _, _ in v),
                                "stall_p50": statistics.median(b for _, b, _ in v),
                                "ops_p50": statistics.median(c for _, _, c in v)} for k, v in lat.items()}
    # first load issue -> its retirement (first data), per wave
    fl = []
    for d in D:
        for w in d["traced"]:
            ld = sorted(e for e in w["events"] if e[3] == "load")
            if ld:
                fl.append(ld[0][1] - ld[0][0])
    out["first_load_latency_p50"] = statistics.median(fl) if fl else None
    # --- bytes in flight per traced wave over time (100 ns bins), per-wave mean over traced waves ---
    bins = defaultdict(float)
    nw = 0
    peak = []
    for d in D:
        for w in d["traced"]:
            nw += 1
            ev = [(e[0], e[1], e[2]) for e in w["events"] if e[3] == "load"]
            # peak
            pts = sorted([(a, b_) for a, _, b_ in ev] + [(r, -b_) for _, r, b_ in ev])
            cur = mx = 0
            for _, db in pts:
                cur += db
                mx = max(mx, cur)
            peak.append(mx)
            for a, r, b_ in ev:
                for k in range(int(a // 100), int(r // 100) + 1):
                    lo, hi = max(a, k * 100), min(r, (k + 1) * 100)
                    if hi > lo:
                        bins[k] += b_ * (hi - lo) / 100
    out["inflight_peak_bytes_per_wave_p50"] = statistics.median(peak) if peak else None
    out["inflight_kb_per_wave_by_100ns"] = {k * 100: round(v / nw / 1024, 1) for k, v in sorted(bins.items())}
    out["traced_waves"] = nw
    out["scope"] = "Selected shader-engine occupancy and target-CU instruction traces only; no GPU-wide extrapolation."
    return out


def main():
    ds = [load_dispatch(d) for d in sys.argv[2:]]
    kinds = sorted({d["kernel"] for d in ds})
    res = {k: summarize(ds, k) for k in kinds}
    res["dirs"] = [(d["dir"], d["kernel"], round(d["ghz"], 3)) for d in ds]
    # raw per-WG data for plots
    res["wgs"] = {d["dir"]: d["wgs"] for d in ds}
    res["traced"] = {d["dir"]: [{k: v for k, v in w.items() if k != "events"} for w in d["traced"]] for d in ds}
    json.dump(res, open(sys.argv[1], "w"), indent=1)
    for k in kinds:
        r = res[k]
        print(f"== {k}: traced waves {r['traced_waves']}")
        print(" phases p50 ns:", {a: round(b) for a, b in r["phases_p50"].items()})
        for o in r["dispatch"]:
            print(" dispatch:", {a: (round(b) if isinstance(b, float) else b) for a, b in o.items() if a != "per_xcd"})
        print(" post-MFMA sub-phases p50:", json.dumps({c: {a: round(b) for a, b in v.items()} for c, v in r["post_sub_p50"].items()}, indent=None))
        print(" tail (end_max - end_p50) per dispatch:", [round(x) for x in r["tail"]])
        print(" exposed waits:", json.dumps({a: {x: round(y) for x, y in b.items()} for a, b in r["exposed_waits"].items()}))
        print(" first load latency p50:", round(r["first_load_latency_p50"] or 0),
              " peak in-flight KB/wave p50:", round((r["inflight_peak_bytes_per_wave_p50"] or 0) / 1024, 1))
        print(" scope:", r["scope"])


if __name__ == "__main__":
    main()
