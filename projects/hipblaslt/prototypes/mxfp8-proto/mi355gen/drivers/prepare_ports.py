# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re
W=Path(__file__).resolve().parents[1]
rows=json.loads((W.parent/'chainset/specs/merged-manifest.json').read_text())
notes={
(1152,32):'The destination has four waves, versus the current one-wave final, and retains four-way split K rather than the final five-way split K (grid 200). With 32x32 output, each wave owns an 16x16 quadrant and computes fewer accumulators; every output lane map, scale byte selector and partial offset must change. Fixed five-K-tile straight-line scheduling assumes the current split size and cannot be copied into a four-way partition of K=5120 (five DepthU256 steps versus four for the final five-way partition). Last-arrival reduction and XCD grouping are transferable, but wave and split arrival coordination must cover all four waves. Compact scales still have one weight-scale row per 32 weights; two weight-side waves share that row. Non-temporal output is selected in the vLLM name, while the current final uses plain output; preserve this as an explicitly ported choice.',
(1792,32):'Four waves replace the current one-wave tile. The current final keeps four-way split K (grid 224); that split count is compatible, but wave-local accumulator layout, partial addressing, lane masks and arrival synchronization must change for four 16x16 quadrants. Each 32-weight block has a shared scale row across its two weight-side waves. Whole-K scale preload and register-weight buffering remain possible. Last-arrival election must occur after all four waves publish their partials. The final switches only the partial-store hint to plain after retaining non-temporal BF16 output; destination vLLM nt agrees on output but does not supply our reduction protocol.',
(4096,128):'The exact vLLM tile is TL MT32x64x128, four waves (MIWaveGroup [2,2], MIWaveTile [1,2]); the current final is MT32x64x256, two waves ([2,1], [1,4]). The exact destination is rejected by the pinned generator because DepthU128 requires a wave-tile dimension of at least three MFMA tiles, while this layout is [1,2]; the generator needs that dual-period case supported before it can provide this starting point. DepthU is halved, so the current five-step K loop becomes ten steps and the three/four-step register lookahead and LDS ring must be rescheduled. Each wave has fewer accumulator elements, so the permlane16 swap and two 16-byte stores cannot be copied as written; derive coalesced stores from the four-wave 16x32 mapping. Pairing the two 64-token tiles that share weights on an XCD remains valid. Scale-panel extent stays K/32=40 bytes per compact weight block; token-scale panel addressing changes across the additional token-side wave. The full-K LDS allocation is not inherently blocked, but current immediates and partial lgkm waits depend on the old layout.',
(5120,32):'vLLM is MT32x32x512, two waves; current final is MT32x32x256, two waves. The pinned combined branch generated the desired DepthU512 tile and it passed the strict FP32 probe on GPU 6; the expected generator blocker is absent for this configuration. Four DepthU512 iterations replace eight DepthU256 iterations; scale panels double per K tile, register-weight buffering must hold the corresponding twice-sized tile, and cross-tile LDS prefetch/activation lookahead must be retimed. Current lookahead keeps four 256-K tiles ahead, equivalent to two destination 512-K tiles, while all-K activation LDS storage still covers 2048 elements. Compact-scale and whole-K token-scale panels retain their logical extent; update lane offsets and MFMA operand selectors. The specialized prologue, preloaded kernarg loads and alpha=1 epilogue guard all need regenerated immediates and resource counts.'}
out=[];md=['# Task E: port requirements','', 'Dimensions below use hipBLASLt M=weight rows, N=tokens and K=reduction; PyTorch output is Y[N,M]. Lists describe the current retained final, without building replacement kernels.','']
for r in rows:
 key=(r['M'],r['N'])
 if key not in notes:continue
 opts=[q for q in r['path_rows'] if q['label'] not in ['prod',r['path_rows'][1]['label'],r['path_rows'][2]['label']]]
 dest=next(x for x in json.loads((W/'specs/generation-manifest.json').read_text()) if (x['M'],x['N'])==key)
 for q in opts:
  for field in ['description','original_description']:
   if field in q:q[field]=re.sub(r'\[(`[^`]+`)\]\(#[^)]+\)',r'\1',q[field])
  if q['label']=='nt1792_p-alt':q['description']='`output-store-hint`: plain partial stores (output stores stay non-temporal)'
 item=dict(M=r['M'],N=r['N'],K=r['K'],current_final=r['final'],flydsl=dest['flydsl'],required_port_steps=opts,layout_constraints=notes[key]);out.append(item)
 md += [f"## M={r['M']} N={r['N']} K={r['K']}",'',f"Destination: `{dest['flydsl']['kernelName']}`. Current final: `{r['final']}`.",'']
 for q in opts:md.append('- '+q.get('description',q.get('original_description','')).lstrip('+ ')+f" (current row `{q['label']}`).")
 md+=['',notes[key],'']
(W/'specs/port-lists.json').write_text(json.dumps(out,indent=2)+'\n');(W/'PORTS.md').write_text('\n'.join(md))
