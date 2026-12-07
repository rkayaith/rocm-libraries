"""Transplant explicit frozen assembly deltas; no emitter is invoked."""
from pathlib import Path
import re,json,hashlib,difflib,sys
sys.path.insert(0,'/workspace/patches')
import hazscan
W=Path('/workspace');F=Path('/prototypes/round8/casefix/kernels/hazard-fixed');D=W/'kernels';D.mkdir(exist_ok=True)
def load(n):return (F/('32_1280_4096-'+n+'.s')).read_text()
def sha(s):return hashlib.sha256(s.encode()).hexdigest()
def region(s):
 a=s.index('/* ===== s4096b fast path:');b=s.index('/* ===== end s4096b fast path;',a)
 return s[:a],s[a:b],s[b:]
def clean(s):return '\n'.join(l for l in s.splitlines() if not ('s_nop' in l and ('hazscan:' in l or 'm0fix:' in l)))+'\n'
def counts(s):
 issued=[];tag=None;out=[]
 for l in s.splitlines():
  m=re.match(r'/\* weights K tile (\d+)',l)
  if m:tag=('A',int(m[1]))
  m=re.match(r'/\* B \+ scales K tile (\d+)',l)
  if m:tag=('BS',int(m[1]))
  if 'compact MXSA panel' in l or 'MXSB panel bytes' in l:tag=('P',0)
  if l.startswith('buffer_load'):assert tag;issued.append(tag)
  m=re.search(r's_waitcnt vmcnt\(\d+\) // weights \+ B/scales of K tile (\d+)',l)
  if m:
   t=int(m[1]);positions=[i for i,x in enumerate(issued) if x in [('A',t),('BS',t),('P',0)]];assert positions
   n=len(issued)-max(positions)-1;assert n<=63
   l=re.sub(r'vmcnt\(\d+\)',f'vmcnt({n})',l);tag=None
  out.append(l)
 return '\n'.join(out)+'\n'
def save(name,parent,s,goal,donors=[]):
 p=D/(name+'.s');raw=D/(name+'-raw.s');raw.write_text(s)
 audit=hazscan.fix(raw,p);assert not audit['remaining'];raw.unlink()
 fixed=p.read_text();(D/(name+'.diff')).write_text(''.join(difflib.unified_diff(parent.splitlines(True),fixed.splitlines(True),fromfile='parent',tofile=name+'.s')))
 (D/(name+'.json')).write_text(json.dumps(dict(parent_sha256=sha(parent),source_sha256=sha(fixed),goal=goal,donors=donors,hazard_fix=audit),indent=2)+'\n')
 return fixed

def transplant(s,old,new,goal):
 # All changes come from adjacent frozen variants. Instructions defining wave
 # geometry and barriers remain those of the two-wave parent.
 a=clean(region(old)[1]).splitlines();b=clean(region(new)[1]).splitlines();lines=s.splitlines();offset=0
 for op,i,j,k,z in difflib.SequenceMatcher(None,a,b,autojunk=False).get_opcodes():
  if op=='equal':continue
  before=a[i:j];after=b[k:z]
  if any('fast path:' in x for x in before+after):continue
  # vmcnt depends on the two-wave instruction counts and is recomputed below.
  before=[x for x in before if not x.startswith('s_waitcnt vmcnt')];after=[x for x in after if not x.startswith('s_waitcnt vmcnt')]
  if not before and not after:continue
  if before:
   hits=[h for h in range(len(lines)-len(before)+1) if lines[h:h+len(before)]==before]
  else:
   left=a[max(0,i-2):i];right=a[j:j+2]
   hits=[h for h in range(len(lines)+1) if lines[max(0,h-len(left)):h]==left and lines[h:h+len(right)]==right]
  if not hits and not before:
   hits=[h for h in range(len(lines)+1) if lines[h:h+len(right)]==right]
  if not hits and not before:
   hits=[h for h in range(len(lines)+1) if lines[max(0,h-len(left)):h]==left]
  if len(hits)!=1:
   # Repeated descriptor increments occur once for each K tile. Use nearest
   # donor position with the accumulated displacement from preceding patches.
   assert hits,(goal,op,before,after)
   h=min(hits,key=lambda h:abs(h-(i+offset)))
  else:h=hits[0]
  lines[h:h+len(before)]=after;offset=h+len(after)-j
 return '\n'.join(lines)+'\n'

parent=load('s4096b_c2');prefix,s,suffix=region(parent);s=clean(s)
# Earlier chain used aw=pre. Keep that placement through every two-wave row.
for a,b,label in [('c3','c4','compact'),('c4','c5','scale'),('c5','c6','stores'),('c6','c7','epilogue')]:
 old=load('s4096b_'+a);new=load('s4096b_'+b)
 s=transplant(s,old,new,label)
 if label=='compact':
  s=s.replace('label_FP_Fallback:\n','label_FP_Fallback:\ns_trap 2 // compact scales have no generic fallback\n').replace('label_FP_Fallback_Pre:\n','label_FP_Fallback_Pre:\ns_trap 2\n')
  s=s.replace('s_lshr_b32 s94, s13, 1\n','s_lshr_b32 s94, s13, 0\n')
  s=s.replace('v_bfe_u32 v13, v0, 4, 2 // lane/16\n','v_bfe_u32 v13, v0, 4, 2 // lane/16\nv_lshrrev_b32 v101, 6, v0\nv_lshl_add_u32 v13, v101, 8, v13 // + 0x100*wave\n')
 if label=='scale':
  s=s.replace('v_lshlrev_b32 v16, 2, v101\n','v_lshlrev_b32 v16, 2, v101\nv_lshrrev_b32 v101, 6, v0\nv_lshl_add_u32 v16, v101, 11, v16 // + 0x800*wave\n')
 s=counts(s)
 fixed=save('m4096-'+label,parent,prefix+s+suffix,label,[sha(old),sha(new)])
 parent=fixed;prefix,s,suffix=region(parent);s=clean(s)
# Entry fill moves the existing A3/A4 blocks into the prologue immediately
# before the corresponding B3/B4 blocks, preserving the frozen wave geometry.
def move_block(s,pattern,endpattern,before):
 a=s.index(pattern);b=s.index(endpattern,a);block=s[a:b];s=s[:a]+s[b:];pos=s.index(before);return s[:pos]+block+s[pos:]
for t in [3,4]:
 marker=f'/* weights K tile {t} ->';a=s.index(marker);end=s.index('s_addc_u32 s89, s89, 0',a)+len('s_addc_u32 s89, s89, 0\n');block=s[a:end];s=s[:a]+s[end:];pos=s.index(f'/* B + scales K tile {t} ->');s=s[:pos]+block+s[pos:]
s=counts(s);fixed=save('m4096-entry',parent,prefix+s+suffix,'entry-fill');parent=fixed
# Prove the hand-patched result has the same executable fast-path instructions
# as the frozen two-wave final, excluding software-managed hazard padding.
_,frozen,_=region(load('s4096b_a_w2'))
def instructions(s):return [x.split('//')[0].strip() for x in clean(s).splitlines() if x and not x.startswith('/*')]
assert instructions(region(fixed)[1])==instructions(frozen),'two-wave reconstruction differs from frozen final'
(W/'specs/patch-complete.json').write_text(json.dumps(dict(frozen_two_wave_parent_sha256=sha(load('s4096b_a_w2')),reconstructed_sha256=sha(fixed),fast_path_instruction_match=True),indent=2)+'\n')
print('PATCH_CHAIN_DONE',flush=True)
