"""gate.py sample OUT.jsonl  : (host) sample amd-smi processes on GPU 6 every 2 s with owner uid, until killed.
   gate.py check OUT.jsonl   : foreign (uid != ours) KFD processes: max VRAM and GFX-ns growth -> PASS/FAIL."""
import json, os, subprocess, sys, time
mode, path = sys.argv[1], sys.argv[2]
CID = subprocess.run(['docker', 'inspect', '-f', '{{.Id}}', 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128'], capture_output=True, text=True).stdout.strip()
if mode == 'sample':
    ours = set()
    with open(path, 'a') as f:
        while True:
            try: d = json.loads(subprocess.run(['amd-smi', 'process', '-g', '6', '--json'], capture_output=True, text=True).stdout)
            except Exception: d = []
            rows = []
            try: ours |= set(int(x) for x in subprocess.run(['docker', 'top', 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128', '-eo', 'pid'], capture_output=True, text=True).stdout.split()[1:])
            except Exception: pass   # ours: every pid seen in the task container during this run (also after it exits)
            for g in d:
                for r in g.get('process_list', []):
                    p = r.get('process_info')
                    if not isinstance(p, dict): continue
                    try:
                        uid = os.stat(f"/proc/{p['pid']}").st_uid
                        if CID and CID in open(f"/proc/{p['pid']}/cgroup").read(): uid = os.getuid()  # our task container
                    except OSError: uid = -1
                    if p['pid'] in ours: uid = os.getuid()
                    rows.append(dict(pid=p['pid'], uid=uid, vram=p['memory_usage']['vram_mem']['value'], gfx_ns=p['usage']['gfx']['value']))
            f.write(json.dumps(dict(t=time.time(), procs=rows)) + '\n'); f.flush()
            time.sleep(2)
me = os.getuid(); first, last, vmax, n, pids = {}, {}, 0, 0, set()
for line in open(path):
    d = json.loads(line); n += 1
    for r in d['procs']:
        if r['uid'] == me: continue
        pids.add(r['pid']); vmax = max(vmax, r['vram']); first.setdefault(r['pid'], r['gfx_ns']); last[r['pid']] = r['gfx_ns']
growth = max([last[k] - first[k] for k in last] or [0])
ok = vmax == 0 and growth == 0
print(f'GATE samples={n} foreign_pids={len(pids)} foreign_vram_max={vmax} foreign_gfx_ns_growth={growth} -> {"PASS" if ok else "FAIL"}')
