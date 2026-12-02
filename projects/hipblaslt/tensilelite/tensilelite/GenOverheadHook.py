# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""genoverhead (round3) generator hook: automatic fast-prologue / lean-epilogue
post-pass invoked by the TensileLite generator itself for matching solutions.

This wraps the already-validated asm transforms from round1 `prologue` and
round2 `tail` (genoverhead_fastpath_patch.py == prologue's patch_pro.py,
unmodified) as a step inside KernelWriterAssembly.getSourceFileString, so
the kernel the generator emits already has the fast path -- no human edits
any .s by hand. Guards are narrow (StreamK assembly kernels, gfx950); any
kernel whose label structure doesn't match (e.g. PGR1, grouped-gemm,
multi-wave) safely falls back to the generator's normal stock output.
"""
import os, subprocess, tempfile

_HOOK_DIR = os.path.dirname(os.path.abspath(__file__))
_FASTPATH_SCRIPT = os.path.join(_HOOK_DIR, "genoverhead_fastpath_patch.py")

GENOVERHEAD_FASTPATH_MODE = os.environ.get("GENOVERHEAD_FASTPATH_MODE", "fplce")
GENOVERHEAD_FASTPATH_ENABLE = os.environ.get("GENOVERHEAD_FASTPATH", "1") != "0"


def _eligible(kernel) -> bool:
  if not GENOVERHEAD_FASTPATH_ENABLE:
    return False
  if kernel.get("KernelLanguage") != "Assembly":
    return False
  isa = tuple(kernel.get("ISA", []))
  if isa[:2] != (9, 5):
    return False
  if kernel.get("TileProcessingStrategy", "") != "StreamK" and not kernel.get("StreamK", 0):
    return False
  if kernel.get("PrefetchGlobalRead", 0) not in (1, 2):
    return False
  return True


def apply_fastpath_hook(code: str, kernel) -> str:
  """Best-effort: run the validated fast-prologue transform on freshly
  generated assembly. Returns the transformed code, or the original code
  unchanged if the kernel is not eligible or the transform's label-based
  pattern search does not match this kernel's generated layout."""
  if not code or not _eligible(kernel):
    return code
  try:
    with tempfile.TemporaryDirectory() as td:
      src = os.path.join(td, "in.s")
      dst = os.path.join(td, "out.s")
      with open(src, "w") as f:
        f.write(code)
      r = subprocess.run(
          ["python3", _FASTPATH_SCRIPT, src, dst, GENOVERHEAD_FASTPATH_MODE],
          capture_output=True, text=True, timeout=30)
      if r.returncode != 0 or not os.path.exists(dst):
        return code
      with open(dst) as f:
        out = f.read()
      return out if out else code
  except Exception:
    return code
