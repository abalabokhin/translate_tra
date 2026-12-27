# usage: fix.py ID COUNT OLD NEW  - exact replacement inside one @ID line
import re,sys
P='/home/paladin/source/sod_rus/sodrus/tra/sod-russian.tra'
n,c,a,z=sys.argv[1],int(sys.argv[2]),sys.argv[3],sys.argv[4]
b=open(P,'rb').read().decode('utf-8')
m=re.search(rf'(?m)^@{n} = .*$',b); l=m[0]; assert l.count(a)==c,l
r=l.replace(a,z); open(P,'wb').write((b[:m.start()]+r+b[m.end():]).encode('utf-8')); print(r)
