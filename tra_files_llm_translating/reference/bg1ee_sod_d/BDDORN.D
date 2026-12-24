// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDORN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDORN~

IF ~  AreaCheck("bd4700")
GlobalLT("bd_plot","global",570)
~ THEN BEGIN 0 // from:
  SAY #67441 /* ~Дьявол ждет. Я готов сражаться.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dorn_kicked_mdd1330","global",1)
SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
HappinessLT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #60672 /* ~Это всё, <CHARNAME>. Продолжай унижаться, выполняя капризы слабых, если хочешь. Но я не буду прислуживать вместе с тобой.~ [BD60672] */
  IF ~~ THEN REPLY #60673 /* ~Ты расстраиваешь меня, Дорн. Ты и впрямь настолько слеп и не видишь пользы в правильных поступках?~ */ GOTO 4
  IF ~~ THEN REPLY #60674 /* ~В самом деле? Мне казалось, тебе нравится служить другим.~ */ GOTO 2
  IF ~~ THEN REPLY #60675 /* ~Ой, да брось. Это не так плохо, как всё остальное.~ */ GOTO 3
  IF ~~ THEN REPLY #60676 /* ~Ты станешь служить мне, если понимаешь, что хорошо для тебя, полуорк.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #60677 /* ~Ты заходишь слишком далеко, <PRO_RACE>. Вместе мы могли бы сотворить великие вещи, ты и я. Но ты выбрал другую сторону. И это станет твоей последней ошибкой.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
ChangeAIScript("bdpal01",GENERAL)
ChangeAIScript("",DEFAULT)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #60678 /* ~Ты что, пытаешься внушить мне мои же мысли? Я до сих пор терпел твои причуды, но моё терпение лопнуло, как и наш союз. Прочь с дороги.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #60679 /* ~Что касается тягот, то я бы хотел унести с собой твоё разочарование. А что до твоего вопроса, да, несомненно, есть выгода в том, чтобы делать «добро». Выгода для жалкого сброда, который пользуется твоей драгоценной нравственностью. И не более. А теперь прочь с дороги. Я могу пройти мимо тебя или по тебе. Выбор за тобой.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #60680 /* ~Очень немногие стали бы разговаривать со мной в таком тоне. И ещё меньше, кто остался бы в живых после этого. Прочь с дороги, <CHARNAME>. Отойди, пока ты можешь это сделать.~ */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 6 // from:
  SAY #66328 /* ~Ты отважился попасть в логово своих врагов, но предлагаешь мне держаться сзади? Я думал, ты умнее.~ [BD66328] */
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dorn")
~ THEN REPLY #66329 /* ~Жди меня у входа в склеп.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 7
  IF ~~ THEN REPLY #66330 /* ~Подожди здесь некоторое время. Я вернусь, если ты мне понадобишься.~ */ GOTO 7
  IF ~~ THEN REPLY #66331 /* ~Я достаточно умен, чтобы понимать, что последователи Саревока не будут легко побеждены. Оставайся со мной и сохраняй свое остроумие.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0 6.1
  SAY #66332 /* ~Когда ты осознаешь свою ошибку, ты знаешь, где меня найти.~ [BD66332] */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.2
  SAY #66333 /* ~У меня достаточно ума, но в этом месте мой клинок будет полезнее.~ [BD66333] */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 9 // from:
  SAY #57158 /* ~Это что, какая-то шутка? Если так, то мне не смешно.~ [BD57158] */
  IF ~  GlobalGT("bd_npc_camp_chapter","global",1)
GlobalLT("bd_npc_camp_chapter","global",5)
OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("dorn")
~ THEN REPLY #57159 /* ~Это не шутка, Дорн. Возвращайся в лагерь. Если ты будешь нужен, я найду тебя там.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 10
  IF ~~ THEN REPLY #57160 /* ~Я бы хотел, чтобы ты временно остался здесь. Если ты понадобишься, я найду тебя здесь.~ */ GOTO 10
  IF ~~ THEN REPLY #57161 /* ~Конечно, это шутка. Я тебя провёл, не так ли?~ */ GOTO 11
  IF ~~ THEN REPLY #57162 /* ~Я передумал. Оставайся со мной.~ */ GOTO 12
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #57163 /* ~Только глупец может отказаться от такого союзника, как я. Глупцы для меня бесполезны. Я бы мог сказать, что с тобой будет всё хорошо, <CHARNAME>, но без моей помощи - ты обречён.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.2
  SAY #57164 /* ~Едва ли. Только глупец может отказаться от такого союзника, как я. Поскольку ты не глуп, я и не сомневался, что ты так не поступишь.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.3
  SAY #57165 /* ~Мудрое решение. А теперь давай обсудим наши дела.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #57166 /* ~Тогда давай вместе насладимся тишиной.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #65632 /* ~Ха! Если бы мой клинок был таким же острым, как язык шлюхи.~ [BD65632] */
  IF ~~ THEN EXTERN ~BDPFAUG~ 19
END

IF ~  AreaCheck("bd4300")
GlobalGT("bd_plot","global",585)
~ THEN BEGIN 15 // from:
  SAY #65635 /* ~Освободительный поход Сияющей Леди разгромлен. Мой шеф будет очень доволен сегодняшними делами.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_release_dorn","bd2000",0)
Global("bd_crusaders_retreat","bd2000",1)
AreaCheck("bd2000")
~ THEN BEGIN 16 // from:
  SAY #42508 /* ~Освободите меня из этой клетки, черви! Освободите и познаете мой гнев!~ [BD42508] */
  IF ~~ THEN REPLY #42509 /* ~Дорн Иль-Кхан. Не ожидал<PRO_HIMHER> увидеть тебя в клетке.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 19
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42510 /* ~Кто в здравом уме решит столкнуться с гневом могущественного Дорн Иль-Кхана?~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ EXTERN ~BDMINSCJ~ 53
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #42510 /* ~Кто в здравом уме решит столкнуться с гневом могущественного Дорн Иль-Кхана?~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 19
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #42511 /* ~Назови свое имя, полуорк. Расскажи мне как так получилось, что ты оказался в клетке освободительного похода.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ EXTERN ~BDDYNAHJ~ 90
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #42511 /* ~Назови свое имя, полуорк. Расскажи мне как так получилось, что ты оказался в клетке освободительного похода.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 17
  IF ~~ THEN REPLY #42512 /* ~Ты не в том положении, чтобы что-то требовать.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 18
END

IF ~~ THEN BEGIN 17 // from: 16.4
  SAY #42513 /* ~Я Дорн из клана Иль-Кхан. Освободи меня!~ [BD42513] */
  IF ~~ THEN REPLY #42514 /* ~Я <CHARNAME>, спасите<PRO_SONDAUGHTER> Врат Балдура. Назови мне хоть одну причину, почему мне стоит освободить тебя из этой клетки.~ */ GOTO 19
  IF ~  IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42515 /* ~Возможно, освобожу... после того, как ты расскажешь мне, как оказался в этой клетке.~ */ EXTERN ~BDJAHEIJ~ 18
  IF ~  !IsValidForPartyDialogue("JAHEIRA")
~ THEN REPLY #42515 /* ~Возможно, освобожу... после того, как ты расскажешь мне, как оказался в этой клетке.~ */ GOTO 18
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42516 /* ~Я освобожу тебя, Дорн Иль-Кхан, ты явно не друг Сияющей Леди.~ */ EXTERN ~BDRASAAJ~ 14
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42516 /* ~Я освобожу тебя, Дорн Иль-Кхан, ты явно не друг Сияющей Леди.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 16.5 17.2 19.0 20.0 24.0 25.0
  SAY #42517 /* ~Я пытался убить священника Хорморна, одного из близких советников Каэлар. Я не ожидал вторжения Баргеста.~ [BD42517] */
  IF ~~ THEN REPLY #42518 /* ~Ты больше не услышишь о Баргесте, но есть и другие там, откуда он пришел. Присоединяйся ко мне. Вместе, <CHARNAME> и Дорн Иль-Кхан поставят Каэлар на колени.~ */ GOTO 21
  IF ~  OR(2)
!See("bddugraf")
Dead("bddugraf")
~ THEN REPLY #42519 /* ~Следуй за этими наемниками, Дорн Иль-Кхан. Они отведут тебя в наш лагерь.~ */ GOTO 23
  IF ~  See("bddugraf")
!Dead("bddugraf")
~ THEN REPLY #42519 /* ~Следуй за этими наемниками, Дорн Иль-Кхан. Они отведут тебя в наш лагерь.~ */ EXTERN ~BDDUGRAF~ 4
  IF ~  OR(2)
!See("bddugraf")
Dead("bddugraf")
~ THEN REPLY #42520 /* ~Откройте клетку полуорка. Доставьте его в лагерь. Он присоединиться к нам в нашем путешествии в Драконье Копье.~ */ GOTO 23
  IF ~  See("bddugraf")
!Dead("bddugraf")
~ THEN REPLY #42520 /* ~Откройте клетку полуорка. Доставьте его в лагерь. Он присоединиться к нам в нашем путешествии в Драконье Копье.~ */ EXTERN ~BDDUGRAF~ 4
END

IF ~~ THEN BEGIN 19 // from: 16.0 16.2 17.0
  SAY #42521 /* ~<CHARNAME>. Значит, проблемы освободительного похода это твоих рук дело. Отлично сработано. Я надеялся сделать то же самое.~ [BD42521] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 20 // from: 17.4
  SAY #42522 /* ~Крестовый поход — для дураков. Все, кто стремится под знамя Сияющей Леди, ослеплены ложным светом. И слепых легко убить, или, по крайней мере, мне так казалось.~ [BD42522] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 21 // from: 18.0
  SAY #42523 /* ~Я с тобой. Хорморн сейчас для меня недосягаем, но я не остановлюсь, пока не увижу еще больше пролитой крови крестоносца.~ [BD42523] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59743,INFO)
Unlock("Cages_Left")
OpenDoor("Cages_Left")
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #42525 /* ~Делай, как они говорят, малыш. Тебе не нужно меня бояться. Я охочусь на более крупную дичь, чем ты.~ [BD42525] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 18.1 18.3 22.0
  SAY #42526 /* ~Я буду ждать тебя в этом лагере, о котором ты говоришь. А пока прощай.~ [BD42526] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59744,INFO)
Unlock("Cages_Left")
OpenDoor("Cages_Left")
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #42529 /* ~Твои слова ранили меня, милая леди. Я ищу уничтожения освободительного похода, как тебе известно, или тебя здесь не было бы сейчас. Мы должны объединить силы. Что касается того, как я оказался здесь...~ [BD42529] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 25 // from:
  SAY #42532 /* ~Ты ничего не знаешь обо мне, женщина. Ты бы не стояла, где стоишь, не разделяй мы одни и те же цели.~ [BD42532] */
  IF ~~ THEN GOTO 18
END

IF ~  Global("bd_release_dorn","bd2000",0)
GlobalLT("bd_plot","global",250)
AreaCheck("bd2000")
~ THEN BEGIN 26 // from:
  SAY #42645 /* ~Забудь о троллях. Ты всего лишь корм для них. У меня, однако, есть что предложить, если освободишь меня.~ [BD42645] */
  IF ~~ THEN REPLY #42646 /* ~Мне от тебя ничего не нужно.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 28
  IF ~~ THEN REPLY #42647 /* ~Дорн Иль-Кхан. Не ожидал<PRO_HIMHER> увидеть тебя в клетке. Что случилось?~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 27
  IF ~~ THEN REPLY #42648 /* ~Кто ты? Как ты оказался пленником освободительного похода?~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 37
  IF ~~ THEN REPLY #42649 /* ~Не притворяйся, что ты другой. Знаю, как ты обходишься со своими врагами, Дорн Иль-Кхан.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",1)
~ GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.1 26.3
  SAY #42650 /* ~<CHARNAME>. Что ты тут делаешь?.. Нет, это меня не волнует. Открой клетку. Освободи меня.~ [BD42650] */
  IF ~~ THEN EXTERN ~BDTROLL1~ 1
END

IF ~~ THEN BEGIN 28 // from: 26.0 29.1 29.4 33.1 34.1 36.1 39.1 41.1
  SAY #42651 /* ~Ты не можешь оставить меня здесь. Открой клетку. Проклятье, открой ее!~ [BD42651] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from:
  SAY #42653 /* ~Тише, паразиты. Разумные существа говорят. Чего ты ждешь, <CHARNAME>? Освободи меня!~ [BD42653] */
  IF ~~ THEN REPLY #42654 /* ~Дай мне хоть одну вескую причину, почему мне следует хотя бы допустить возможность выпустить тебя из этой клетки.~ */ GOTO 32
  IF ~~ THEN REPLY #42655 /* ~Боюсь, я не могу этого сделать... не сейчас. Потерпи. Я вернусь к тебе, когда сделаю то, что мне нужно.~ */ GOTO 28
  IF ~~ THEN REPLY #42656 /* ~Возможно, так и сделаю... после того, как ты расскажешь мне, как попал в эту клетку.~ */ GOTO 33
  IF ~~ THEN REPLY #42657 /* ~Если освобожу, ты будешь сражаться на моей стороне против освободительного похода?~ */ GOTO 30
  IF ~~ THEN REPLY #42658 /* ~Я не подчиняюсь приказам полуорков в клетках. Всего хорошего... насколько это возможно, учитывая твои обстоятельства.~ */ GOTO 28
END

IF ~~ THEN BEGIN 30 // from: 29.3
  SAY #42659 /* ~Я буду сражаться на твоей стороне, на стороне Латандера, на стороне любого, кто решит пролить кровь освободителей.~ [BD42659] */
  IF ~~ THEN REPLY #42660 /* ~Мы увидим много ее, прежде, чем всё это закончится. Присоединяйся ко мне, Дорн Иль-Кхан.~ */ GOTO 31
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #42661 /* ~Как ты стал пленником освободительного похода?~ */ EXTERN ~BDDYNAHJ~ 89
  IF ~  !IsValidForPartyDialogue("DYNAHEIR")
~ THEN REPLY #42661 /* ~Как ты стал пленником освободительного похода?~ */ GOTO 33
  IF ~~ THEN REPLY #42662 /* ~<CHARNAME> и Дорн Иль-Кхан. Из нас выйдет отличная команда: ты и я.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0 30.3 34.0 36.2 39.2
  SAY #42663 /* ~Те освободители, которые переживут наше наступление, будут содрогаться, услышав наши имена.~ [BD42663] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",4)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
  IF ~  Detect("bdcage")
!Dead("bdcage")
~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",4)
Unlock("Cages_Left")
OpenDoor("Cages_Left")
SetGlobal("bd_dorn_join","global",1)
ChangeSpecifics(Myself,ALLIES)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ActionOverride("bdcage",Enemy())
DisplayStringHead("bdcage",42634)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.0
  SAY #42664 /* ~Хм-м-м. Если ты служишь Каэлар, то поступишь мудро, оставив меня там, где я есть. Но если ты хочешь увидеть, как она и ее стадо крестьян будут уничтожены — значит у нас общий враг, а мы союзники.~ [BD42664] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 29.2 30.2 32.0 37.0 38.0 42.0
  SAY #42665 /* ~Меня схватили, когда я пытался убить Почтенного Брата Хорморна, священника Каэлар. Я не ожидал, что тот, кого они называют Баргестом помешает моей миссии.~ [BD42665] */
  IF ~  Global("bd_barghest_plot","global",0)
~ THEN REPLY #42667 /* ~Баргест?~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 34
  IF ~~ THEN REPLY #42668 /* ~Я не могу рисковать тем, что ты помешаешь моей. Я вернусь освободить тебя, когда выполню то, что запланировал<PRO_HIMHER>.~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 28
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42669 /* ~К югу отсюда есть лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ EXTERN ~BDRASAAJ~ 13
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42669 /* ~К югу отсюда есть лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
SetGlobal("bd_release_dorn","bd2000",2)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
  IF ~~ THEN REPLY #42670 /* ~Каэлар не богиня. У нее нет священников. Зачем ты желал смерти этому Хорморну?~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #42671 /* ~Он командует местными крестоносцами. Мощный воин. Он будет достойной жертвой для моего покровителя, Ур-Готоза.~ [BD42671] */
  IF ~~ THEN REPLY #42672 /* ~Присоединяйся ко мне, Дорн Иль-Кхан. Вместе мы сокрушим Каэлар и ее приспешников.~ */ GOTO 31
  IF ~~ THEN REPLY #42673 /* ~Не сомневаюсь в этом, если бы ты был на свободе.~ */ GOTO 28
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42674 /* ~Не так далеко на юго-востоке ты найдешь лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ EXTERN ~BDRASAAJ~ 13
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #42674 /* ~Не так далеко на юго-востоке ты найдешь лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",2)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
END

IF ~  Global("bd_release_dorn","bd2000",2)
~ THEN BEGIN 35 // from: 49.1 50.0
  SAY #42675 /* ~Благодаря тебе, я покинул эту клетку, а это многое значит. Я прощу твою дерзость... на этот раз. Когда мы снова встретимся в том лагере, о котором ты говоришь, то прояви осторожность и не пытайся мною командовать.~ [BD42675] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59744,INFO)
SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 33.4
  SAY #42676 /* ~Я выполняю просьбу своего покровителя, Ур-Готоза. Это он потребовал смерти Хорморна. Я подвел его.~ [BD42676] */
  IF ~~ THEN REPLY #42677 /* ~С какой целью?~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 39
  IF ~~ THEN REPLY #42678 /* ~Ну, ты всего лишь один полуорк, и освободителей довольно много. Я думаю, что со временем он простит тебя. Боюсь, тебе придется пока остаться в клетке, но не бойся — я скоро вернусь, чтобы освободить тебя.~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 28
  IF ~~ THEN REPLY #42679 /* ~Присоединяйся ко мне и у тебя появится возможность искупить свою вину перед ним. Мы прольем кровь освободителей бочками.~ */ DO ~SetGlobal("BD_PC_KNOWS_HORMORN","global",1)
~ GOTO 31
END

IF ~~ THEN BEGIN 37 // from: 26.2
  SAY #42680 /* ~Я Дорн Иль-Кхан.~ [BD42680] */
  IF ~~ THEN GOTO 33
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 116
END

IF ~~ THEN BEGIN 38 // from:
  SAY #42682 /* ~Меня так называют, однако я не заслужил этого прозвища.~ [BD42682] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 39 // from: 36.0
  SAY #42683 /* ~Мой хозяин не считает нужным рассказывать мне о своих планах, и я не настолько глуп, чтобы расспрашивать его.~ [BD42683] */
  IF ~~ THEN REPLY #42684 /* ~К юго-востоку отсюда ты найдешь лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",2)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
  IF ~~ THEN REPLY #42685 /* ~Да, так, наверное, разумнее. Ладно, я пока не могу выпустить тебя из клетки, но не падай духом. Я скоро вернусь, чтобы освободить тебя.~ */ GOTO 28
  IF ~~ THEN REPLY #42686 /* ~Присоединяйся ко мне, и у тебя появится возможность искупить свою вину. Мы будем купаться в крови освободителей!~ */ GOTO 31
END

IF ~  Global("bd_release_dorn","bd2000",3)
~ THEN BEGIN 40 // from: 49.2 50.1
  SAY #42687 /* ~О, да. Да, так и сделаем. Осмотрись. Менее часа назад я видел, как двое освободителей держали мой клинок — оружие, украденное у меня, должно быть где-то рядом.~ [BD42687] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59743,INFO)
JoinParty()
~ EXIT
  IF ~  Detect("bdcage")
!Dead("bdcage")
~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",4)
SetGlobal("bd_dorn_join","global",1)
ChangeSpecifics(Myself,ALLIES)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ActionOverride("bdcage",Enemy())
DisplayStringHead("bdcage",42634)
~ EXIT
  IF ~  GlobalGT("bd_release_dorn","bd2000",3)
~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59743,INFO)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #42688 /* ~Ты еще можешь помочь. Пешки Сяющей Леди осмелились держать меня в клетке. МЕНЯ. Они поплатятся за это.~ [BD42688] */
  IF ~~ THEN REPLY #42689 /* ~Поплатятся... позже. А пока, убирайся отсюда. К югу отсюда есть лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",2)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
  IF ~~ THEN REPLY #42690 /* ~И именно поэтому я еще не могу выпустить тебя из клетки... ты обрушишь весь крестовый поход на мою голову. Однако, не отчаивайся... я скоро вернусь, чтобы освободить тебя.~ */ GOTO 28
  IF ~~ THEN REPLY #42691 /* ~Тогда присоединяйся ко мне. Вместе мы заставим их поплатиться.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",3)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #42693 /* ~Я скорее буду трупом, чем заключенным. Что касается того, как я оказался здесь...~ [BD42693] */
  IF ~~ THEN GOTO 33
END

IF ~  OR(2)
Global("bd_release_dorn","bd2000",1)
GlobalGT("bd_plot","global",249)
OR(2)
Global("bd_release_dorn","bd2000",1)
Global("bd_release_dorn","bd2000",0)
AreaCheck("bd2000")
~ THEN BEGIN 43 // from:
  SAY #42695 /* ~Снова ты. Освободи меня... СЕЙЧАС ЖЕ.~ [BD42695] */
  IF ~~ THEN REPLY #42696 /* ~Я не собираюсь этого делать.~ */ GOTO 45
  IF ~~ THEN REPLY #42697 /* ~Скоро, Дорн. Скоро.~ */ GOTO 44
  IF ~~ THEN REPLY #42698 /* ~Хорошо. Мои союзники не отказались бы от такого, как ты в битве против Каэлар.~ */ GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 43.1
  SAY #42699 /* ~Надеюсь, это так. Я не отличаюсь большим терпением.~ [BD42699] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 45 // from: 43.0
  SAY #42700 /* ~Глупо с твоей стороны делать врагом того, кто мог бы стать союзником. Смотри не пожалей об этом.~ [BD42700] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 46 // from: 43.2
  SAY #42701 /* ~Отлично. Давай быстрее, пока освободители не очухались.~ [BD42701] */
  IF ~~ THEN REPLY #42702 /* ~Вообще-то, я передумал<PRO_HIMHER>.~ */ GOTO 47
  IF ~  !Race(Player1,HALFORC)
~ THEN REPLY #42703 /* ~Я знаю, что делаю, полуорк.~ */ GOTO 48
  IF ~  Race(Player1,HALFORC)
~ THEN REPLY #66135 /* ~Я знаю, что я делаю.~ */ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #42704 /* ~Играешь в игры с Дорн Иль-Кханом? Тебе повезло, что эта решетка находится между нами.~ [BD42704] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from: 46.1 46.2
  SAY #42705 /* ~Тогда делай это.~ [BD42705] */
  IF ~~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",4)
StartCutSceneMode()
StartCutSceneEx("bdcut276",FALSE)
~ EXIT
  IF ~  Detect("bdcage")
!Dead("bdcage")
~ THEN DO ~SetGlobal("bd_release_dorn","bd2000",4)
Unlock("Cages_Left")
OpenDoor("Cages_Left")
SetGlobal("bd_dorn_join","global",1)
AddJournalEntry(59743,INFO)
ChangeSpecifics(Myself,ALLIES)
ChangeEnemyAlly(Myself,GOODBUTBLUE)
ActionOverride("bdcage",Enemy())
DisplayStringHead("bdcage",42634)
~ EXIT
END

IF ~  Global("bd_release_dorn","bd2000",4)
AreaCheck("bd2000")
~ THEN BEGIN 49 // from:
  SAY #42706 /* ~Да. Да! Немногие вещи хороши также, как свобода.~ [BD42706] */
  IF ~~ THEN REPLY #42707 /* ~Рад<PRO_HIMHER> помочь.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
~ GOTO 50
  IF ~~ THEN REPLY #42708 /* ~Ну, наслаждайся свободой спокойно, по крайне мере, пока не доберешбся до лагеря. К югу отсюда есть лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
~ GOTO 35
  IF ~~ THEN REPLY #42709 /* ~Кровь твоих тюремщиков, несомненно, будет одна из них. Присоединяйся ко мне, и мы будем пить ее ведрами.~ */ DO ~SetGlobal("bd_release_dorn","bd2000",5)
SetGlobal("bd_dorn_join","global",1)
~ GOTO 40
END

IF ~~ THEN BEGIN 50 // from: 49.0
  SAY #42710 /* ~Ты еще можешь помочь. Пешки Сяющей Леди осмелись держать меня в клетке. МЕНЯ. Они поплатятся за это.~ [BD42710] */
  IF ~~ THEN REPLY #42711 /* ~Поплатятся... позже. А пока, убирайся отсюда. К югу отсюда есть лагерь Пламенного Кулака. Скажи им, что ты от <CHARNAME>. Они позаботятся о тебе до моего возвращения.~ */ GOTO 35
  IF ~~ THEN REPLY #42712 /* ~Тогда присоединяйся ко мне. Вместе мы заставим их поплатиться.~ */ GOTO 40
END

IF ~  AreaCheck("bd0104")
Global("chapter","global",13)
Global("bd_jail_visitors","bd0104",5)
Global("bd_dorn_romanceactive","global",2)
~ THEN BEGIN 51 // from:
  SAY #54326 /* ~<CHARNAME>.~ */
  IF ~~ THEN REPLY #54327 /* ~Дорн.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 52
  IF ~~ THEN REPLY #54328 /* ~Я освободил тебя однажды. Пора тебе вернуть должок.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 53
  IF ~~ THEN REPLY #54329 /* ~Что ты тут делаешь?~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 53
  IF ~~ THEN REPLY #54330 /* ~Мне нечего тебе сказать.~ */ DO ~SetGlobal("bd_jail_visitors","bd0104",6)
SetGlobal("bd_visit_player","locals",1)
~ GOTO 54
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #54331 /* ~Цепи тебе идут.~ */
  IF ~~ THEN REPLY #54332 /* ~А кандалы?~ */ GOTO 56
  IF ~~ THEN REPLY #54333 /* ~Ты и сам ничего.~ */ GOTO 55
  IF ~~ THEN REPLY #54334 /* ~Как ты можешь быть таким легкомысленным? Я в тюрьме!~ */ GOTO 55
END

IF ~~ THEN BEGIN 53 // from: 51.1 51.2
  SAY #54335 /* ~Я пришёл, чтобы выразить своё восхищение.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 51.3
  SAY #54336 /* ~Тебе хуже. Наслаждайся своим сроком, отпрыск Баала.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 55 // from: 52.1 52.2 53.0 56.0
  SAY #54337 /* ~Я с трудом могу поверить, что ты способен на это. Опять же, отпрыск Баала, ты меня поражаешь. Ты более достоин, чем я себе представлял.~ */
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #54338 /* ~Я хочу признаться. Я на самом деле не убивал девочку, однако, при первой же возможности, убил бы.~ */ GOTO 57
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #54338 /* ~Я хочу признаться. Я на самом деле не убивал девочку, однако, при первой же возможности, убил бы.~ */ GOTO 58
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #54340 /* ~Я принимаю участие в твоих воображениях, да?~ */ GOTO 63
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #54340 /* ~Я принимаю участие в твоих воображениях, да?~ */ GOTO 59
  IF ~~ THEN REPLY #54341 /* ~Она была ноющей помехой. Я рад был избавиться от неё.~ */ GOTO 63
END

IF ~~ THEN BEGIN 56 // from: 52.0
  SAY #54342 /* ~Кандалы не так хорошо тебе идут.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 57 // from: 55.0
  SAY #70299 /* ~Это разочаровывает, если это правда. Хотя это объясняет вашу небрежность.~ */
  IF ~~ THEN REPLY #70300 /* ~Я ненавижу разочаровывать, но я не буду врать тебе. Я слишком тебя уважаю.~ */ GOTO 59
  IF ~~ THEN REPLY #70311 /* ~Хватит болтать. Вытащи меня из этой камеры.~ */ GOTO 65
  IF ~~ THEN REPLY #70312 /* ~Скажи мне, Дорн, ты пришел сюда, чтобы насмехаться, или сделать что-нибудь полезное?.~ */ GOTO 65
END

IF ~~ THEN BEGIN 58 // from: 55.1
  SAY #54343 /* ~Какое разочарование, если это правда. Хотя это объяснило бы твою небрежность.~ */
  IF ~~ THEN GOTO 63
END

IF ~~ THEN BEGIN 59 // from: 55.3 57.0 63.3
  SAY #70313 /* ~Если бы не эта решетка, я бы показал тебе, насколько я все еще желаю тебя.~ [BD70313] */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #70314 /* ~Усилия, которые они затратили на то, чтобы посадить вас за решётку ... впечатляют.~ [BD70314] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #70315 /* ~Мое присутствие здесь терпят, но это не на долго. Я должен выйти как можно быстрее, пока офицеры не нашли повода схватить меня.~ [BD70315] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #70316 /* ~Я надеюсь, что ты снова обретешь свободу.~ [BD70316] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 55.2 55.4 58.0
  SAY #54344 /* ~Хотя я одобряю убийство, я не могу согласиться с твоей небрежностью. Убивать её так открыто, брызгать кровью до тех пор, пока не промок от неё... привлекательно, но небрежно.~ */
  IF ~~ THEN REPLY #54345 /* ~Это потому, что я на самом деле не убивал её.~ */ GOTO 64
  IF ~~ THEN REPLY #54346 /* ~Ты не возражаешь, что я убийца? Тебе просто не нравится моя техника?~ */ GOTO 64
  IF ~  Global("bd_player_exiled","global",0)
~ THEN REPLY #54347 /* ~Извини, что моё убийство не соответствует твоим высоким стандартам.~ */ GOTO 64
  IF ~  Global("bd_player_exiled","global",1)
~ THEN REPLY #54347 /* ~Извини, что моё убийство не соответствует твоим высоким стандартам.~ */ GOTO 59
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.1 63.2
  SAY #54348 /* ~Это не важно. Дело в том, что ты сейчас в клетке, а я нет.~ */
  IF ~~ THEN REPLY #54349 /* ~Тогда освободи меня, как это сделал я.~ */ GOTO 65
  IF ~~ THEN REPLY #54350 /* ~Ты можешь достаточно легко это изменить.~ */ GOTO 65
  IF ~~ THEN REPLY #54351 /* ~Если ты не собираешься вытаскивать меня из этой камеры, убирайся.~ */ GOTO 68
END

IF ~~ THEN BEGIN 65 // from: 57.1 57.2 64.0 64.1
  SAY #54352 /* ~Даже я бы не мог избежать такого заключения. Усилия, которые они потратили на то, чтобы обеспечить твоё заключение... огромны.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #54353 /* ~Мое присутствие здесь терпят в лучшем случае. В то время, как ты в тюрьме за убийство, я должен поспешить убраться, пока замечательные офицеры не нашли повода повесить меня.~ */
  IF ~~ THEN REPLY #54354 /* ~Ты просто собираешься оставить меня здесь?~ */ GOTO 67
  IF ~~ THEN REPLY #54355 /* ~Я понимаю. По крайне мере, один из нас сможет быть в безопасности.~ */ GOTO 67
  IF ~~ THEN REPLY #54356 /* ~Если ты не собираешься освобождать меня, убирайся отсюда.~ */ GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 66.0 66.1
  SAY #54357 /* ~Хотел бы я, чтобы это было бы иначе. Твой вид с кровью Ски, прилепившая твою рубашку к груди, был... захватывающим.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 64.2 66.2 67.0
  SAY #54358 /* ~Если бы не эти несгибаемые кандалы, я бы показал тебе, как сильно я всё ещё желаю тебя. Но вместо этого я должен уйти. Я надеюсь, что ты снова обречёшь свободу.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 69 // from:
  SAY #66334 /* ~Пересматриваешь свое решение? Осознаёшь преимущество наличия моей силы в тоём распоряжении в таком месте, как это?~ [BD66334] */
  IF ~~ THEN REPLY #66335 /* ~Несомненно. Присоединяйся ко мне.~ */ GOTO 70
  IF ~~ THEN REPLY #66336 /* ~Возможно, но если бы я попросил тебя присоединиться ко мне, ты бы, вероятно, истолковал это как признак слабости. Я не доставлю тебе такого удовольствия.~ */ GOTO 71
  IF ~~ THEN REPLY #66337 /* ~Я не жалею о своем решении. Оставайся здесь и жди моего возвращения.~ */ GOTO 71
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #66338 /* ~Тебе нужно было только спросить. А теперь давай окончательно сотрём следы Саревока из Первичного Материальноого Плана!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 71 // from: 69.1 69.2
  SAY #66339 /* ~Остерегайся гордыни, <CHARNAME>, чтобы она не привела тебя к гибели.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_joined","locals",0)
~ THEN BEGIN 72 // from:
  SAY #57140 /* ~Герой Врат Балдура соблаговолил поговорить со мной. Какая честь.~ [BD57140] */
  IF ~~ THEN REPLY #57141 /* ~Хватит. Мне нечего тебе сказать.~ */ GOTO 77
  IF ~~ THEN REPLY #57142 /* ~Полуорк в группе мне бы пригодился, особенно такой как ты...~ */ GOTO 74
  IF ~~ THEN REPLY #57143 /* ~Тогда ты должен быть просто счастлив, потому что я предлагаю тебе присоединится ко мне.~ */ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.2
  SAY #57144 /* ~Ты слишком много мнишь о себе, даже чересчур. Но я согласен объединиться. Пока что.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 74 // from: 72.1
  SAY #57145 /* ~Другие полуорки и в подмётки не годятся Дорну Иль-Хану, а ты смеешь сравнивать меня с ними? Я мог бы оставить твою голову себе за это оскорбление.~ */
  IF ~~ THEN REPLY #57146 /* ~Никто никого не оскорблял, Дорн. Забудь об этом, на самом деле я просил тебя присоединится к моей группе.~ */ GOTO 75
  IF ~~ THEN REPLY #57147 /* ~Да я бы отдал тебе её сам, но мне она ещё пригодится. А как насчёт того, что мы пойдём и добудем тебе голову кого-нибудь другого? Уверен у нас это хорошо получится.~ */ GOTO 76
  IF ~~ THEN REPLY #57148 /* ~Ну так попытайся сделать это, полуорк. Пожалуйста. А то мне уже слишком давно не приходилось убивать.~ */ GOTO 78
  IF ~~ THEN REPLY #57149 /* ~Мне больше не о чем с тобой говорить. Прощай.~ */ GOTO 80
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #57150 /* ~Я пойду с тобой, <CHARNAME>. Но в будущем, говори прямо. Красноречие не твой конёк.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 74.1 78.0
  SAY #57151 /* ~Я слышал рассказы о твоих деяниях, <PRO_RACE>. Хаос и кровь - твои верные друзья, и они преследуют тебя... куда бы ты не пошёл. Да. Я присоединюсь к тебе.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 72.0
  SAY #57152 /* ~Значит, ты бесполезен для меня. Убирайся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 78 // from: 74.2
  SAY #57153 /* ~Хах! Ты нравишься мне, <CHARNAME>. Мы будем отличными друзьями, ты и я... по крайней мере, пока один из нас не убьет другого.~ */
  IF ~~ THEN REPLY #57154 /* ~Тогда идём со мной. И будем вместе ждать нашего неизбежного конфликта.~ */ GOTO 76
  IF ~~ THEN REPLY #57155 /* ~Я так не думаю. Прощай.~ */ GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.1
  SAY #57156 /* ~Значит ты думаешь что имеешь право прогнать меня. Твоя глупость делает тебя бесполезным. Убирайся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 80 // from: 74.3
  SAY #57157 /* ~Оглядывайся за спину, <PRO_RACE>. Неизвестно кто вдруг может оказаться за ней...~ */
  IF ~~ THEN EXIT
END
