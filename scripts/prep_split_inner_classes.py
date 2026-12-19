import os,re,sys
root=sys.argv[1]
n=0; made=0
for dp,dn,fn in os.walk(root):
    for f in fn:
        if not f.endswith('.smali'): continue
        p=os.path.join(dp,f)
        t=open(p,encoding='utf-8',errors='surrogateescape').read()
        if '\n###### Class' not in t and not t.startswith('###### Class'): continue
        parts=re.split(r'^###### Class .*\n',t,flags=re.M)
        n+=1
        for part in parts:
            if not part.strip(): continue
            m=re.search(r'^\.class[^\n]*?L([^;]+);',part,flags=re.M)
            if not m: print('no class in part of',p); continue
            out=os.path.join(root,m.group(1)+'.smali')
            os.makedirs(os.path.dirname(out),exist_ok=True)
            open(out,'w',encoding='utf-8',errors='surrogateescape').write(part.strip('\n')+'\n'); made+=1
print('split files',n,'written',made)
