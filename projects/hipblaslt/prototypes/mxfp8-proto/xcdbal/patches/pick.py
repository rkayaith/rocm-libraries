"""pick.py GEN [OUTDIR]: copy each generated kernel .s of tl/GEN to OUTDIR/GEN-<short>.s (MT, MI, MIWT, PGR, PLR)."""
import glob, re, shutil, sys
from pathlib import Path
gen = sys.argv[1]; out = Path(sys.argv[2] if len(sys.argv) > 2 else 'kernels'); out.mkdir(exist_ok=True)
for f in sorted(glob.glob(f'tl/{gen}/1_BenchmarkProblems/*/00_Final/caches/*/source/build_tmp/SOURCE/assembly/*.s')):
    t = Path(f).read_text()
    m = re.search(r'\.amdhsa_kernel (\S+)', t)
    if not m: continue
    n = m.group(1)
    g = lambda p: (re.search(p, n) or [None])[0]
    short = '_'.join(x for x in (g(r'MT\d+x\d+x\d+'), g(r'MI\d+x\d+x\d+'), g(r'MIWT\d+_\d+'), g(r'PGR\d'), g(r'PLR\d'), g(r'_WG\d+_\d+_\d+')) if x)
    dst = out / f'{gen}-{short.replace("__", "_")}.s'; shutil.copy(f, dst)
    print(dst)
