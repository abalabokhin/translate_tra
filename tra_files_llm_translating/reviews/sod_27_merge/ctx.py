# ctx.py DLG FROM TO : states of a D file with EN/RU from the working file
import re,sys
T='/home/paladin/source/sod_rus/sodrus/tra/'
f=lambda p:dict(re.findall(r'(?ms)^@(\d+)\s*=\s*(.*?)(?=^@\d+\s*=|\Z)',open(p,encoding='utf-8').read()))
e,r=f(T+'sod-english.tra'),f(T+'sod-russian.tra')
ln={}
for i,l in enumerate(open(T+'sod-russian.tra',encoding='utf-8'),1):
    m=re.match(r'@(\d+) ',l)
    if m: ln[m[1]]=i
s=open(f'/home/paladin/source/translate_tra/tra_files_llm_translating/reference/bg1ee_sod_d/{sys.argv[1]}.D',encoding='utf-8',errors='replace').read()
for m in re.finditer(r'BEGIN (\d+) //( from:[^\n]*)?(.*?)\nEND',s,re.S):
    if int(sys.argv[2])<=int(m[1])<=int(sys.argv[3]):
        print(f'\n## {m[1]}{m[2] or ""}')
        for k,i,g in re.findall(r'(SAY|REPLY) #(\d+) /\*.*?\*/([^\n]*)',m[3],re.S):
            print(k,i,f'({ln.get(i)})',re.sub(r'.*?((GOTO|EXTERN|EXIT).*)?$',r'\1',g)[:40],'\n  ',e.get(i,'').strip(),'\n  ',r.get(i,'').strip())
