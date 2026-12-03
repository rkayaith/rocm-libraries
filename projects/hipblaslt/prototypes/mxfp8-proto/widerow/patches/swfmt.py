# swfmt.py: shapes/strides of the FlyDSL fixture scale tensors vs the hipb_mm expanded SW (debug for CS=1)
import sys, torch
sys.path.insert(0, '/workspace/asmlab/scripts')
import fixture
fixture.setup_environment()
fc, fr, fref, finfo = fixture.build('flydsl', 'probe', 1)
r = fr(0)
for k, v in r.items():
    print(k, tuple(v.shape), v.stride(), v.dtype, v.is_contiguous())
sw = r['SW'].contiguous().view(torch.uint8)
print('SW first row bytes', sw.flatten()[:16].tolist(), 'row1', sw.flatten()[160:176].tolist())
