# usage: show.py ID...  - EN, RU now, RU before the review (3ae77c8), RU before the 2.7 merge, and the dialogs that use the string
import glob,os,re,subprocess,sys
G='/home/paladin/source/sod_rus'; T='sodrus/tra/sod-russian.tra'
R=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../../reference/bg1ee_sod_d/*.D')
def tra(t): return {int(a):b.strip() for a,b in re.findall(r'(?ms)^@(\d+)\s*=\s*(.*?)(?=^@\d+\s*=|\Z)',t)}
def git(rev): return tra(subprocess.run(['git','-C',G,'show',f'{rev}:{T}'],capture_output=True,check=True).stdout.decode('utf-8'))
en=tra(open(f'{G}/sodrus/tra/sod-english.tra',encoding='utf-8').read()); ru=tra(open(f'{G}/{T}',encoding='utf-8').read())
head=git('3ae77c8'); old=git('55a674c^')
D={os.path.basename(p):open(p,encoding='utf-8',errors='replace').read() for p in glob.glob(R)}
for a in sys.argv[1:]:
    i=int(a); print(f'@{i} EN   {en.get(i)}\n   RU   {ru.get(i)}')
    if head.get(i)!=ru.get(i): print('   WAS ',head.get(i))
    if old.get(i) not in (head.get(i),ru.get(i)): print('   OLD ',old.get(i))
    print('   used:',', '.join(n for n,t in D.items() if re.search(rf'#{i}\b',t)) or 'in no dialog')
