# Generator used for APPROVAL-0308. R pointed at the session scratch folder holding the per-subject edits (now in ./edits/; calc = ap_calculus.py).
import json,glob,hashlib,copy,sys
R='/tmp/claude-0/s/620054873945/scratchpad/rem/'
D='/home/user/Cramapple/scripts/content-seed/'
SRC={'ap_statistics':['cheat-sheet-statistics-v3-2026-12-15'],'ap_physics_1':['cheat-sheet-physics-1-v3-2026-12-15'],
'ap_calculus_ab':['cheat-sheet-calc-ab-v3-2026-12-14'],'ap_calculus_bc':['cheat-sheet-calc-bc-v3-2026-12-15'],
'ap_precalculus':['cheat-sheet-precalc-v3-2026-12-15'],'ap_biology':['cheat-sheet-bio-v3-2026-12-15'],
'ap_chemistry':['cheat-sheet-unit1-v3-2026-11-21']+[p.rstrip('/').split('/')[-1] for p in glob.glob(D+'cheat-sheet-chem-u*-v3-2026-11-21/')]}
E=[]
for d in ['ap_statistics','ap_physics_1','calc','ap_precalculus','ap_biology','ap_chemistry']:
  g={}; exec(open(R+d+'/edits.py').read(),g); E+= [tuple(x) for x in g['E']]
  for x in g.get('E_BY_LABEL',[]): E.append(tuple(x))
W={};RF={}
for s,ps in SRC.items():
  for p in ps:
    for f in glob.glob(D+p+'/**/source_snapshot.json',recursive=True):
      j=json.load(open(f))
      for w in j['w']:
        v={'mini_example_question':w['q'],'weak_answer':w['weak'],'point_attaining_answer':w['strong']}
        k=(s,'w',w['t']); assert W.setdefault(k,v)==v,k
      for r in j['ref']:
        v={'body':r['body'],'items':r['items']}; k=(s,'ref',r['title'])
        if k in RF and RF[k]!=v: print('REF DIFF',k); RF[k]='CONFLICT'
        else: RF.setdefault(k,v)
m=lambda x:hashlib.md5(x.encode()).hexdigest()
it=lambda i:json.dumps(i,ensure_ascii=False)
def h(k,d):
  if k[1]=='w': return m('|'.join(x for x in [d['mini_example_question'],d['weak_answer'],d['point_attaining_answer']] if x is not None))
  return m('|'.join(x for x in [d['body'],it(d['items'])] if x is not None))
before={};cur={}
for e in E:
  k=(e[0],e[1],e[2]); src=W if e[1]=='w' else RF
  assert k in src and src[k]!='CONFLICT',k
  if k not in cur: before[k]=copy.deepcopy(src[k]); cur[k]=copy.deepcopy(src[k])
  d=cur[k]
  if e[3]=='items':
    if len(e)==7: hits=[x for x in d['items'] if x['label']==e[4] and x['meaning']==e[5]]; old,new=e[5],e[6]
    else: hits=[x for x in d['items'] if x['meaning']==e[4]]; old,new=e[4],e[5]
    assert len(hits)==1,(k,old); hits[0]['meaning']=new
  else:
    assert d[e[3]].count(e[4])==1,(k,e[3],e[4]); d[e[3]]=d[e[3]].replace(e[4],e[5])
q=lambda x:'$fx$'+x+'$fx$'
assert not any('$fx$' in json.dumps(v) for v in cur.values())
L=['do $do$ declare n int; t int:=0; begin']
after={}
for k,d in cur.items():
  s,kind,key=k
  if kind=='w':
    sets=','.join(f"{f}={q(d[f])}" for f in ['mini_example_question','weak_answer','point_attaining_answer'] if d[f]!=before[k][f])
    L.append(f"update app.topic_explainers set {sets} where subject_key='{s}' and topic_code='{key}' and status='published' and md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer))='{h(k,before[k])}';")
  else:
    sets=[]
    if d['body']!=before[k]['body']: sets.append(f"body={q(d['body'])}")
    if d['items']!=before[k]['items']: sets.append(f"items={q(it(d['items']))}::jsonb")
    L.append(f"update app.unit_reference_entries set {','.join(sets)} where subject_key='{s}' and title={q(key)} and status='published' and md5(concat_ws('|',body,items::text))='{h(k,before[k])}';")
  L.append("get diagnostics n=row_count; if n<>1 then raise exception 'guard failed: %', "+q('|'.join(k))+"; end if; t:=t+n;")
  after['|'.join(k)]=h(k,d)
L.append(f"if t<>{len(cur)} then raise exception 'total %',t; end if; end $do$;")
open(R+'apply.sql','w').write('\n'.join(L))
json.dump({'edits':E,'before':{'|'.join(k):v for k,v in before.items()},'after_text':{'|'.join(k):v for k,v in cur.items()},'before_md5':{'|'.join(k):h(k,v) for k,v in before.items()},'after_md5':after},open(R+'fix_state.json','w'),ensure_ascii=False,indent=1)
# readback sql
ws=[k for k in cur if k[1]=='w']; rs=[k for k in cur if k[1]=='ref']
lit=lambda x:"'"+x.replace("'","''")+"'"
rb=("select string_agg(k||'='||h, ' ' order by k collate \"C\") from (select subject_key||'|w|'||topic_code k, md5(concat_ws('|',mini_example_question,weak_answer,point_attaining_answer)) h from app.topic_explainers where status='published' and (subject_key,topic_code) in ("+','.join(f"({lit(s)},{lit(c)})" for s,_,c in ws)+
 ") union all select subject_key||'|ref|'||title, md5(concat_ws('|',body,items::text)) from app.unit_reference_entries where status='published' and (subject_key,title) in ("+','.join(f"({lit(s)},{lit(c)})" for s,_,c in rs)+")) x")
open(R+'readback.sql','w').write(rb)
print(len(E),'edits',len(cur),'rows',len(ws),'w',len(rs),'ref', 'sql',len('\n'.join(L)))
