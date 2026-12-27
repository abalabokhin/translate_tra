"""Final glossary proposal. Priority: dict.csv and BG1, then CblblP's hand translation, then ours.

Reads mod_terms.csv (first proposal) and writes mod_terms_final.csv (dict.csv format),
reviewed_dictionary_final.csv (dict.csv + these terms, without a few false matches; use it for the translation)
and, in reviews/BS_Baldurans_Seatower: dictionary_review_final.csv, to_check.csv and cblblp_against_bg1.csv.
Put corrections in this file, not in the CSVs: every run rewrites them. Terms already merged into dict.csv are
left out of the outputs: correct those in dict.csv, which decides.
"""
import csv
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
TOOLS = REPO / 'tra_files_llm_translating'
REVIEW = TOOLS / 'reviews' / 'BS_Baldurans_Seatower' / 'dictionary_review_final.csv'
MOD = 'BS_Baldurans_Seatower'
read = lambda p: [r for r in csv.reader(open(p, encoding='utf-8-sig', newline='')) if r]

HUMAN = {
    'Airard': 'Айрард', 'Alguine': 'Альгуин', 'Alguine the Mad': 'Альгуин Безумный', 'Almiran': 'Алмиран',
    "Almiran's Scroll": 'Свиток Алмирана', 'Balduin': 'Балдуин', 'Baron Frohxlto': 'барон Фрокслто',
    'Frohxlto': 'Фрокслто', 'Blurt': 'Блюрт', 'Brydw': 'Брайдв', 'Head Winchman Brydw': 'старший лебёдчик Брайдв',
    'Cage the Rabbits': 'Отлов кроликов', 'Carloan Noname': 'Карлоан Никто', 'Noname': 'Никто',
    'Chain Tower': 'Башня Цепи', 'Dragon Tower': 'Башня Дракона', 'DragonTower': 'Башня Дракона',
    'Cookie': 'Повариха', 'Dorsay': 'Дорси', 'Dungarth': 'Дунгарт', 'Enshelled Black Pearl': 'Чёрная жемчужина',
    'Fiendfizzler': 'Крошащий демонов', 'Garalt': 'Гаральт', 'Gherkin': 'Геркин', 'Gondolainy': 'Гондолэйни',
    'Guthmere Patriar': 'семья Гутмир', 'Shattershield Patriar': 'семья Шаттершилд',
    'Hall of Future Memories': 'Зал Будущих Воспоминаний', 'Halls of Future Memories': 'Залы Будущих Воспоминаний',
    'Future Memory Library': 'Библиотека Будущих Воспоминаний', 'Book Of Planes': 'Книга Планов',
    'Iakhovas': 'Йаховас', "Iakhovas' Tooth": 'Зуб Йаховаса', "Iakhovas's Tooth": 'Зуб Йаховаса',
    'Tooth of Iakhovas': 'Зуб Йаховаса', 'Takhovas': 'Йаховас', 'Ilxigantl': 'Ильксигантл', 'Malastair': 'Маластер',
    'Melly': 'Мэлли', 'Mimic Powder': 'мимический порошок', 'Moggy': 'Могги', "Moggy's Favor": 'Милость Могги',
    "Moggy's Wrath": 'Гнев Могги', 'Moonshae Seas': 'Муншайское море', 'Sea of Moonshae': 'Муншайское море',
    'Muryial': 'Мюриэль', 'Old Temple Island': 'Остров Древнего Храма', 'Suth': 'сутовая древесина',
    'Suth Timber': 'Сутовая древесина', 'Suth Staff': 'Посох из сутовой древесины',
    'Suth Spear': 'Копьё из сутовой древесины', 'Alaza': 'Алаза', 'Azala': 'Алаза', 'Harbor Tower': 'Башня Бухты',
    'Seatower Prison': 'темница Морской Башни', 'Telmov': 'Телмов',
    'Silver Sphere Ioun Stone': 'Камень иоун «Серебряная сфера»', 'Young Lord Dlusker': 'юный лорд Дласкер',
    'Patriar': 'аристократический',
}
# Our wording that CblblP's text also uses.
SAME = {
    'Aldabert', 'Ammarindar', 'Bruce', 'Carloan', 'Diddy', 'Dlusker', 'Edgar', 'Fomthard', 'Gerrit',
    'Ghrumshrtl', 'Girdle of Doom', 'Golden Dragon Ale', 'Guoremor', 'Halfslinger', 'Hegomee', 'Holger',
    'Ivonne', 'Jai', 'Klaus', 'Lars', 'Lenard', 'Leonhard', 'Lime', 'Limmon', 'Manip', 'Mannuf', 'Margot',
    'Martina', 'Master Usher', 'Matha', 'Moonfire', 'Muck', 'Nathoriel', 'Purskal', 'Roryn', 'Sacred Tooth',
    'Shizell', 'Shuck', 'Silver Dart of Selûne', 'Silver Flail of Selûne', 'Souter', 'Springfall',
    'The Book Of Future Memories', 'Timothy', "Traitor's Tower",
}
BG1 = {  # BG1 wording overrides both proposals
    'Abbot Guoremor': ('настоятель Гуоремор', 'Head of the monastery of Ilmater'),
    "Balduran's Seatower Inn": ('гостиница Морской Башни Балдурана', 'Inn inside the fortress'),
    'Seatower Inn': ('гостиница Морской Башни', 'Inn inside the fortress'),
}
MODS = {  # English: (Russian, context or None to keep it, source column, basis)
    'Dragonsmere': ('Драгонмир', 'Source typo for Dragonmere, a lake in Cormyr', 'BG1NPC', 'BG1NPC'),
    'Ilmateri': ('последователь Ильматера', 'Also as an adjective: Ильматера', 'IWDEE-russian', 'IWDEE, IWD2'),
    'Cormytes': ('кормирцы', None, 'BG1RUS-EET', 'BG1'),
    'Kua Toan': ('куо-тоа', None, 'BG1NPC', 'BG1NPC'),
    'Stygia': ('Стигия', None, 'IWD2EE', 'IWD2EE'),
    "Kings' Tears": ('Королевские Слёзы', 'Name of a guild, one mention', MOD, 'ours'),
    'Barney': ('Барни', None, 'HTaM', 'HTaM'),
    'Patriar': ('аристократ', "Noble of Baldur's Gate, not a patriarch; Patriar family = аристократическая семья", MOD, 'CblblP'),
    # Context only. The Russian is ours: the 2024 branch of the mod is machine-translated and is not a source.
    'Jhaamdathan': ('джаамдатский', 'Name of a pantheon', MOD, 'ours'),
    'Talfiric': ('талфирский', 'Name of a pantheon', MOD, 'ours'),
}
NEW = [  # (English, Russian, context, source column, basis, CblblP)
    ('Storm Lord', 'Владыка Бурь', 'Title of Talos', 'BG1RUS-EET', 'BG1', ''),
    ('Red Wizard', 'Красный Волшебник', 'Member of the ruling order of Thay', 'BG1RUS-EET', 'BG1', ''),
    ('Red Wizards', 'Красные Волшебники', 'Ruling order of Thay', 'BG1RUS-EET', 'BG1', ''),
    ('Spine of the World', 'Хребет Мира', 'Mountain range in the far north', 'BG1RUS-EET', 'BG1', ''),
    ('Chosen of Mystra', 'Избранные Мистры', 'Mortals who carry a part of the power of Mystra', 'BG1RUS-EET', 'BG1', ''),
    ('Lords of the Golden Hills', 'лорды Золотых Холмов', 'Gnomish pantheon', 'sod_rus', 'SoD', ''),
    ('Netherese Empire', 'Нетерильская империя', 'Ancient empire of Netheril', 'sod_rus', 'SoD', ''),
    ('Calim Desert', 'Пустыня Калим', 'Desert in Calimshan', 'sod_rus', 'SoD', ''),
    ('Old Temple', 'Древний Храм', 'Ruined temple on Old Temple Island', MOD, 'CblblP', 'Древний Храм'),
    ('South Harbor Tower', 'Башня Южной Гавани', 'Fortification by the harbor', MOD, 'CblblP', 'Башня Южной Гавани'),
    ('Jose', 'Хосе', 'Male guard of the beacon', MOD, 'CblblP', 'Хосе'),
    ('Dorothea', 'Дороти', 'Female, addressed as Miss Dorothea', MOD, 'CblblP', 'Дороти'),
    ("Arla's Dragonsbane", 'Драконобойка Арлы', 'Sling, spelled Dragonbane in BG1; a false copy appears in the mod', 'BG1RUS-EET', 'BG1', 'Драконья Погибель Арлы'),
    ('Purple Dragon', 'Пурпурный Дракон', 'Symbol of Cormyr', 'BG1RUS-EET', 'BG1', ''),
    ('Elma Spitwrack', 'Эльма Спитрек', "Female dressmaker in Baldur's Gate", 'BG1RUS-EET', 'BG1', 'Эльма Спитрек'),
    ('Clangeddin Silverbeard', 'Клангеддин Сребробородый', 'Dwarven god of battle', 'BG1RUS-EET', 'BG1', ''),
    ('First Reader', 'Первый Чтец', 'Head of the library of Candlekeep', 'BG1RUS-EET', 'BG1', ''),
    ('Commander Scar', 'командир Скар', 'Flaming Fist commander', 'BG1RUS-EET', 'BG1', ''),
    ('Blade and Stars', 'Клинок и Звёзды', "Inn in Baldur's Gate", 'BG1RUS-EET', 'BG1', ''),
    ('Potion of Clarity', 'Зелье ясности', 'Magic item', 'BG1RUS-EET', 'BG1', ''),
    ('Ring of Weapon Skill', 'Кольцо оружейного мастерства', 'Magic item', MOD, 'CblblP', 'Кольцо оружейного мастерства'),
    ('Ring of Acid Immunity', 'Кольцо сопротивления кислоте', 'Magic item', MOD, 'CblblP', 'Кольцо сопротивления кислоте'),
    ('Sahuagin Chieftain', 'капитан сахуагинов', 'Creature name', 'BG2EE-russian', 'BG2EE', 'Капитан сахуагинов'),
    ('Baronial Guard', 'охранник барона', 'Guard of a sahuagin baron', 'BG2EE-russian', 'BG2EE', 'Страж знати'),
    ('Temple of Ilmater', 'храм Ильматера', 'Holy place, in the mod also called a monastery', 'BG2EE-russian', 'BG2EE', 'Монастырь Ильматера'),
    ('Seatower Commander', 'комендант Морской Башни', 'Officer in charge of the fortress', MOD, 'CblblP', 'комендант'),
    ('Treasury', 'казначейство', 'Office of the fortress that pays money out', MOD, 'CblblP', 'Казначейство'),
    ('Swords of the Lady', 'Мечи Леди', 'Order of the church of Selûne', MOD, 'CblblP', 'Мечи Леди'),
    ('Oracle of the Moon', 'Оракул Луны', 'Rank in the church of Selûne', MOD, 'CblblP', 'Оракул Луны'),
    ('Oracles of the Moon', 'Оракулы Луны', 'Rank in the church of Selûne', MOD, 'CblblP', 'Оракулы Луны'),
    ('Restless Dead', 'Неупокоенный мертвец', 'Undead creature, adapt for number', MOD, 'CblblP', 'Неупокоенный мертвец'),
    ('The One Who Swims With Sekolah', 'Тот, Кто Плывёт с Секолахом', 'Title in the story of the sahuagin relic', MOD, 'ours', ''),
    ('Infinite Staircase', 'Бесконечная Лестница', 'Planar passage', 'Call-of-the-Lost-Goddess', 'Call-of-the-Lost-Goddess', ''),
]
CBLBLP_REJECTED = {  # his wording where BG1 or dict.csv decides otherwise
    "Balduran's Seatower": 'Морская Крепость Балдурана', 'Seatower of Balduran': 'Морская Крепость Балдурана',
    'Betsy': 'Бэтси', 'Fuller': 'Фаллер',
    'Telmov': 'Тэлмо / Телмов',
    'Abbot Guoremor': 'настоятель монастыря, Гуоремор', 'Seatower Inn': 'гостиница',
}

old = read(HERE / 'mod_terms.csv')
missing = (HUMAN.keys() | BG1.keys() | CBLBLP_REJECTED.keys()) - {r[0] for r in old}
assert not missing, missing
base = read(TOOLS / 'dict.csv')
known = {r[0].casefold() for r in base}
final, review = [], []
for en, ru, context, source in old:
    new, basis = ru, 'ours' if source == MOD else source
    if en in MODS:
        new, note, source, basis = MODS[en]
        context = note or context
    elif en in BG1:
        (new, context), basis = BG1[en], 'BG1 wording'
    elif en in HUMAN:
        assert source == MOD, en
        new, basis = HUMAN[en], 'CblblP'
    if basis == 'ours' and en in SAME:
        basis = 'ours, same as CblblP'
    final.append([en, new, context, source])
    review.append([en, new, basis, context, CBLBLP_REJECTED.get(en, HUMAN.get(en, '')), ru if ru != new else ''])
for en, ru, context, source, basis, human in NEW:
    final.append([en, ru, context, source])
    review.append([en, ru, basis, context, human, '(new)'])
assert len({r[0].casefold() for r in final}) == len(final)

# CONFLICTS: CblblP's wording that BG1 or dict.csv overrides, for the user and for CblblP.
CONFLICTS = [  # no commas inside fields, so the file reads as plain comma-separated lines
    ("Balduran's Seatower", 'Морская Крепость Балдурана', 'Морская Башня Балдурана', 'BG1 @18824 @18827', 'bst_setup (100 строк); bst_setup_ee (15 строк); worldmap'),
    ("Arla's Dragonsbane", 'Драконья Погибель Арлы', 'Драконобойка Арлы', 'BG1 @23962', 'bst_setup @506 @507 @730 @731 @1312 @1327 @1332 @1338; bst_setup_ee @507'),
    ('Betsy', 'Бэтси', 'Бетси', 'BG1 @19518 (другой персонаж)', 'bst_setup @139 @535 @536 @537 @792; bst_setup_ee @536 @537'),
    ('Fuller', 'Фаллер', 'Фуллер', 'BG1 @16180', 'bst_setup @176'),
    ('Baronial Guard', 'Страж знати', 'Охранник барона', 'BG2EE @31071', 'bst_setup @183'),
    ('Temple of Ilmater', 'Монастырь Ильматера', 'Храм Ильматера', 'BG2EE @4402; IWDEE; IWD2', 'bst_setup @31'),
    ('Painbearer', '«боль-выносящие»', 'Мученик', 'IWD2 @38097', 'bst_setup @1025 (игра слов; можно оставить)'),
]
# Combinations and spelling variants that dict.csv and the remaining terms already cover.
REDUNDANT = {
    "Almiran's Scroll", 'Amnian Bitter Liqueur', 'Baron Frohxlto', 'Baron Ghrumshrtl', "Balduran's Tower",
    "Balduran's Boots", 'Boots of Balduran', "Balduran's Silver Fork", 'Silver Fork of Balduran',
    "Iakhovas' Tooth", "Iakhovas's Tooth", 'Tooth of Iakhovas', 'Young Lord Dlusker', 'Carloan Noname', 'Manip Limmon',
    'Seatower Island', "Balduran's Seatower", 'Seatower of Balduran', "Balduran's Seatower Inn", 'Duke Eltan',
    'Commander Scar', 'The Bitch Queen', 'Nashkel Mines', 'Nashkel Carnival', 'Flaming Fist Mercenary',
    "Jopalin's Tavern", 'King Ixilthetocal', 'Greenstone Amulet', 'Suth Timber', 'Suth Staff', 'Suth Spear',
    "Book Of Future Memories'", 'Oracles of the Moon', 'Red Wizards', "Dradeel's Tower", 'Chionthar Tower',
    'The Watch',  # ordinary words, and the lowercase Russian also matches "the watch"
    'Head Winchman Brydw', 'Alguine the Mad', 'Sea of Moonshae', 'Umberleeeee',  # typos of names stay: they would be translated literally
}
# Ordinary words: any synonym is fine (user, 2026-12-26). Only names belong in the dictionary.
REDUNDANT |= {
    'Abbot Guoremor', 'Baronial Guard', 'Black Lens', 'Cage the Rabbits', 'Enshelled Black Pearl', "Halfslinger's Ale",
    'Honeybread', 'Mimic Powder', "Queen's Temple", 'Restless Dead', 'Ring of Acid Immunity', 'Ring of Weapon Skill',
    'Sahuagin Chieftain', 'Seacave', 'Seatower Commander', 'Seatower Inn', 'Seatower Prison', 'Temple of Ilmater', 'Treasury',
}
assert REDUNDANT <= {r[0] for r in final}, REDUNDANT - {r[0] for r in final}
final = [r for r in final if r[0] not in REDUNDANT]
review = [r for r in review if r[0] not in REDUNDANT]
# Merged terms: dict.csv has them, including any later corrections.
final = [r for r in final if r[0].casefold() not in known]
review = [r for r in review if r[0].casefold() not in known]
order = lambda r: r[0].casefold()


def write(path, rows):
    with open(path, 'w', encoding='utf-8', newline='') as handle:
        csv.writer(handle, lineterminator='\n').writerows(rows)


# In this mod these shared entries only match ordinary English or nothing ("Er, boss?", "not familiar with").
EXCLUDE = {'Er', 'Familiar', 'Wa'}
# BG1 uses both words: оборотень in dialogue, ликантроп in item texts. dict.csv has only the second and no comment.
base = [[*r[:2], 'In item descriptions; in dialogue use оборотень, as BG1 does', r[3]] if r[0] == 'Lycanthrope' else r for r in base]
write(HERE / 'reviewed_dictionary_final.csv', sorted([r for r in base if r[0] not in EXCLUDE] + final, key=order))
if final:  # once every term is in dict.csv, keep the lists as they were reviewed
    write(HERE / 'mod_terms_final.csv', sorted(final, key=order))
    write(REVIEW, [['English', 'Russian', 'Basis', 'Context', "CblblP's wording", 'Proposal of 25 December, if changed']]
          + sorted(review, key=order))
    write(REVIEW.with_name('cblblp_against_bg1.csv'), [['Оригинал', 'Сейчас', 'В играх / словаре', 'Источник', 'Строки']]
          + [list(r) for r in CONFLICTS])
    write(REVIEW.with_name('to_check.csv'), [['English', 'Russian', 'Context']]
          + [[r[0], r[1], r[3]] for r in sorted(review, key=order) if r[2] == 'ours'])
print(len(final), 'terms;', sum(r[5] not in ('', '(new)') for r in review), 'changed;', len(NEW), 'new')
