import os,re,shutil,sys
root='smali'
files=[]
for dp,dn,fn in os.walk(root):
    for f in fn:
        if f.endswith('.smali'):
            p=os.path.join(dp,f)
            t=open(p,encoding='utf-8',errors='surrogateescape').read()
            files.append((p,t.count('\n.method '),len(re.findall(r'\n\s+[ig]?s?(get|put)',t))))
def prio(p):
    r=os.path.relpath(p,root)
    return (0 if r.startswith(('com/rizalvia','com/gmail/heagoo/apkeditor')) else 1, r)
files.sort(key=lambda x:prio(x[0]))
LIM=22000
bucket=0;cnt=0;moves=[]
for p,m,_ in files:
    if cnt+m>LIM: bucket+=1;cnt=0
    cnt+=m
    moves.append((p,bucket))
print('buckets',bucket+1)
for p,b in moves:
    if b==0: continue
    rel=os.path.relpath(p,root)
    dst=os.path.join('smali_classes%d'%(b+1),rel)
    os.makedirs(os.path.dirname(dst),exist_ok=True)
    shutil.move(p,dst)
