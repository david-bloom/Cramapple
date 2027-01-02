"""Independent of the ledger: parse every 'numeric = numeric', ≈, <, >, ≤, ≠ in all fields and test it."""
import json,re,os,sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from trace_lib import LIVE,FIELDS
from sympy import sympify,N,pi,sqrt,E as e_
SUP=dict(zip('⁰¹²³⁴⁵⁶⁷⁸⁹⁻','0123456789-'))
def norm(s):
    s=re.sub('[%s]+'%''.join(SUP),lambda m:'**('+''.join(SUP[c] for c in m.group())+')',s)
    s=s.replace('−','-').replace('·','*').replace('×','*').replace('÷','/').replace('π','pi').replace('½','(1/2)').replace('^','**')
    s=re.sub(r'√(\d+)',r'sqrt(\1)',s).replace('√(','sqrt(')
    s=re.sub(r'(\d|\))\s*(?=sqrt|pi|\()',r'\1*',s); s=re.sub(r'\)\s*(?=\d)',')*',s)
    return s
CH=r'[0-9\.\s\(\)\+\-−·×÷/\*√π½⁰¹²³⁴⁵⁶⁷⁸⁹⁻\^]'
pat=re.compile(r'(%s+)((?:\s*(?:=|≈|<|>|≤|≥|≠)\s*%s+)+)'%(CH,CH))
ok=bad=0;unp=[];fails=[]
for t in LIVE:
    for f in FIELDS:
        for m in pat.finditer(t[f]):
            full=m.group(0); pre=t[f][max(0,m.start()-1):m.start()]
            parts=re.split(r'\s*(=|≈|<|>|≤|≥|≠)\s*',full)
            vals=[]
            for p in parts[0::2]:
                p=p.strip(' .\n')
                v=None
                for q in (p, p.rstrip(')').strip(), re.sub(r'^\s*\(\d\)','',p), re.sub(r'\.?\s*\(\d\)\s*$','',p).strip(' .')):
                    try:
                        if re.search(r'\d',q): v=sympify(norm(q),rational=True); break
                    except Exception: pass
                vals.append(v)
            if re.search(r"[A-Za-z′″‴'⁾₀-₉ₙ²|]",pre) or re.match(r'\s*[+−-] ?\d+\)',full) or '. (3) =' in full or '\n' in full.strip():
                vals[0]=None   # left side is a function call such as f(2), or half an expression: value equality does not apply
            for a,op,b in zip(vals,parts[1::2],vals[1:]):
                if a is None or b is None or not getattr(a,'is_number',0) or not getattr(b,'is_number',0): unp.append((t['topic'],f,full)); continue
                d=float(N(a-b)); r={'=':abs(d)<1e-12,'≈':abs(d)<=5.01e-4,'<':d<0,'>':d>0,'≤':d<=0,'≥':d>=0,'≠':d!=0}[op]
                ok+=r; bad+=not r
                if not r: fails.append((t['topic'],f,pre+'|'+full.strip(),op,str(a),str(b)))
print('relations tested',ok+bad,'true',ok,'false/parse artefact',bad,'unparsed',len(unp))
for x in fails: print(x)
