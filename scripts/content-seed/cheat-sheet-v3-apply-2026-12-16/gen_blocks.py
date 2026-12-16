import json,glob,hashlib,os
B='/home/user/Cramapple/scripts/content-seed/'
S='/tmp/chemab/'  # scratch dir used on 2026-12-16
subs={'ap_chemistry':sorted(glob.glob(B+'cheat-sheet-unit1-v3-2026-11-21')+glob.glob(B+'cheat-sheet-chem-u*-v3-2026-11-21')),
      'ap_calculus_ab':sorted(glob.glob(B+'cheat-sheet-calc-ab-v3-2026-12-14/u*'))}
NF=['core_idea','what_students_need_to_understand','how_this_becomes_points','answer_move','common_point_loss','practice_bridge']
OF=['core','wsu','hp','am','cpl','pb','qt']
H="md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take))"
def md5(v): return hashlib.md5('|'.join(x for x in v if x is not None).encode()).hexdigest()
for s,folders in subs.items():
  d=S+s; os.makedirs(d,exist_ok=True)
  before=json.load(open(S+s+'_before_md5.json'))
  cur={};exp={};order=[]
  for f in folders:
    name=f.split('/')[-1].replace('cheat-sheet-','').replace('-v3-2026-11-21','')
    p=json.load(open(f+'/proposed.json')); sn={e['t']:e for e in json.load(open(f+'/source_snapshot.json'))['ex']}
    stmts=[]
    for t in sorted(p,key=lambda x:[int(i) for i in x.split('.')]):
      v=p[t]; e=sn[t]
      assert md5([e.get(k) for k in OF])==before[t]
      cur[t]={n:e.get(o) for n,o in zip(NF+['quick_take'],OF)}
      for n in NF: assert v[n] and '$v3$' not in v[n] and '$mig$' not in v[n]
      exp[t]=md5([v[n] for n in NF])
      sets=', '.join(f"{n} = $v3${v[n]}$v3$" for n in NF)
      stmts.append(f"update app.topic_explainers set {sets}, quick_take = null where subject_key='{s}' and status='published' and topic_code='{t}' and {H} = '{before[t]}';\nget diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for {t}'; end if; total := total + n;")
    sql="do $mig$\ndeclare n int; total int := 0;\nbegin\n"+"\n".join(stmts)+f"\nif total <> {len(p)} then raise exception 'expected {len(p)}, got %', total; end if;\nend\n$mig$;\n"
    fn=f"{d}/mig_{name}.sql"; open(fn,'w').write(sql); order.append((fn,len(p),len(sql)))
  json.dump(cur,open(d+'/current.json','w'),indent=1,ensure_ascii=False,sort_keys=True)
  json.dump(exp,open(d+'/expected_md5.json','w'),indent=1,sort_keys=True)
  json.dump(before,open(d+'/before_md5.json','w'),indent=1,sort_keys=True)
  os.system(f"cp {S+s}_proposed_all.json {d}/proposed_all.json")
  for o in order: print(o[0].split('/')[-1], o[1], o[2])
  print(s,'total',sum(o[1] for o in order), 'expected agg', hashlib.md5(','.join(t+':'+exp[t] for t in sorted(exp)).encode()).hexdigest())
