"""gate.py sample OUT.jsonl  : (host) sample amd-smi processes on GPU 4 every 2 s with owner uid, until killed.
   gate.py check OUT.jsonl   : foreign (uid != ours) KFD processes: max VRAM and GFX-ns growth -> PASS/FAIL."""
import json, os, subprocess, sys, time
mode, path = sys.argv[1], sys.argv[2]
CID = subprocess.run(['docker', 'inspect', '-f', '{{.Id}}', 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n512'], capture_output=True, text=True).stdout.strip()
if mode == 'sample':
    with open(path, 'a') as f:
        while True:
            try: d = json.loads(subprocess.run(['amd-smi', 'process', '-g', '5', '--json'], capture_output=True, text=True).stdout)
            except Exception: d = []
            rows = []
            for g in d:
                for r in g.get('process_list', []):
                    p = r.get('process_info')
                    if not isinstance(p, dict): continue
                    cg = ''
                    try:
                        uid = os.stat(f"/proc/{p['pid']}").st_uid
                        cg = open(f"/proc/{p['pid']}/cgroup").read().strip()[-90:]
                        if CID and CID in cg: uid = os.getuid()  # our task container
                    except OSError: uid = -1
                    rows.append(dict(pid=p['pid'], uid=uid, vram=p['memory_usage']['vram_mem']['value'], gfx_ns=p['usage']['gfx']['value'], cg=cg, name=p.get('name')))
            f.write(json.dumps(dict(t=time.time(), procs=rows)) + '\n'); f.flush()
            time.sleep(2)
me = os.getuid(); first, last, vmax, n, pids = {}, {}, 0, 0, set()
# amd-smi's per-GPU process list sometimes reports a process of another container that has no device node of GPU 4
# (seen: the l512 container, GPU 5 + 7 only). Such a process cannot run on GPU 4: excluded, and listed.
GPU4_NODES = {'/dev/dri/renderD168', '/dev/dri/card40'}
nodev, cache = set(), {}
def can_use_gpu4(cg):
    import re
    m = re.search(r'docker-([0-9a-f]{64})\.scope', cg or '')
    if not m: return True
    cid = m.group(1)
    if cid not in cache:
        out = subprocess.run(['docker', 'inspect', '-f', '{{range .HostConfig.Devices}}{{.PathOnHost}} {{end}}', cid], capture_output=True, text=True).stdout.split()
        cache[cid] = (not out and True) or bool(GPU4_NODES & set(out)) or '/dev/dri' in out
    return cache[cid]
for line in open(path):
    d = json.loads(line); n += 1
    for r in d['procs']:
        if r['uid'] == me: continue
        if not can_use_gpu4(r.get('cg')):
            nodev.add((r['pid'], r.get('cg', '')[-80:-6])); continue
        pids.add(r['pid']); vmax = max(vmax, r['vram']); first.setdefault(r['pid'], r['gfx_ns']); last[r['pid']] = r['gfx_ns']
growth = max([last[k] - first[k] for k in last] or [0])
ok = vmax == 0 and growth == 0
if nodev: print('excluded (container without GPU 4 device nodes):', sorted(nodev))
print(f'GATE samples={n} foreign_pids={len(pids)} foreign_vram_max={vmax} foreign_gfx_ns_growth={growth} -> {"PASS" if ok else "FAIL"}')
