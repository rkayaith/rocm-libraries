# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Fetch only selected tensors of the public deepseek-ai/DeepSeek-V3 FP8 checkpoint with HTTP range requests
(safetensors header + the tensors' byte ranges; no whole shard). Output: real/<tensor>.bin raw bytes + real/manifest.json."""
import json, struct, urllib.request, hashlib
from pathlib import Path
REPO = 'https://huggingface.co/deepseek-ai/DeepSeek-V3/resolve/main/'
SHARD = 'model-00001-of-000163.safetensors'
NAMES = ['model.layers.0.mlp.gate_proj.weight', 'model.layers.0.mlp.gate_proj.weight_scale_inv',
         'model.layers.0.mlp.up_proj.weight', 'model.layers.0.mlp.up_proj.weight_scale_inv']
out = Path(__file__).resolve().parents[1] / 'real'; out.mkdir(exist_ok=True)


def get(lo, hi):
    req = urllib.request.Request(REPO + SHARD, headers={'Range': f'bytes={lo}-{hi - 1}'})
    with urllib.request.urlopen(req, timeout=600) as r:
        assert r.status == 206, r.status
        b = r.read()
    assert len(b) == hi - lo, (len(b), hi - lo)
    return b


n = struct.unpack('<Q', get(0, 8))[0]
hdr = json.loads(get(8, 8 + n)); base = 8 + n
man = {'repo': 'deepseek-ai/DeepSeek-V3', 'shard': SHARD, 'header_bytes': 8 + n, 'tensors': {}}
for name in NAMES:
    t = hdr[name]; lo, hi = t['data_offsets']
    b = get(base + lo, base + hi)
    (out / f'{name}.bin').write_bytes(b)
    man['tensors'][name] = dict(dtype=t['dtype'], shape=t['shape'], bytes=hi - lo, sha256=hashlib.sha256(b).hexdigest())
    print(name, t['dtype'], t['shape'], hi - lo, flush=True)
man['total_bytes'] = man['header_bytes'] + sum(v['bytes'] for v in man['tensors'].values())
(out / 'manifest.json').write_text(json.dumps(man, indent=1))
print('total bytes', man['total_bytes'])
