# capinfo.py CAPDIR: kernarg pointer words and replay-owned buffer sizes of a capture
import sys; sys.path.insert(0, 'asmlab/scripts'); import lab
c = lab.Capture(sys.argv[1])
print([(o, k, key) for o, k, key, _ in c.words])
for o, k, key, _ in c.words:
    if k == 'buf':
        b = c.buf_bytes(key); print('buf', key, 'offset', o, 'bytes', len(b), 'nonzero', int((b != 0).sum()))
