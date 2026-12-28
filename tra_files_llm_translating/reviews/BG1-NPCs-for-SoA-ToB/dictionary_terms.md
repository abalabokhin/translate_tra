# Terms of BG1-NPCs-for-SoA-ToB that differ from dict.csv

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

## 1. Same name, different form: replace (57 terms, 448 lines)

| English | Now | dict.csv | Source | Lines |
|---|---|---|---|---|
| Elminster | Эльминстер, Эльминстера, Эльминстером, Эльминстеру, Эльминстере | Элминстер | BG1RUS-EET | 52: bg1x10@66, bg1x10@144, bg1x10@149, bg1x10@153, bg1x10@154, bg1x10@163, bg1x10@169, bg1x10@172, bg1x10@192, bg1x10@228, bg1x10@518, bg1x10@704, bg1x10@730, bg1x10@735, bg1x10@858, bg1x11@658, bg1x11@659, bg1x11@662, bg1x11@664, bg1x11@668, bg1x11@670, bg1x11@674, bg1x11@675, bg1x11@685, bg1x11@687, bg1x11@688, bg1x11@690, bg1x11@692, bg1x11@696, bg1x11@697, bg1x11@698, setup@385, setup@386, setup@535, setup@1785, setup@1786, setup@1876, setup@1877, setup@8014, 7xvolo@0, 7xvolo@37, crossbanter@546, crossbanter@553, 7xtiaxb@208, 7xtiaxb@317, 7xtiaxb@318, bg1x24@284, bg1x24@315, 7xxzarb@167, b7xcoran@164, b7xcoran@167, tiax-quayletob@85 |
| Sword Coast | Побережья Мечей, Побережье Мечей, Побережью Мечей, Берегу Мечей, Побережья мечей, Берег Мечей | Побережье Меча | BG1RUS-EET | 50: 7xxan@1, b7xshar@147, b7xshar@172, 7xsafaJ@249, feyna@29, feyna@31, b7xyes@281, bg1x10@125, bg1x10@185, bg1x10@319, bg1x10@325, bg1x10@339, bg1x10@377, bg1x10@379, kgsto3@15, etbnpc2@7, etbnpc2@14, bg1x5@5, bg1x5@56, bg1x11@267, bg1x11@366, bg1x11@883, 7xkaga@10, 7xkaga@42, bg1x2@38, coran-safanatob@261, 7xajan@55, 7xajan@87, 7xajan@95, setup@47, setup@159, setup@190, setup@1444, setup@8003, setup@8004, setup@8008, 7xbran@40, bg1x24@50, bg1x24@95, 7xcrexx@69, 7xcrexx@140, 7xcrexx@166, 7xgar@144, 7xgar@562, 7xgar@596, 7xskib@123, tiax-quayletob@6, 7xmontb@200, 7xmontb@457, bg1x36@67 |
| Waterdeep | Уотердипа, Уотердип, Уотердипе, Уотердипа', Уотердипом | Вотердип | BG1RUS-EET | 41: ajantistob@28, etbnpc1@1, etbnpc1@8, etbnpc1@18, bg1x3@34, bg1x10@1, bg1x10@207, bg1x10@569, bg1x10@706, bg1x10@723, kgsto3@18, etbnpc2@8, etbnpc2@11, etbnpc2@28, etbnpc2@38, etbnpc2@40, etbnpc2@42, etbnpc2@45, etbnpc2@46, etbnpc2@58, bg1x11@2, deekin@53, deekin@149, 7xeldot@87, interbanter@193, drandra@7, 7xajan@256, 7xajan@257, b7xgar@98, setup@282, setup@480, setup@794, setup@8020, b7xsafa@149, 7xvolo@0, 7xvolo@9, 7xvolo@38, 7xvolo@65, crossbanter@555, bg1x9@53, bg1x9@54 |
| Candlekeep | Кэндлкипа, Кэндлкипе, Кэндлкип | Кендлкип | BG1RUS-EET | 38: tobbanter1@104, tobbanter1@110, tobbanter1@336, tobbanter1@989, tobbanter1@1047, b7xshar@101, b7xshar@288, b7xshar@757, b7xyes@181, bg1x10@126, bg1x10@379, bg1x10@409, bg1x10@691, bg1x5@5, bg1x11@268, deekin@223, coran-safanatob@28, 7xbranb@42, 7xbranb@67, 7xajan@466, setup@8018, arena1@59, 7xvolo@3, 7xvolo@4, 7xbran@40, oswald@58, 7xkagab@55, 7xsharromance@329, 7xsharromance@905, 7xxzarb@310, 7xgar@349, 7xskib@374, 7xmontb@121, 7xmontb@191, 7xmontb@392, 7xmontb@418, 7xmontb@420, bg1x36@24 |
| Underdark | Подземье, Подземья, Подземью | Андердарк | BG1RUS-EET | 34: tobbanter1@229, feyna@0, feyna@23, feyna@29, feyna@30, feyna@31, feyna@33, 7xsharj@225, bg1x10@136, deekin@44, deekin@45, deekin@53, deekin@104, deekin@107, coran-safanatob@250, 7xajan@234, 7xajan@240, 7xajan@241, 7xajan@243, b7xgar@12, b7xgar@391, b7xgar@398, setup@1565, setup@1648, arena1@39, 7xtiaxb@123, 7xtiaxb@133, 7xtiaxb@267, 7xkagab@28, 7xkagab@29, bg1x24@70, 7xskib@159, tiax-quayletob@121, tiax-quayletob@123 |
| Valkur | Валькура, Валькур, Валькуру | Валкур | BG1RUS-EET | 25: tobbanter1@961, tobbanter1@965, interbanter@29, 7xbranb@0, 7xbranb@141, 7xbranb@152, 7xbranb@192, 7xbranb@247, 7xbranb@253, 7xbranb@272, 7xbranb@406, 7xbranj@15, 7xbranj@107, 7xbranj@131, 7xbranj@136, 7xbranj@160, 7xbranj@195, 7xbranj@197, 7xbranj@199, crossbanter@260, 7xbran@4, 7xbran@27, 7xbran@29, 7xbran@30, 7xbran@48 |
| Dwarf | гном, гнома, гномов, карлик, гному, гномьих | дварф | BG1RUS-EET | 25: feyna@24, bg1x3@23, b7xyes@102, b7xyes@104, bg1x10@95, bg1x10@100, bg1x10@794, bg1x10@797, 7xquayb@156, 7xkaga@4, 7xkaga@34, interbanter@101, interbanter@102, interbanter@114, 7xajan@444, setup@1006, setup@8000(+gnome), 7xcre97@31, 7xcre97@105, 7xsharromance@566, 7xsharromance@923, 7xcrexx@61, 7xgar@143, kgsto6@177, kgsto4@13 |
| Cloakwood | Клоквуда, Клоквуде, Клоквуд | Клоаквуд | BG1RUS-EET | 11: tobbanter1@10, b7xyes@42, b7xyes@44, b7xyes@57, b7xyes@67, b7xyes@68, b7xyes@89, b7xyes@182, crossbanter@196, 7xbran@40, b7xcoran@542 |
| Firecam | Файркам, Файеркам | Фаеркам | BG2EE-russian | 11: b7xyes@192, 7xbranb@84, 7xajan@53, b7xgar@179, crossbanter@38, bg1x24@255, b7xcoran@349, 7xskib@202, 7xskib@207, 7xskib@344, bg1x36@118 |
| Ogre | людоеда, людоедов, людоедами, людоедом, людоеды, людоед | огр | BG1RUS-EET | 11: feyna@24, tqcre1@2, 7xquayb@206, deekin@12, 7xtiaxj@61, brutax@22, brutax@23, 7xeldot@65, setup@1740, crossbanter@474, 7xmontb@237 |
| Dwarven | гномские, гнома, гном, гномьих, Гномий, гномов | дварфский | BG1RUS-EET | 10: feyna@29, feyna@32, kagaintob@0, b7xyes@102, etbnpc2@31, kgsto2@56, kgsto2@57, interbanter@99, interbanter@101, setup@1006 |
| Halfling | халфлинг, халфлингов, халфлинга, Халфлингами, халфлингу | полурослик | BG1RUS-EET | 9: tobbanter1@465, setup@1645, 7xcre97@103, 7xvolo@70, crossbanter@170, 7xalorab@35, 7xalorab@64, 7xcrexx@85, norflkn@34 |
| Isaea | Исайя, Исайи, Исайю, Исаей, Исайей | Изайя | BG2EE-russian | 9: bg1x10@58, bg1x10@279, bg1x10@281, bg1x10@283, bg1x10@284, bg1x10@285, bg1x10@652, bg1x36@35, bg1x36@37 |
| Dawnmaster | Мастеру Рассвета, Мастера Рассвета, Владыка зари, Мастер рассвета, мастеру рассвета, Мастер Рассвета | Служитель Зари | BG2EE-russian | 9: bg1x5@37, bg1x5@90, bg1x5@94, setup@1789, setup@1790, setup@1791, setup@1792, 7xbranj@158, 7xbranj@162 |
| Haer'Dalis | Хаер'Далис, Хаер'далис, Хаер'Далиса | Хаэр'Далис | BG2EE-russian | 8: bg1x11@285, bg1x11@287, coran-safanatob@52, 7xbranb@90, 7xkagab@209, bg1x24@228, b7xcoran@156, b7xcoran@161 |
| Sarles | Сарлес, Сарлеса | Сарльз | BG2EE-russian | 8: bg1x10@31, bg1x10@36, bg1x10@47, bg1x10@74, bg1x11@760, bg1x11@772, bg1x11@776, bg1x36@179 |
| Suzail | Сузаила, Сюзаиле, Сузейла, Сузайле, Сузаил, Сузайла | Сюзейл | BG1RUS-EET | 8: 7xsharj@118, kgsto3@21, kgsto3@22, kgsto3@24, kgsto3@26, setup@1783, setup@1784, bg1x1@14 |
| Lolth | Лолс, Лолc, Ллолт | Лолт | BG1RUS-EET | 8: feyna@36, b7xyes@117, b7xyes@360, 7xbranb@424, setup@474, 7xbranj@177, 7xxzarb@276, 7xxzarb@508 |
| Calishite | калишитом, Калишит, калишитка, калишит, калишитов | калимшанец | BG1RUS-EET | 6: 7xvolo@7, crossbanter@701, 7xsharromance@880, 7xsharromance@883, 7xsharromance@885, 7xsharromance@664 |
| Flaming Fist | Пылающего Кулака | Пламенный Кулак | BG1RUS-EET | 5: b7xshar@158, b7xshar@161, b7xshar@163, b7xshar@329, 7xmontb@604 |
| Delosar | Делосар, Делосара | Делозар | BG2EE-russian | 5: etbnpc2@49, 7xski@4, 7xski@78, 7xyes@21, 7xyes@29 |
| Low Lantern | Низком Фонаре, Низкий Фонарь, Низкого Фонаря | Тусклый Фонарь | BG1RUS-EET | 5: bg1x10@378, bg1x27@25, b7xcoran@162, b7xcoran@167, b7xcoran@190 |
| Shadowdale | Шедоудейла, Шедоудейл, Долину Теней, Сумеречной Долины | Шэдоудейл | BG1RUS-EET | 5: bg1x10@169, bg1x10@175, bg1x10@211, bg1x10@233, 7xtiaxb@318 |
| Esmeltaran | Эсмелтаране, Эсмералтане, Эсмералтана | Эсмельтаран | BG2EE-russian | 5: bg1x8@21, 7xcre97@101, 7xcre97@103, 7xskib@290, 7xskib@292 |
| Amnian | Амнийских, амнианской, Амнийской, амнийских | амнский | BG1RUS-EET | 4: 7xajan@450, 7xcre97@108, 7xvolo@59, 7xsharromance@199 |
| Calimshite | калимшитском, калимшитской, Калимшитская | калимшанский | sod_rus | 3: setup@247, 7xgar@165, 7xgar@168 |
| Marsember | Марсамбер, Мерсембера, Мерсембере | Марсембер | BG1RUS-EET | 3: bg1x10@207, 7xskij@146, 7xskij@171 |
| DeVir | Де'Вир | ДеВир | sod_rus | 3: 7xbranj@108, b7xcoran@247, b7xcoran@249 |
| Purskul | Парскула | Пурскул | BG2EE-russian | 3: 7xcre97@15, 7xcre97@17, 7xcre97@70 |
| Arunsun | Арунсона, Арунсон | Арунсан | BG1RUS-EET | 3: etbnpc1@1, etbnpc1@12, bg1x9@53 |
| Amaunator | Амонатора, Амонатор | Амаунатор | BG1RUS-EET | 3: tobbanter1@159, 7xbranj@135, 7xbranj@136 |
| Undercity | Подгороде | Подземный Город | BG1RUS-EET | 3: tobbanter1@264, b7xshar@330, b7xyes@22 |
| Drannor | Дранора, Дранор, Драноре | Драннор | iwd2_rus | 3: 7xxzar@22, etbnpc2@29, etbnpc2@32 |
| Easthaven | Истхейвене, Истхейвен | Восточная Гавань | BG2EE-russian | 3: setup@159, setup@8013, 7xbran@35 |
| Orothiar | Оротьяр, Оротьар | Оротиар | BG1RUS-EET | 3: setup@46, setup@271, crossbanter@196 |
| Quataris | Катарина, Катарис, Катариса | Кватарис | BG2EE-russian | 3: bg1x10@32, kgsto3@18, 7xskib@249 |
| Wyrm's Crossing | Кресте Вирма, Переправы Змея, Перекрестке Змеи | Перекрёсток Змия | BG1RUS-EET | 3: 7xquayp@32, crossbanter@141, tiax-quayletob@6 |
| Bane | Бэйна, Бэйном | Бейн | BG1RUS-EET | 2: bg1x10@211, bg1x10@212 |
| Silverymoon | Сильверимуна, Сильверимун | Серебристая Луна | BG1RUS-EET | 2: bg1x11@263, setup@8009 |
| Skullport | Скуллпорте, Скуллпорт | Скалпорт | BG1NPC | 2: etbnpc2@36, etbnpc2@37 |
| Mind Flayer | Ловец разума' | Пожиратель разума | BG1RUS-EET | 2: bg1x2@15, bg1x2@17 |
| Nine Hells | Девять адов, Девять Адов | Девять Кругов Ада | BG1RUS-EET | 2: b7xcoran@498, 7XGrundblood@5 |
| Blushing Mermaid | Краснеющая, Краснеющей | Стыдливая Русалка | BG1RUS-EET | 2: 7xcoranj@71, 7xalorab@50 |
| Chult | Чалте | Чулт | BG1RUS-EET | 2: 7xcre97@110, 7xcrexx@38 |
| Ilvastarr | Илвастарр | Ильвастарр | BG1RUS-EET | 2: 7xajan@87, 7xajan@107 |
| Ilmater | Илматера | Ильматер | BG1RUS-EET | 2: 7xcoran@8, 7xcoran@12 |
| Mithrest | Мифрест | Митрест | BG2EE-russian | 2: 7xgar@11, 7xgar@204 |
| Beltyn | Белтина | Бельтин | iwd2_rus | 2: setup@593, setup@594 |
| Gyllian | Джиллиан | Гиллиан | BG1RUS-EET | 2: setup@628, bg1x24@48 |
| Gifos | Джифос | Гифос | iwd2_rus | 2: setup@1574, tiax-quayletob@5 |
| Wealdath | Вилдасу, Вилдасе | Веалдат | BG2EE-russian | 2: 7xcoranj@27, 7xcoranj@50 |
| Argrim | Агрим, Агримов | Аргрим | BG2EE-russian | 2: maralie@5, bg1x1@16 |
| Faenya | Фэйниа | Фаэния | BG2EE-russian | 2: 7xbranb@180, 7xbranb@184 |
| Szass Tam | Сзасса, Сзассу, Сзасс | Шазз Там | BG2EE-russian | 2: 7xxzarb@183, 7xxzarb@186 |
| Dwarven | дварфийского | дварфский | BG1RUS-EET | 1: interbanter@7 |
| Beholder | наблюдатель | созерцатель | BG1RUS-EET | 1: 7xquayb@191 |
| Luskan | Ласкана | Лускан | BG1RUS-EET | 1: maralie@18 |

## 2. Needs a decision (8 terms, 86 lines)

| English | Now | dict.csv | Source | Lines |
|---|---|---|---|---|
| Zhent | зентаримец, зентаримцев, зентаримца, зентаримцы, Зентаримец, Зентаримцы | зентиец | BG1RUS-EET | 30: xmmm1@1, 7xxzar@21, 7xxzar@22, mqfire1@7, mqfire1@9, kgsto2@41, crossbanter@191, 7xxzarb@192, 7xxzarb@270, 7xxzarb@291, 7xxzarb@296, 7xxzarb@341, 7xxzarb@343, 7xxzarb@352, 7xxzarb@362, 7xxzarb@481, 7xxzarb@511, 7xcrexx@176, xzar-montytob@19, xzar-montytob@27, xzar-montytob@48, xzar-montytob@54, 7xmontb@457, 7xmontb@458, 7xmontb@555, 7xmontb@627, 7xmontb@692, 7xmontb@706, 7xmontb@710, 7xmontb@719 |
| Seawolf | Морском Волке, Морского Волка, Морской Волк, Морского волка, Морском волке | Сивульф | BG2EE-russian | 17: tobbanter1@5, tobbanter1@331, tobbanter1@388, tobbanter1@411, tobbanter1@424, tobbanter1@445, interbanter@46, interbanter@64, 7xbranb@24, 7xbranb@112, 7xbranb@114, 7xbranb@124, setup@526, 7xbranj@115, 7xbranj@144, 7xbran@5, 7xbran@20 |
| Moonshae | Лунных Островов, Лунные острова, Лунные Острова, Лунных островов, Лунных островах, Лунных Островах | Муншаи | BG1RUS-EET | 12: tobbanter1@5, deekin@89, interbanter@0, interbanter@67, 7xbranb@1, 7xbranb@55, 7xbranb@66, 7xbranb@113, 7xbranb@292, setup@8013, 7xcre97@108, 7xbran@20 |
| Fiddlebender | Фиддльбендера, Фиддльбендер, Фиддлбендер | Скрипкогиб | iwd2_rus | 10: maralie@1, setup@1673, setup@1674, setup@1675, setup@1799, setup@1800, setup@1803, setup@1805, setup@1806, oswald@18 |
| Doppelganger | двойников, двойник, двойника | доппельгангер | BG1RUS-EET | 8: 7xxzar@5, 7xtiaxj@88, setup@1563, 7xtiax@21, 7xmula@7, 7xmula@10, 7xxzarb@211, 7xxzarb@510 |
| Farthington | Фартингтон | Пердингтон | BG2EE-russian | 6: bg1x10@278, bg1x10@844, bg1x10@850, bg1x10@884, bg1x10@886, bg1x10@887 |
| Longtooth | Длиннозуб, Длиннозуб' | Зубоскал | BG1RUS-EET | 3: b7xcoran@164, b7xcoran@173, b7xcoran@174 |
| Hillgnasher | Хиллгнашера | Холмоскрёб | BG2EE-russian | 2: 7xbranb@377, bg1x36@39 |

## 3. Rare names and single slips (83 terms, 99 lines)

| English | Now | dict.csv | Source | Lines |
|---|---|---|---|---|
| Slythe | Слайтер, Слайтера, Слайтом, Слайтере | Слит | BG1RUS-EET | 11: bg1x10@679, bg1x10@685, 7xski@36, setup@335, setup@1783, setup@1784, bg1x1@10, bg1x1@16, bg1x4@4, bg1x36@70, bg1x36@165 |
| Oriona | Ориона, Орион, Ориону | Ориана | BG2EE-russian | 4: bg1x10@713, 7xcre97@40, 7xcre97@123, 7xgar@117 |
| Hillsfar | Хилсфаром, Хилсфар | Хиллсфар | BG1RUS-EET | 2: 7xcoranj@12, setup@1773 |
| Khal | Кхал | Хал | BG2EE-russian | 2: setup@528, setup@529 |
| Uthgardt | Утгарда, утгардов | Утгардт | BG1RUS-EET | 2: bg1x2@38, setup@1444 |
| Saerloonian | Сэрлонианский | саэрлунский | BG2EE-russian | 2: kgsto7@9, setup@329 |
| Cloakshadow | Темному Плащу, Клоукшедоу | Плащ Теней | sod_rus | 2: 7xquayb@8, setup@1574 |
| Government District | район Правительства, Правительственном округе | Правительственный район | BG2EE-russian | 2: lwtownp@33, 7xxan@43 |
| Icelance | Иселанс | Ледяное копьё | iwd2_rus | 2: setup@554, setup@555 |
| Ahmson | Эмсон | Амсон | BG2EE-russian | 1: bg1x10@285 |
| Alemander | Алемандера | Эйлмандер | BG1RUS-EET | 1: tobbanter1@1019 |
| Aleson | Алесон | Эйлсон | BG2EE-russian | 1: 7xvolo@75 |
| Alibakkar | Аллибакаров | Алибаккар | BG2EE-russian | 1: 7xcre97@75 |
| Alvanna | Алванна | Альванна | BG2EE-russian | 1: 7xbranj@68 |
| Anauroch | Анарох | Анаурох | BG1RUS-EET | 1: deekin@53 |
| Anchorome | Анчорома | Анхором | BG1RUS-EET | 1: 7xtiaxb@45 |
| Ankheg | анкхегов | анкег | BG1RUS-EET | 1: 7xcrexx@181 |
| Arghain | Аргейном | Аргайн | BG1RUS-EET | 1: tobbanter1@648 |
| Baenre | Баэнре | Бэнр | BG1NPC | 1: setup@474 |
| Basilisk | Базилиск | василиск | BG1RUS-EET | 1: setup@354 |
| Bifflechips | Биффлечипсу | Биффлчипс | BG2EE-russian | 1: oswald@46 |
| Brielbara | Брильбары | Бриельбара | BG1RUS-EET | 1: bg1x27@5 |
| Celanil | Челанил | Селанил | BG1NPC | 1: setup@232 |
| Celvan | Сельван | Кельван | BG2EE-russian | 1: 7xtiaxb@233 |
| Cernd | Серднд | Сернд | BG2EE-russian | 1: 7xeldot@242 |
| Clangeddin Silverbeard | Сребобородого | Клангеддин Сребробородый | BG1RUS-EET | 1: b7xyes@17 |
| Claylan | Клэйлан | Клейлан | BG2EE-russian | 1: bg1x10@54 |
| Crimmor | Криморе | Криммор | BG2EE-russian | 1: 7xcrexx@28 |
| Cyrvisnea | Цирвиснея | Сирвиснея | BG2EE-russian | 1: setup@1755 |
| Cythandria | Цхандрии | Ситандрия | BG1RUS-EET | 1: 7xbranb@408 |
| D'aerthe | Д'Эрта | Д'аэрте | SandrahEET | 1: bg1x10@202 |
| Davaeorn | Даваорна | Даваэорн | BG1RUS-EET | 1: b7xyes@76 |
| Drizzt | Дризтом | Дриззт | BG1RUS-EET | 1: feyna@39 |
| Ewenn | Эвенн | Ивенн | BG2EE-russian | 1: bg1x36@164 |
| Exzesus | Эксесус' | Экзесус | BG1RUS-EET | 1: b7xsafa@149 |
| Feveran | Феверан | Феверон | iwd2_rus | 1: bg1x36@93 |
| Garrick | Гарик | Гаррик | BG1RUS-EET | 1: 7xgar@640 |
| Gaxx | Гакса | Гаксс | BG2EE-russian | 1: 7xtiaxb@0 |
| Gedlee | Джедли | Гедли | iwd2_rus | 1: setup@501 |
| Gibberling | гиберллинга | гибберлинг | BG1RUS-EET | 1: crossbanter@289 |
| Gijjal | Гиджал | Гидджал | BG2EE-russian | 1: 7xcrexx@167 |
| Homen | Оменом | Хомен | BG1NPC | 1: 7xxzarb@183 |
| Iltheia | Ильтейя | Илтейя | BG2EE-russian | 1: 7xgar@55 |
| Imnesvale | Имнесвэйл | Имнесвейл | BG2EE-russian | 1: xqnymph@8 |
| Ixilthetocal | Иксильтеока | Иксилтетокаль | BG2EE-russian | 1: sqsah01@0 |
| Joril | Йорил | Джорил | BG2EE-russian | 1: etbnpc1@20 |
| Khelben | Хельбена | Хелбен | BG1RUS-EET | 1: bg1x9@53 |
| Khellor | Хеллор | Келлор | BG2EE-russian | 1: bg1x10@285 |
| Lathander | Латгандерский | Латандер | BG1RUS-EET | 1: etbnpc2@31 |
| Leuthilspar | Лейтилспара | Леутилспар | NWNForBG | 1: bg1x5@55 |
| Lliira | Ллире | Ллиира | BG2EE-russian | 1: arena1@3 |
| Lysan | Лизан | Лисан | iwd2_rus | 1: bg1x10@963 |
| Mae'Var | Ма'Вара | Маэ'Вар | IWDEE-russian | 1: 7xsafaJ@285 |
| Magdelene | Магдалину | Магдалена | BG2EE-russian | 1: 7xcrexx@46 |
| Myrloch | Мирлоч | Мирлок | iwd2_rus | 1: 7xbranb@1 |
| Nasad | Назада | Насад | BG2EE-russian | 1: 7xsharj@257 |
| Odesseiron | Одиссейрон | Одессейрон | sod_rus | 1: b7xcoran@121 |
| Oopah | Опаха | Упа | BG1RUS-EET | 1: tqcre1@2 |
| Rashemen | Рашеман | Рашемен | BG1NPC | 1: 7xajan@257 |
| Reirrac | Рэйррак | Реиррак | BG2EE-russian | 1: 7xajan@80 |
| Rieltar | Риэлтара | Риелтар | BG1RUS-EET | 1: 7xyes@10 |
| Silvershield | Сильверщильд | Сильвершилд | BG1RUS-EET | 1: interbanter@187 |
| Skarmaen | Скармен | Скармэн | BG2EE-russian | 1: 7xcre97@63 |
| Ssussun | Ссассан | Ссуссун | BG2EE-russian | 1: b7xsafa@291 |
| Surthay | Суртая | Суртэй | BG1NPC | 1: 7xxzarb@183 |
| Tharchion | тарчионом | тархион | BG2EE-russian | 1: 7xxzarb@183 |
| Terrece | Террес | Террис | BG2EE-russian | 1: bg1x36@92 |
| Welther | Велфера | Вельтер | BG2EE-russian | 1: 7xcre97@19 |
| Witherjar | Уизержару | Вялгоршок | BG2EE-russian | 1: oswald@27 |
| Xan | Кзан | Ксан | BG1RUS-EET | 1: crossbanter@224 |
| Ysena | Йсена | Исена | BG1NPC | 1: 7xsharromance@192 |
| Scimitar | Ятаган | скимитар | BG1RUS-EET | 1: setup@245 |
| Cockatrice | Куролиск | кокатрис | NWNForBG | 1: setup@393 |
| Elma Spitwrack | Спайтрак | Эльма Спитрек | BG1RUS-EET | 1: bg1x10@723 |
| Stoneblade | Каменного Клинка | Закаменевший Клинок | BG1RUS-EET | 1: bg1x10@230 |
| Blacksheaf | Блэкшиф | Чёрный Сноп | iwd2_rus | 1: 7xxan@29 |
| Silverblade | Серебряный клинок | Сильверблейд | BG2EE-russian | 1: 7xsafaJ@86 |
| Moonbow | Луны | Лунная Радуга | iwd2_rus | 1: setup@465 |
| Heartlands | западный район | Срединные Земли | BG1RUS-EET | 1: 7xbran@40 |
| Bugbear | пугало | багбир | sod_rus | 1: b7xsafa@57 |
| Bitch Queen | Королевой-шлюхой | Королева-Стерва | BG1RUS-EET | 1: 7xsafaJ@164 |
| Netheril | Низеров | Нетерил | BG1RUS-EET | 1: deekin@53 |
| Festhall | Зал Фестиваля | Фестхолл | BG1RUS-EET | 1: 7xvolo@56 |

## 4. Wrong meaning (23 lines)

| Line | English | Problem |
|---|---|---|
| 7xmontb@102 | Candlekeep | «прямо в подсвечнике» вместо «в Кендлкипе» |
| 7xbranj@9 | Dynaheir | «Джахейрой» вместо «Динахейр» |
| b7xcoran@499 | Sune | «Сиськи Селуны» вместо «Суны» |
| 7xcrexx@221 | Tasloi | «Ты не газета!» вместо «таслой» |
| 7xcrexx@215 | Ogre | «рассказы о людях и тенях» вместо «об ограх и теневых тварях» |
| etbnpc2@47 | Halfling | «полуголодный вор» вместо «полурослик, вор» |
| etbnpc2@48 | Mind Flayer | пропущены пожиратели разума и слово «дроу» |
| feyna@24 | Ogre | «в качестве рабов-людоедов» вместо «в рабстве у огров»; «горных гномов» вместо «горных дварфов» |
| 7xcre97@51 | Quasit | пропущен «шоколадный квазит», «Они изысканны» ни к чему не относится |
| 7xcre97@53 | Quasit | пропущен «шоколадный квазит» |
| 7xbranj@90 | Beholder | «культ поклонения» вместо «культ созерцателя» |
| kgsto3@18 | Waterdeep | «знаменитого 'Уотердипа'» вместо «знаменитого Пэриса из Вотердипа»; «Катарис» вместо «Кватарису» |
| setup@8005 | Zhentil | «отправился в Зентарим»: Zhentil Keep - это крепость, «Зентильская Крепость» |
| setup@8006 | Zhentil | то же, что @8005 |
| 7xtiaxb@292 | Ghast | «призраки» вместо «вурдалаки» |
| tiax-quayletob@140 | Ghast | «призраков» вместо «вурдалаков» |
| tiax-quayletob@146 | Ghast | «призраков/призраки» вместо «вурдалаков/вурдалаки» |
| bg1x10@447 | Undercellar | «в Подземном городе» вместо «в Подполье» |
| bg1x10@902 | Spellhold | «Это что-то магическое?» вместо «Спеллхолд?» |
| deekin@125 | Ice Dragon Berserker Lodge | «Хранилище Ледяного Дракона Берсеркера» вместо «клан берсерков Ледяного дракона» |
| bg1x10@377 | Baldur's Gate | опечатка «Врота» |
| 7xquayp@32 | Wyrm's Crossing | «на Кресте Вирма в воротах Балдура» вместо «на Перекрёстке Змия во Вратах Балдура» |
| b7xcoran@173 | Ravenscar | «Равенскара» вместо «Воронова Шрама» |
