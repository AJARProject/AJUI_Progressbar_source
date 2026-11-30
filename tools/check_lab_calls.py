#!/usr/bin/env python3
"""Check every Form.<obj>.<member>( call in Lab forms against the API really defined
for the object stored in Form.<obj> (cs class functions or formula-object members)."""
import re, os, sys, glob, collections
ROOT=sys.argv[1] if len(sys.argv)>1 else '.'
S=os.path.join(ROOT,'Project','Sources')
def code(p): return open(p,encoding='utf-8').read()
def class_funcs(c): return set(re.findall(r'^Function (\w+)',code(f'{S}/Classes/{c}.4dm'),re.M))
def formula_members(m): return set(re.findall(r'\.(\w+):=Formula(?::C\d+)?\(',code(f'{S}/Methods/{m}.4dm')))
API={'AJUI_ProgressBar.new()':('cs.ProgressBar',class_funcs('ProgressBar')),
     'AJUI_CircularProgressBar.new()':('cs.CircularProgressBar',class_funcs('CircularProgressBar')),
     'New AJUI_ProgressBar':('formulas PB',formula_members('AJUI_PB_initFormulas')),
     'New AJUI_CircularProgressBar':('formulas CPB',formula_members('AJUI_CPB_InitFormulas'))}
bad=0; total=0
files=glob.glob(f'{S}/Forms/*/**/*.4dm',recursive=True)+glob.glob(f'{S}/Methods/HDI_*.4dm')
# which form/method files belong to which form; HDI_* methods use the caller form's Form
def strip(l):
    l=re.sub(r':(?:C\d+|K\d+:\d+)','',l)
    return re.sub(r'"(?:[^"\\]|\\.)*"','""',l.split('//')[0])
forms=collections.defaultdict(list)
for f in files:
    m=re.search(r'/Forms/([^/]+)/',f); forms[m.group(1) if m else 'HDI_methods'].append(f)
# HDI_* helper methods are run from forms: attach them to every form that calls them
helpers={os.path.basename(f)[:-4]:f for f in forms.pop('HDI_methods',[])}
for form,fl in sorted(forms.items()):
    txt='\n'.join(code(f) for f in fl)
    used=[f for n,f in helpers.items() if re.search(r'\b'+n+r'\b',txt)]
    allf=fl+used
    kinds={}
    for f in allf:
        for l in code(f).splitlines():
            m=re.search(r'Form\.(\w+):=(AJUI_\w+\.new\(\)|New AJUI_\w+)',strip(l))
            if m: kinds[m.group(1)]=API[m.group(2).strip()]
    for f in allf:
        for i,l in enumerate(code(f).splitlines(),1):
            for m in re.finditer(r'Form\.(\w+)\.(\w+)\(',strip(l)):
                obj,mem=m.groups(); total+=1
                k=kinds.get(obj)
                if k is None: print(f'?? {form}: {os.path.relpath(f,S)}:{i} Form.{obj} has no known constructor'); bad+=1; continue
                if mem not in k[1]:
                    bad+=1; print(f'MISSING {form}: {os.path.relpath(f,S)}:{i}  Form.{obj}.{mem}()  ({k[0]})')
print(f'{total} calls checked, {bad} problems'); sys.exit(1 if bad else 0)
