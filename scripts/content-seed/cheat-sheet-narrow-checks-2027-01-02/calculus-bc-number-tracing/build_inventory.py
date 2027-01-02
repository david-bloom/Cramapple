"""Every numeric token in every text field -> class. DERIVED = inside a « » span of a ledger quote."""
import json,re,glob,os,collections,sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from trace_lib import HERE,LIVE,FIELDS,BY
SUP='⁰¹²³⁴⁵⁶⁷⁸⁹'; 
TOK=re.compile(r'(?P<sup>⁻?[%s]+)|(?P<sub>[₀-₉]+)|(?P<num>\d+(?:\.\d+)?)|(?P<sym>½|π|\bpi\b|∞|\binfinity\b)'%SUP)
TOPICS=set(BY)
NOTREF={'1.4':{'1.9','2.1'},'4.6':{'4.8','1.4','1.8'},'10.11':{'2.1'},'10.12':{'1.1','2.1'},'4.1':{'3.2'}}
led=[]
for f in glob.glob(os.path.join(HERE,'ledger_u*.json')): led+=json.load(open(f))
def spans(topic,text):
    out=[]
    for l in led:
        if l['topic']!=topic: continue
        q=l['quote']; plain=q.replace('«','').replace('»','')
        rel=[];i=0;st=None
        for ch in q:
            if ch=='«': st=i
            elif ch=='»': rel.append((st,i))
            else: i+=1
        p=text.find(plain)
        while p>=0:
            out+=[(p+a,p+b,l['by'],l['ok']) for a,b in rel]; p=text.find(plain,p+1)
    return out
inv=[];skip=collections.Counter()
for t in LIVE:
    tp=t['topic']; given={m.group() for m in TOK.finditer(t['mini_example_question'])}
    for f in FIELDS:
        x=t[f]; labelled=('(Illustrative' in x or '(Assumed' in x); sp=spans(tp,x)
        for m in TOK.finditer(x):
            s,e=m.span(); g=m.group(); before=x[max(0,s-12):s]; after=x[e:e+12]
            hit=[z for z in sp if z[0]<=s and e<=z[1]]
            row=dict(topic=tp,field=f,token=g,pos=s,context=x[max(0,s-28):e+22].replace('\n',' / '))
            if hit:
                row['class']='DERIVED'; row['checked']='script' if any(h[2]=='script' for h in hit) else 'hand'; row['ok']=all(h[3] or h[2]=='hand' for h in hit); inv.append(row); continue
            if re.match(r'\. ',after) and (s==0 or x[s-1]=='\n') : skip['step marker']+=1; continue
            if x[s-1:s]=='(' and after[:1]==')' and g in('1','2','3') and f in('answer_move',) and not re.search(r"[\w′″⁾\)'−·]\($",before): skip['step marker']+=1; continue
            if re.search(r'\b[Ss]teps? (\d(, \d)? and |\d, )?$',before) or re.search(r'steps \d and $',x[max(0,s-14):s]): skip['step reference']+=1; continue
            if re.search(r'Units? (\d+ and )?$',before): skip['unit reference']+=1; row['class']='TOPIC REF'; row['valid']=True; inv.append(row); continue
            if g in TOPICS and g not in NOTREF.get(tp,()) : row['class']='TOPIC REF'; row['valid']=True; row['title']=BY[g]['title']; inv.append(row); continue
            if g=='2025': row['class']='SOURCE FACT'
            elif m.lastgroup=='sub': row['class']='INDEX'
            elif f=='mini_example_question': row['class']='GIVEN'
            elif f in('answer_move','point_attaining_answer','weak_answer','common_point_loss','practice_bridge'):
                row['class']='GIVEN' if g in given else ('ILLUSTRATIVE' if labelled or tp=='10.12' and f=='answer_move' and m.lastgroup=='num' and g!='0' else 'RULE')
            else: row['class']='GIVEN' if (g in given and m.lastgroup=='num' and g not in('0','1','2')) else 'RULE'
            if row['class']=='GIVEN' and labelled and g not in given: row['class']='ILLUSTRATIVE'
            # exponents and zeros repeated from the question's own expression belong to the problem, not to a rule
            if row['class']=='RULE' and m.lastgroup=='sup' and f in('answer_move','common_point_loss','point_attaining_answer','weak_answer'):
                v=''.join('0123456789'['⁰¹²³⁴⁵⁶⁷⁸⁹'.index(ch)] for ch in g.replace('⁻',''))
                if v in given or '^'+v in t['mini_example_question']: row['class']='GIVEN'
            inv.append(row)
json.dump(inv,open(os.path.join(HERE,'inventory.json'),'w'),ensure_ascii=False,indent=0)
print(len(inv),collections.Counter(r['class'] for r in inv),skip)
print('derived',collections.Counter((r['checked'],r['ok']) for r in inv if r['class']=='DERIVED'))
