from pathlib import Path
import json,copy,re,hashlib,difflib
from native128 import transform
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=rs[0];raw=(W/'inputs'/(r['shape']+'-'+r['final']+'.s')).read_text();marker=raw.index('/* ===== m128c specialized fast path');end=raw.index('label_SP_Generic:',marker);region=raw[marker:end];mfs=list(re.finditer(r'^v_mfma[^\n]*\n',region,re.M));out=[];last=0;changed=0
for k in range(0,len(mfs),8):
 first=mfs[k];e=mfs[k+7].end();pre=region[last:first.start()];d=pre.find('ds_read');buf=pre.find('buffer_load',d)
 if buf>=0:
  comment=pre.rfind('/* ',d,buf);assert comment>=0
  gr=pre[comment:];pre=pre[:d]+gr+pre[d:comment];changed+=1
 out.append(pre+region[first.start():e]);last=e
out.append(region[last:]);raw_no=raw[:marker]+''.join(out)+raw[end:];t,a=transform(raw_no);assert changed or len(mfs)==32
p=W/'kernels'/(r['shape']+'-final_without_copy_issue_order.s');p.write_text(t);(W/'inputs'/(r['shape']+'-final_without_copy_issue_order.raw.s')).write_text(raw_no)
final=W/next(q['kernel_path'] for q in r['path_rows'] if q['label']==r['final'])
def ins(s):
 s=re.sub(r'/\*.*?\*/','',s,flags=re.S);s=re.sub(r'//[^\n]*','',s);return [l.strip() for l in s.splitlines() if l.strip()]
assert ins(final.read_text())==ins(t),'native preservation did not eliminate the old copy-order distinction'
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='final_without_copy_issue_order';z=v['spec'].split(':');z[0]=v['label']+'='+z[0].split('=')[1];z[1]='/workspace/'+str(p.relative_to(W));v['spec']=':'.join(z);v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();r['variants'].append(v)
# Retain removed rows as timed controls; path attribution omits the duplicate.
r['path_rows']=[q for q in r['path_rows'] if q['label']!='m128b_rbi'];r['removed_rows']=[dict(label='m128b_rbi',description='copy-issue-order: native operand prefetch and global spreading now determine the ordering in every replacement row',final_control='final_without_copy_issue_order',equivalent_final_instruction_stream=True,original_final_reordered_groups=changed)]
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');aud=json.loads((W/'specs/preservation-audit.json').read_text());aud.append(dict(label=v['label'],source_sha256=hashlib.sha256(raw_no.encode()).hexdigest(),**a));(W/'specs/preservation-audit.json').write_text(json.dumps(aud,indent=2)+'\n');p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(raw_no.splitlines(True),t.splitlines(True),fromfile='final-without-copy-issue-order.raw.s',tofile=p.name)))
print('FINAL_REMOVAL_CONTROL',changed)
