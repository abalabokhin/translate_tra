"""Rebuild dictionary_terms.md: python3 find_wrong_forms.py (from any folder; the mod is only read).

W and ONE hold the wrong Russian forms found by hand on 2026-12-28, MIS the wrong meanings.
"""
import sys,re,csv,collections
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]))
from check_dictionary_terms import *
M=Path(__file__).resolve().parents[4]/'BG1-NPCs-for-SoA-ToB/BG1NPCSoA/tra'
L=r'(?<![А-Яа-яЁё])'
W=[('Candlekeep','Кэндлкип'),('Waterdeep','Уотердип'),('Elminster','Эльминстер'),('Underdark','Подземь'),('Valkur','Валькур'),('Moonshae',r'Лунн\w+ [Оо]стров'),
('Seawolf',r'Морск\w+ [Вв]олк'),('Sword Coast',r'(?:Побережь|Берег)\w* Мечей'),('Flaming Fist',r'Пылающ\w+ Кула'),("Haer'Dalis",r"Хаер'?[Дд]алис"),
('Cloakwood','Клоквуд'),('Firecam','Файеркам|Файркам'),('Calishite','калишит'),('Calimshite','калимшит'),('Halfling','халфлинг|хафлинг'),('Dwarven',r'дварфийск'),('Ogre','людоед'),('Doppelganger','двойник'),
('Isaea','Исай|Исае'),('Sarles','Сарлес'),('Suzail','Сузейл|Сузайл|Сузаил|Сюзаил'),('Delosar','Делосар'),('Farthington','Фартингтон'),('Fiddlebender','Фиддл'),
('Dawnmaster',r'Владык\w [Зз]ари|[Мм]астер\w* [Рр]ассвета'),('Low Lantern',r'Низк\w+ Фонар'),('Shadowdale',r'Шедоудейл|Сумеречн\w+ Долин|Долин\w+ Теней'),('Marsember','Мерсембер|Марсамбер'),
('Esmeltaran','Эсмелтаран|Эсмералтан'),('Amnian','амнийск|амниан'),('Lolth','Лолс|Ллолт|Лол(?![а-я])'),("DeVir","Де'Вир"),('Purskul','Парскул'),('Arunsun','Арунсон'),('Amaunator','Амонатор'),
('Undercity','Подгород'),('Bane','Бэйн'),('Drannor',r'Дранор'),('Easthaven','Истхейвен'),('Silverymoon','Сильверимун'),('Skullport','Скуллпорт'),('Zhent','зентаримец|зентаримц'),('Orothiar','Орот[ьи]?яр|Оротьар'),
('Quataris','Катарис|Катарин'),('Mind Flayer',r'Лов\w+ разума'),('Beholder','наблюдател'),('Nine Hells',r'Девят\w+ [Аа]д'),('Blushing Mermaid','Краснеющ'),
('Chult','Чалт'),('Ilvastarr','Илвастарр'),('Ilmater','Илматер'),('Mithrest','Мифрест'),('Beltyn','Белтин'),('Gyllian','Джиллиан'),('Gifos','Джифос'),('Wealdath','Вилдас'),("Wyrm's Crossing",r'Крест\w+ Вирма|Переправ\w+ Зме|Перекрест\w+ Зме'),
('Argrim','Агрим'),('Faenya','Фэйниа'),('Szass Tam',r'Сзасс'),('Hillgnasher','Хиллгнашер'),('Luskan','Ласкан'),('Longtooth','Длиннозуб')]
ru={}
en={}
for side,d in((M/'russian',ru),(M/'english',en)):
    for n,p in tra_files(side).items():
        if n=='worldmap.tra': continue
        for i,e in parse_tra(read_text(p),allow_references=True,duplicate_policy='last').items():
            d[p.stem.lower(),i]=(p.stem,[v.text for v in e.variants])
INTRO = """# Terms of BG1-NPCs-for-SoA-ToB that differ from dict.csv

**State (2026-12-28): NOT APPLIED. The user asks the mod's maintainer first. Change nothing in the mod until the user says so.**

Checked against mod commit `482c1f4` with `check_dictionary_terms.py`, then by hand. This file is built by `find_wrong_forms.py`:
run it again before applying, because the mod may have changed.

To apply:

- Files: `BG1NPCSoA/tra/russian/*.tra` in `../BG1-NPCs-for-SoA-ToB`. Keep the encoding, CRLF and sound tags. Do not commit.
- Replace only in the listed lines and keep the case: Кэндлкипа -> Кендлкипа, Побережью Мечей -> Побережью Меча.
- By hand, not by a blind replacement: Dwarf/Dwarven (гном is right where the English has gnome; (+gnome) marks a line with both),
  Ogre, Doppelganger, Halfling (gender: полурослица), names that change gender or declension, and all of part 4.
- If a line has a female variant, change both variants.
- The same change is needed in every file, or the names become more mixed than now.

Open questions for the user (part 2), with my proposal:

- Seawolf -> Сивульф, Moonshae -> Муншаи, Doppelganger -> доппельгангер, Longtooth -> Зубоскал, Hillgnasher -> Холмоскрёб: as in the dictionary.
- Zhent/Zhentarim for a person (зентаримец or зентиец), Fiddlebender (Фиддлбендер or Скрипкогиб), Farthington (Фартингтон or Пердингтон): keep the mod's form.

Not checked: 501 entries that have no Russian text, `worldmap.tra` (symbolic ids), and words that are not in the dictionary.
"""
dic=DialogTranslator._load_dictionary(DICTIONARY); src={r[0]:r[3] for r in csv.reader(open(DICTIONARY,encoding='utf-8'))}

OPT={'Fiddlebender','Farthington','Zhent','Seawolf','Moonshae','Longtooth','Hillgnasher','Doppelganger'}
ONE=[('Dwarf',r'гном|карлик'),('Dwarven',r'гном|гномь|гномск'),('Ahmson','Эмсон'),('Alemander','Алемандер'),('Aleson','Алесон'),('Alibakkar','Аллибакар'),('Alvanna','Алванн'),('Anauroch','Анарох'),('Anchorome','Анчором'),('Ankheg','анкхег'),('Arghain','Аргейн'),('Baenre','Баэнре'),('Basilisk','Базилиск'),('Bifflechips','Биффлечипс'),('Brielbara','Брильбар'),('Celanil','Челанил'),('Celvan','Сельван'),('Cernd','Серднд'),('Clangeddin Silverbeard','Сребобород'),('Claylan','Клэйлан'),('Crimmor','Криморе'),('Cyrvisnea','Цирвисне'),('Cythandria','Цхандри'),("D'aerthe","Д'Эрт"),('Davaeorn','Даваорн'),('Drizzt','Дризт'),('Ewenn','Эвенн'),('Exzesus','Эксесус'),('Feveran','Феверан'),('Garrick','Гарик'),('Gaxx','Гакс(?!с)'),('Gedlee','Джедли'),('Gibberling','гиберлл'),('Gijjal','Гиджал'),('Hillsfar','Хилсфар'),('Homen','Омен(?=ом)'),('Iltheia','Ильтей'),('Imnesvale','Имнесвэйл'),('Ixilthetocal','Иксильтеок'),('Joril','Йорил'),('Khal','Кхал'),('Khelben','Хельбен'),('Khellor','Хеллор'),('Lathander','Латганд'),('Leuthilspar','Лейтилспар'),('Lliira','Ллире'),('Lysan','Лизан'),("Mae'Var","Ма'Вар"),('Magdelene','Магдалину'),('Myrloch','Мирлоч'),('Nasad','Назад(?=а)'),('Odesseiron','Одиссейрон'),('Oriona','Орион'),('Oopah','Опах'),('Rashemen','Рашеман'),('Reirrac','Рэйррак'),('Rieltar','Риэлтар'),('Silvershield','Сильверщильд'),('Skarmaen','Скармен'),('Slythe','Слайт'),('Ssussun','Ссассан'),('Surthay','Сурта'),('Tharchion','тарчион'),('Terrece','Террес'),('Uthgardt','Утгард'),('Welther','Велфер'),('Witherjar','Уизержар'),('Xan','Кзан'),('Ysena','Йсен'),('Saerloonian','Сэрлониан'),('Scimitar','Ятаган'),('Cockatrice','Куролиск'),('Elma Spitwrack','Спайтрак'),('Stoneblade',r'Каменн\w+ Клинк'),('Blacksheaf','Блэкшиф'),('Cloakshadow',r'Темн\w+ Плащ|Клоукшедо'),('Silverblade',r'Серебрян\w+ [Кк]линок'),('Moonbow','Луны'),('Government District',r'Правительственн\w+ округ|район Правительства'),('Heartlands','западный район'),('Icelance','Иселанс'),('Bugbear','пугало'),('Bitch Queen','Королевой-шлюхой'),('Netheril','Низеров'),('Festhall','Зал Фестиваля')]
MIS=[('7xmontb@102','Candlekeep','«прямо в подсвечнике» вместо «в Кендлкипе»'),('7xbranj@9','Dynaheir','«Джахейрой» вместо «Динахейр»'),('b7xcoran@499','Sune','«Сиськи Селуны» вместо «Суны»'),('7xcrexx@221','Tasloi','«Ты не газета!» вместо «таслой»'),('7xcrexx@215','Ogre','«рассказы о людях и тенях» вместо «об ограх и теневых тварях»'),('etbnpc2@47','Halfling','«полуголодный вор» вместо «полурослик, вор»'),('etbnpc2@48','Mind Flayer','пропущены пожиратели разума и слово «дроу»'),('feyna@24','Ogre','«в качестве рабов-людоедов» вместо «в рабстве у огров»; «горных гномов» вместо «горных дварфов»'),('7xcre97@51','Quasit','пропущен «шоколадный квазит», «Они изысканны» ни к чему не относится'),('7xcre97@53','Quasit','пропущен «шоколадный квазит»'),('7xbranj@90','Beholder','«культ поклонения» вместо «культ созерцателя»'),('kgsto3@18','Waterdeep',"«знаменитого 'Уотердипа'» вместо «знаменитого Пэриса из Вотердипа»; «Катарис» вместо «Кватарису»"),('setup@8005','Zhentil','«отправился в Зентарим»: Zhentil Keep - это крепость, «Зентильская Крепость»'),('setup@8006','Zhentil','то же, что @8005'),('7xtiaxb@292','Ghast','«призраки» вместо «вурдалаки»'),('tiax-quayletob@140','Ghast','«призраков» вместо «вурдалаков»'),('tiax-quayletob@146','Ghast','«призраков/призраки» вместо «вурдалаков/вурдалаки»'),('bg1x10@447','Undercellar','«в Подземном городе» вместо «в Подполье»'),('bg1x10@902','Spellhold','«Это что-то магическое?» вместо «Спеллхолд?»'),('deekin@125','Ice Dragon Berserker Lodge','«Хранилище Ледяного Дракона Берсеркера» вместо «клан берсерков Ледяного дракона»'),('bg1x10@377',"Baldur's Gate",'опечатка «Врота»'),('7xquayp@32',"Wyrm's Crossing",'«на Кресте Вирма в воротах Балдура» вместо «на Перекрёстке Змия во Вратах Балдура»'),('b7xcoran@173','Ravenscar','«Равенскара» вместо «Воронова Шрама»')]
skip={m[0] for m in MIS}
rows=[]
def scan(t,p,group):
    rx=re.compile(L+'(?:'+p+')'+r"[\w']*",re.I if group!='3' or t in('Dwarf','Dwarven','Ankheg','Gibberling','Tharchion','Uthgardt','Bugbear') else 0); c=collections.Counter(); ids=[]
    key=re.compile({'Zhent':'Zh[ea]nt','Lolth':'L(?:lo|ol)th','Dwarf':r'dwar(?:f|ves)\b','Dwarven':'dwarven','Moonbow':'Moonbow'}.get(t,re.escape(t[:max(4,len(t)-2)])),re.I)
    for k,(st,vs) in ru.items():
        e=' '.join(en.get(k,('',['']))[1])
        if not key.search(e): continue
        if t in('Dwarf','Dwarven') and re.search('gnom',e,re.I): 
            m=[x for v in vs for x in rx.findall(v)]
            if m and not any(re.search('дварф',v,re.I) for v in vs): ids.append(f'{st}@{k[1]}(+gnome)'); c.update(m)
            continue
        m=[x for v in vs for x in rx.findall(v)]
        if m: c.update(m); ids.append(f'{st}@{k[1]}')
    if ids: rows.append((group,t,', '.join(x for x,_ in c.most_common(6)),dic[t][0][0] if t in dic else '',src.get(t,''),ids))
    else: print('NONE',t,p)
for t,p in W: scan(t,p,'2' if t in OPT else '1')
for t,p in ONE: scan(t,p,'3' if t not in('Dwarf','Dwarven') else '1')
out=INTRO.split('\n')
T={'1':'Same name, different form: replace','2':'Needs a decision','3':'Rare names and single slips'}
for g in '123':
    rs=[r for r in rows if r[0]==g]; rs.sort(key=lambda r:-len(r[5]))
    n=len({i for r in rs for i in r[5]})
    print(g,len(rs),'terms',n,'lines')
    out+=[f'## {g}. {T[g]} ({len(rs)} terms, {n} lines)','','| English | Now | dict.csv | Source | Lines |','|---|---|---|---|---|']+[f"| {t} | {w} | {d} | {s_} | {len(ids)}: {', '.join(ids)} |" for _,t,w,d,s_,ids in rs]+['']
out+=[f'## 4. Wrong meaning ({len(MIS)} lines)','','| Line | English | Problem |','|---|---|---|']+[f'| {a} | {b} | {c} |' for a,b,c in MIS]+['']
o=Path(__file__).with_name('dictionary_terms.md'); o.write_text('\n'.join(out),encoding='utf-8')
allids={i for r in rows for i in r[5]}|skip; print('all lines',len(allids))
