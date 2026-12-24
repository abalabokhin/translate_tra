// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNEDERL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNEDERL~

IF ~  GlobalLT("bd_plot","global",301)
IsValidForPartyDialogue("CORWIN")
AreaCheck("bd3000")
~ THEN BEGIN 0 // from:
  SAY #37434 /* ~Капитан Корвин. Приятно тебя видеть.~ [BD37434] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",301)
SaveLocation("LOCALS","bd_default_loc",[885.1475])
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDCORWIJ~ 137
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37436 /* ~И это должно быть спасите<PRO_SONDAUGHTER> Врат Балдура, я наслышан о тебе.~ [BD37436] */
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37437 /* ~Великие Герцоги удостоили меня такой чести. Но принимая во внимание жертвы, которые жители Врат Балдура понесли во время железного кризиса, с этим титулом я себя чувствую совсем не комфортно.~ */ EXTERN ~BDDORNJ~ 36
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37437 /* ~Великие Герцоги удостоили меня такой чести. Но принимая во внимание жертвы, которые жители Врат Балдура понесли во время железного кризиса, с этим титулом я себя чувствую совсем не комфортно.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37438 /* ~Так меня называют. Во всяком случае, добрая половина жителей.~ */ EXTERN ~BDSAFANJ~ 86
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #37438 /* ~Так меня называют. Во всяком случае, добрая половина жителей.~ */ GOTO 2
  IF ~~ THEN REPLY #37439 /* ~Где Каэлар? Я хочу покончить с этим делом.~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.1 1.3
  SAY #37441 /* ~Я боюсь, тут ты не встретишь теплый прием. Слухи о том, что произошло на Мосту Боарескир дошли до сюда. Многие... слишком многие... видят в тебе качества Саревока.~ [BD37441] */
  IF ~~ THEN REPLY #37442 /* ~С нетерпением жду возможности доказать всем, что они не правы.~ */ GOTO 7
  IF ~~ THEN REPLY #37443 /* ~Пусть видят. Почему бы и нет? Но я рисковал<PRO_HIMHER> своей жизнью, чтобы спасти Побережье Меча от его дьявольских махинаций.~ */ GOTO 3
  IF ~~ THEN REPLY #37444 /* ~Их мнение не имеет ни какого значения. Пусть боги смилуются над ними, если они посмеют поднять на меня руку. Ибо я этого не сделаю.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.2
  SAY #37445 /* ~Если у тебя будут с кем-то проблемы, сообщи мне. Я с этим разберусь.~ [BD37445] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 6.0 7.0
  SAY #37446 /* ~Иди обустраивайся. Когда закончишь, приходи ко мне и к другим командирам в большую палатку к югу отсюда.~ [BD37446] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 138
END

IF ~~ THEN BEGIN 5 // from: 1.4
  SAY #37448 /* ~Мы оба хотим. На данный момент, она в безопасности за стенами Драконьего Копья. В течение нескольких дней, я настаивал на полномасштабном наступлении. Но военачальник Вотердипа, Торсин де Ленси, сдерживал нас... и использовал тебя в качестве оправдания.~ [BD37448] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 139
END

IF ~~ THEN BEGIN 6 // from:
  SAY #37450 /* ~Он заявлял, что не хочет выступать на Драконье Копье до тех пор, пока не прибудет подкрепление. Теперь, когда ты тут... Ну, он, вероятно, придумает другой повод, чтобы не действовать. Это он умеет.~ [BD37450] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #37452 /* ~Рад слышать это.~ [BD37452] */
  IF ~~ THEN GOTO 4
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #37455 /* ~Это... это гоблин?~ [BD37455] */
  IF ~~ THEN REPLY #37456 /* ~Ее зовут М'Кхиин. Она со мной. Что-то имеешь против?~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ GOTO 9
  IF ~~ THEN REPLY #37457 /* ~Гоблин? ГДЕ? ГДЕ? Ах, ты говоришь о М'Кхиин? Да, гоблин. Она со мной.~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ GOTO 10
  IF ~~ THEN REPLY #37458 /* ~Это М'Кхиин. Любой, кто посмеет причинить ей вред, будет иметь дело со мной. Всё понятно?~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ EXTERN ~BDCORWIJ~ 140
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #37459 /* ~С ней ты не завоюешь новых друзей, скажем так. Я замолвлю за нее словечко, но для вас обоих будет лучше вести себя неприметно.~ [BD37459] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 94
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #37461 /* ~Сплетни утихнут до завтрашнего рассвета. Постарайтесь оставаться неприметными...  ради вашего же блага.~ [BD37461] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 94
END

IF ~  GlobalLT("bd_plot","global",301)
!IsValidForPartyDialogue("CORWIN")
AreaCheck("bd3000")
~ THEN BEGIN 11 // from:
  SAY #37463 /* ~Наконец-то ты здесь.~ [BD37463] */
  IF ~~ THEN REPLY #60300 /* ~Доброго вам времени суток, господин. Я <CHARNAME>.~ */ DO ~SetGlobal("bd_plot","global",301)
SaveLocation("LOCALS","bd_default_loc",[885.1475])
SetGlobal("bd_retreat","locals",1)
~ GOTO 12
  IF ~~ THEN REPLY #37464 /* ~Я как раз хотел<PRO_HIMHER> сказать то же самое. Я <CHARNAME>. А ты?~ */ DO ~SetGlobal("bd_plot","global",301)
SaveLocation("LOCALS","bd_default_loc",[885.1475])
SetGlobal("bd_retreat","locals",1)
~ GOTO 12
  IF ~~ THEN REPLY #37465 /* ~Нет, нет... пожалуйста, пропусти формальности и выкладывай свои жалобы.~ */ DO ~SetGlobal("bd_plot","global",301)
SaveLocation("LOCALS","bd_default_loc",[885.1475])
SetGlobal("bd_retreat","locals",1)
~ GOTO 13
  IF ~~ THEN REPLY #60301 /* ~И что с того...? Заставишь меня извиниться за ожидание?~ */ DO ~SetGlobal("bd_plot","global",301)
SaveLocation("LOCALS","bd_default_loc",[885.1475])
SetGlobal("bd_retreat","locals",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0 11.1 11.3 13.0
  SAY #37466 /* ~Я Кирилл Недерлок, маршал состава Обожженный Камень. Я командую контингентом Пламенного Кулака в кампании Драконьего Копья.~ [BD37466] */
  IF ~  IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #37467 /* ~Приятно познакомиться, маршал. Я уверен<PRO_HIMHER>, что тебе и твоим людям пришлось нелегко за последние недели. Надеюсь, наше прибытие отчасти изменит ситуацию.~ */ EXTERN ~BDVICONJ~ 26
  IF ~  !IsValidForPartyDialogue("VICONIA")
~ THEN REPLY #37467 /* ~Приятно познакомиться, маршал. Я уверен<PRO_HIMHER>, что тебе и твоим людям пришлось нелегко за последние недели. Надеюсь, наше прибытие отчасти изменит ситуацию.~ */ GOTO 14
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37468 /* ~Рад<PRO_HIMHER> за тебя.~ */ EXTERN ~BDMINSCJ~ 87
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #37468 /* ~Рад<PRO_HIMHER> за тебя.~ */ GOTO 14
  IF ~~ THEN REPLY #37469 /* ~Где Каэлар? Я хотел<PRO_HIMHER> бы покончить с этим делом.~ */ GOTO 17
END

IF ~~ THEN BEGIN 13 // from: 11.2
  SAY #37470 /* ~Спасите<PRO_SONDAUGHTER> Врат Балдура во всей своей красе. Истории о твоем хорошо подвешенном языке не были преувеличением.~ [BD37470] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 14 // from: 12.1 12.3
  SAY #37477 /* ~Должен предупредить тебя — не жди тут теплого приема. Слухи о том, что произошло на Мосту Боарескир распространились с небывалой скоростью. Многие в этом лагере... очень многие... видят в тебе в качества Саревока.~ [BD37477] */
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #37478 /* ~Слова не изменят их мнение, но мои действия откроют им мое сердце.~ */ EXTERN ~BDMKHIIJ~ 95
  IF ~  !IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #37478 /* ~Слова не изменят их мнение, но мои действия откроют им мое сердце.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #37479 /* ~Пусть видят. Почему бы и нет? Но я рисковал<PRO_HIMHER> своей жизнью, чтобы спасти Побережье Меча от его дьявольских махинаций.~ */ EXTERN ~BDDORNJ~ 37
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #37479 /* ~Пусть видят. Почему бы и нет? Но я рисковал<PRO_HIMHER> своей жизнью, чтобы спасти Побережье Меча от его дьявольских махинаций.~ */ GOTO 15
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #37480 /* ~Их мнение не имеет ни какого значения. Пусть боги смилуются над ними, если они посмеют поднять на меня руку. Ибо я этого не сделаю.~ */ EXTERN ~BDDORNJ~ 38
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #37480 /* ~Их мнение не имеет ни какого значения. Пусть боги смилуются над ними, если они посмеют поднять на меня руку. Ибо я этого не сделаю.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1 14.3 14.5
  SAY #37483 /* ~Если у тебя будут с кем-то проблемы, сообщи мне. Я с этим разберусь.~ [BD37483] */
  IF ~~ THEN GOTO 16
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 96
END

IF ~~ THEN BEGIN 16 // from: 15.0 18.0 22.0
  SAY #37484 /* ~Теперь иди обустраивайся. Когда закончишь, приходи ко мне и к другим командирам в большую палатку к югу отсюда.~ [BD37484] */
  IF ~~ THEN DO ~AddJournalEntry(59777,QUEST)
~ EXIT
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN DO ~AddJournalEntry(59777,QUEST)
~ EXTERN ~BDVOGHIJ~ 22
  IF ~  Global("bd_nederlok_mkhiin","bd3000",1)
~ THEN DO ~AddJournalEntry(59779,INFO)
AddJournalEntry(59777,QUEST)
~ EXIT
  IF ~  Global("bd_nederlok_mkhiin","bd3000",1)
IsValidForPartyDialogue("VOGHILN")
~ THEN DO ~AddJournalEntry(59779,INFO)
AddJournalEntry(59777,QUEST)
~ EXTERN ~BDVOGHIJ~ 22
END

IF ~~ THEN BEGIN 17 // from: 12.4
  SAY #37486 /* ~Мы оба хотим. На данный момент, она в безопасности за стенами Драконьего Копья. В течение нескольких дней, я настаивал на полномасштабном наступлении. Но военачальник Вотердипа, Торсин де Ленси, сдерживал нас... и использовал тебя в качестве оправдания.~ [BD37486] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #37487 /* ~Он заявлял, что не хочет выступать на Драконье Копье до тех пор, пока не прибудет подкрепление. Теперь, когда ты тут... Ну, он, вероятно, придумает другой повод, чтобы не действовать. Это он умеет.~ [BD37487] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 19 // from:
  SAY #37492 /* ~Это... это гоблин?~ [BD37455] */
  IF ~~ THEN REPLY #37493 /* ~Ее зовут М'Кхиин. Она со мной. Что-то имеешь против?~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ GOTO 20
  IF ~~ THEN REPLY #37494 /* ~Гоблин? ГДЕ? ГДЕ? Ах, ты говоришь о М'Кхиин? Да, гоблин. Она со мной.~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ GOTO 21
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN REPLY #37495 /* ~Это М'Кхиин. Любой, кто посмеет причинить ей вред, будет иметь дело со мной. Всё понятно?~ */ DO ~SetGlobal("bd_nederlok_mkhiin","bd3000",1)
~ EXTERN ~BDMKHIIJ~ 98
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #37496 /* ~С ней ты не завоюешь новых друзей, скажем так. Я замолвлю за нее словечко, но для вас обоих будет лучше вести себя неприметно.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 97
END

IF ~~ THEN BEGIN 21 // from: 19.1
  SAY #37498 /* ~Сплетни утихнут до завтрашнего рассвета. Постарайтесь оставаться неприметными...  ради вашего же блага.~ [BD37461] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 97
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37500 /* ~Я сообщу войскам, чтобы они не нападали без предупреждения на гоблинов, если те им попадутся на глаза. Но всё же лучше, если она будет держаться поближе к тебе.~ */
  IF ~~ THEN GOTO 16
END

IF ~  GlobalLT("bd_plot","global",305)
!NearLocation(Myself,885,1475,5)
AreaCheck("bd3000")
~ THEN BEGIN 23 // from:
  SAY #37446 /* ~Иди обустраивайся. Когда закончишь, приходи ко мне и к другим командирам в большую палатку к югу отсюда.~ [BD37446] */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","global",305)
NearLocation(Myself,885,1475,5)
AreaCheck("bd3000")
~ THEN BEGIN 24 // from:
  SAY #37525 /* ~Генерал Хейтер Стоунхенд, Торсин Кедрик де Ленси, перед вами спасите<PRO_SONDAUGHTER> Врат Балдура.~ [BD37525] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",305)
~ EXTERN ~BDSTONEH~ 16
END

IF ~~ THEN BEGIN 25 // from:
  SAY #37528 /* ~Простите нас, Торсин, генерал.~ [BD37528] */
  IF ~~ THEN DO ~SetGlobal("bd_explosives_plot","global",1)
AddJournalEntry(59780,QUEST)
AddJournalEntry(59781,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from:
  SAY #37902 /* ~Здесь у каждого своя роль. Спасите<PRO_SONDAUGHTER> победил<PRO_HIMHER> Саревока. Если <PRO_HESHE> справится с Каэлар, все останутся в выигрыше.~ [BD37902] */
  IF ~~ THEN EXTERN ~BDDELANC~ 6
END

IF ~~ THEN BEGIN 27 // from:
  SAY #37538 /* ~Это при условии, что полученная информация верна. С помощью пыток можно получить ответы, но не всегда точные.~ [BD37538] */
  IF ~~ THEN REPLY #60878 /* ~Пытки? Скажи, что это неправда. Неужели мы настолько боимся Каэлар Аргент, а наши принципы настолько шатки, что мы опускаемся до столь низких поступков?~ */ EXTERN ~BDDELANC~ 9
  IF ~~ THEN REPLY #60879 /* ~Я здесь не для того чтобы слушать, как другие обсуждают вопросы морали. Что тебе от меня нужно?~ */ GOTO 28
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN REPLY #60880 /* ~Ты получишь врага, сломленного как морально, так и физически. Уже только ради этого стоит его найти.~ */ EXTERN ~BDDORNJ~ 41
  IF ~  !IsValidForPartyDialogue("DORN")
~ THEN REPLY #60880 /* ~Ты получишь врага, сломленного как морально, так и физически. Уже только ради этого стоит его найти.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.1 27.3
  SAY #60891 /* ~У нас есть причины считать, что главный советник Каэлар Аргент, священник по имени Хефернаан, расположился в подвале замка Драконьего Копья. Мы почти ничего не знаем о Хефернаане, кроме того, что он пользуется благосклонностью Каэлар.~ [BD60891] */
  IF ~~ THEN EXTERN ~BDDELANC~ 11
END

IF ~~ THEN BEGIN 29 // from:
  SAY #60901 /* ~Вот, что нужно сделать. Ты выполнишь это?~ [BD60901] */
  IF ~~ THEN REPLY #60902 /* ~Было бы неправдой сказать, что я вовсе не... обеспокоен тем, как ты добыл эту информацию. Однако Сияющая Леди представляет большую опасность, и с ней нужно покончить. Я сделаю, как ты просишь.~ */ EXTERN ~BDSTONEH~ 20
  IF ~~ THEN REPLY #60903 /* ~Я исследую пещеры, найду, как пробраться в оплот нашего врага, и подробнее разузнаю о Каэлар и её приспешниках.~ */ EXTERN ~BDSTONEH~ 19
  IF ~~ THEN REPLY #60904 /* ~Я практически на всё готов, чтобы свет для Каэлар потух и больше никогда не загорался.~ */ EXTERN ~BDSTONEH~ 20
END

IF ~  GlobalGT("bd_plot","global",304)
GlobalLT("bd_plot","global",350)
AreaCheck("bd3000")
~ THEN BEGIN 30 // from:
  SAY #43960 /* ~<CHARNAME>, я рад тебя видеть.~ [BD43960] */
  IF ~  GlobalGT("bd_skie_plot","global",9)
GlobalLT("bd_nederlok_skie","locals",2)
~ THEN REPLY #60233 /* ~Мы нашли Ски и вернули её в лагерь в целости и сохранности, маршал Недерлок.~ */ DO ~SetGlobal("bd_nederlok_skie","locals",2)
~ GOTO 38
  IF ~  Global("SDD303","GLOBAL",1)
~ THEN REPLY #58546 /* ~У меня новости, маршал. Я обнаружил предателя в лагере. Я нашёл эти записи и отследил по ним шпиона.~ */ GOTO 63
  IF ~  Global("bd_nederlok_skie","locals",0)
GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43961 /* ~И я тебя тоже, маршал Недерлок.~ */ GOTO 32
  IF ~  OR(2)
!Global("bd_nederlok_skie","locals",0)
!GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43961 /* ~И я тебя тоже, маршал Недерлок.~ */ GOTO 31
  IF ~  Global("bd_nederlok_skie","locals",0)
GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43962 /* ~Я бы хотел ответить комплиментом на комплимент, но у меня дел по горло, и нет времени на болтовню.~ */ GOTO 32
  IF ~  OR(2)
!Global("bd_nederlok_skie","locals",0)
!GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43962 /* ~Я бы хотел ответить комплиментом на комплимент, но у меня дел по горло, и нет времени на болтовню.~ */ GOTO 31
  IF ~  Global("bd_nederlok_skie","locals",0)
GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43963 /* ~Прошу прощения, маршал. Мне нельзя задерживаться.~ */ GOTO 32
  IF ~  OR(2)
!Global("bd_nederlok_skie","locals",0)
!GlobalLT("bd_skie_plot","global",5)
~ THEN REPLY #43963 /* ~Прошу прощения, маршал. Мне нельзя задерживаться.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.3 30.5 30.7
  SAY #43966 /* ~Я понимаю, что у тебя есть важные дела, которые нужно сделать. Желаю удачи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from: 30.2 30.4 30.6
  SAY #60234 /* ~Подожди минутку, <CHARNAME>. Я знаю, ты спешишь, но я хочу спросить кое-что очень важное.~ [BD60234] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #43967 /* ~Ты знаешь, что дочь Великого Герцога Сильвершилда отправилась вместе с Пламенным Кулаком из Врат Балдура, да? Ты не знаешь, где я могу её найти?~ [BD43967] */
  IF ~  Global("bd_skie_plot","global",0)
!IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #43968 /* ~Она была с нами, когда мы прибыли в лагерь, насколько я знаю. Что случилось с ней после этого, я не могу сказать.~ */ GOTO 36
  IF ~  Global("bd_skie_plot","global",0)
IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #43968 /* ~Она была с нами, когда мы прибыли в лагерь, насколько я знаю. Что случилось с ней после этого, я не могу сказать.~ */ EXTERN ~BDMKHIIJ~ 100
  IF ~  Global("bd_skie_plot","global",0)
~ THEN REPLY #43969 /* ~Просто прислушивайся к бесконечным потокам жалоб, и ты найдешь её.~ */ GOTO 34
  IF ~  !Global("bd_skie_plot","global",0)
~ THEN REPLY #69641 /* ~Капрал Дункан сказал, что её видели следующей по дороге к Копью Дракона.~ */ GOTO 35
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #43970 /* ~Я не знаю, и это самое приятное чувство.~ */ GOTO 36
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #43970 /* ~Я не знаю, и это самое приятное чувство.~ */ EXTERN ~BDRASAAJ~ 37
END

IF ~~ THEN BEGIN 34 // from: 33.2
  SAY #43971 /* ~Я так понимаю, она не приглянулась вам, да и вообще никому из вашей труппы.~ [BD43971] */
  IF ~~ THEN GOTO 36
  IF ~  IsValidForPartyDialogue("DORN")
~ THEN EXTERN ~BDDORNJ~ 44
END

IF ~~ THEN BEGIN 35 // from: 33.3
  SAY #69642 /* ~Что? Этот испорченный щенок...~ */
  IF ~~ THEN GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 33.0 33.4 34.0 35.0
  SAY #43973 /* ~Если увидишь её, скажи, чтобы она разыскала меня, пожалуйста. Одно дело — мучить её по дороге сюда, но если она погибнет или попадет в руки врага, герцог Сильвершилд будет... недоволен.~ [BD43973] */
  IF ~~ THEN GOTO 37
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 88
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #43976 /* ~Не буду тебя больше отвлекать. Спасибо.~ */
  IF ~~ THEN EXIT
  IF ~  Global("bd_nederlok_skie","locals",0)
~ THEN DO ~SetGlobal("bd_nederlok_skie","locals",1)
~ EXIT
  IF ~  Global("bd_nederlok_skie","locals",0)
Global("bd_skie_plot","global",0)
~ THEN DO ~SetGlobal("bd_nederlok_skie","locals",1)
AddJournalEntry(59782,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 30.0
  SAY #60235 /* ~Хвала богам. Не знаю, что Герцог Сильвершилд сделал бы, случись что с его дочерью. Я очень ценю твою помощь в этом деле, <CHARNAME>. Вот небольшая награда за твои старания.~ [BD60235] */
  IF ~~ THEN GOTO 39
  IF ~  Global("bd_skie_plot","global",10)
~ THEN GOTO 40
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #69199 /* ~Я поручил Ски присоединиться к другим солдатам, наполняющим мешки песком. Она будет заниматься этим в течение нескольких дней. Это должно удержать её от неприятностей на какое-то время. Я в долгу перед тобой.~ */
  IF ~~ THEN DO ~GiveGoldForce(800)
AddJournalEntry(69685,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 40 // from: 38.1
  SAY #69200 /* ~Я ещё не видел Ски, но когда я с ней встречусь, я собираюсь заставить её наполнять мешки песком. Это должно удержать её от неприятностей на какое-то время. Я в долгу перед тобой.~ */
  IF ~~ THEN DO ~GiveGoldForce(800)
AddJournalEntry(69685,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #38650 /* ~Она хочет заполучить тебя, <CHARNAME>. Даже сказала, что распустит войска и капитулирует, если ты пойдешь с ней. Звучит слишком хорошо, чтобы быть правдой, не так ли?~ [BD38650] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 39
END

IF ~~ THEN BEGIN 42 // from:
  SAY #65126 /* ~Быть по сему. Всем вернуться обратно в лагерь. Приготовиться к атаке.~ [BD65126] */
  IF ~~ THEN EXTERN ~BDDELANC~ 48
END

IF ~~ THEN BEGIN 43 // from:
  SAY #65129 /* ~Ты что?~ [BD65129] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 35
END

IF ~~ THEN BEGIN 44 // from:
  SAY #65122 /* ~Используйте свой ум, вы оба. Мы не можем согласиться с этим. В сообщениях из Врат Балдура говорится, что кто-то готов платить за кровь героя на мече. А теперь Каэлар хочет, чтобы герой был под её контролем. Мне это не нравится.~ [BD65122] */
  IF ~~ THEN EXTERN ~BDCAELAR~ 42
  IF ~  IsValidForPartyDialogue("Dynaheir")
Gender(Player1,FEMALE)
~ THEN EXTERN ~BDDYNAHJ~ 104
  IF ~  IsValidForPartyDialogue("Dynaheir")
Gender(Player1,MALE)
~ THEN EXTERN ~BDDYNAHJ~ 105
END

IF ~~ THEN BEGIN 45 // from:
  SAY #38672 /* ~То, что Каэлар приготовила, может оказаться похуже смерти. Мне ясна твоя позиция, Стоунхенд, но ты не можешь не понимать, что это объединение может оказаться гораздо страшнее битвы.~ [BD38672] */
  IF ~~ THEN EXTERN ~BDDELANC~ 50
END

IF ~  Global("bd_plot","global",392)
AreaCheck("bd7300")
~ THEN BEGIN 46 // from:
  SAY #37869 /* ~Давай вернемся назад в лагерь, <CHARNAME>. Тебе здесь не безопасно.~ [BD37869] */
  IF ~~ THEN REPLY #37870 /* ~Что ей от меня было нужно?~ */ DO ~SetGlobal("bd_plot","global",393)
~ GOTO 47
  IF ~  !IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37871 /* ~Я не понимаю. Каэлар пыталась убить меня в Вратах Балдура. Теперь она пытается завлечь меня? Это бессмыслица.~ */ DO ~SetGlobal("bd_plot","global",393)
~ GOTO 47
  IF ~  IsValidForPartyDialogue("GLINT")
~ THEN REPLY #37871 /* ~Я не понимаю. Каэлар пыталась убить меня в Вратах Балдура. Теперь она пытается завлечь меня? Это бессмыслица.~ */ DO ~SetGlobal("bd_plot","global",393)
~ EXTERN ~BDGLINTJ~ 100
  IF ~~ THEN REPLY #37872 /* ~Здесь так же безопасно, как и в любой другой точке этого жалкого мира.~ */ DO ~SetGlobal("bd_plot","global",393)
~ GOTO 49
END

IF ~~ THEN BEGIN 47 // from: 46.0 46.1
  SAY #37881 /* ~Война редко имеет смысл.~ [BD37881] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 38
END

IF ~~ THEN BEGIN 48 // from:
  SAY #37893 /* ~Война редко имеет смысл.~ [BD37881] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 38
END

IF ~~ THEN BEGIN 49 // from: 46.3
  SAY #37894 /* ~Хорошо, мне будет лучше, когда мы вернемся в лагерь.~ [BD37894] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdcut39",FALSE)
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 166
END

IF ~  AreaCheck("bd3000")
Global("bd_plot","global",401)
~ THEN BEGIN 50 // from:
  SAY #38068 /* ~Хорошая работа. На востоке и западе по прежнему идут бои, но основная часть войска Каэлар уничтожена.~ [BD38068] */
  IF ~  !IsValidForPartyDialogue("KHALID")
~ THEN REPLY #38069 /* ~Приятно это слышать. Что теперь?~ */ DO ~SetGlobal("bd_plot","global",402)
~ GOTO 51
  IF ~  IsValidForPartyDialogue("KHALID")
~ THEN REPLY #38069 /* ~Приятно это слышать. Что теперь?~ */ DO ~SetGlobal("bd_plot","global",402)
~ EXTERN ~BDKHALIJ~ 38
  IF ~~ THEN REPLY #38070 /* ~Рано радоваться. Это всего лишь верхушка айсберга.~ */ DO ~SetGlobal("bd_plot","global",402)
~ GOTO 51
  IF ~  !IsValidForPartyDialogue("MINSC")
~ THEN REPLY #38071 /* ~Прибереги поздравления, Недерлок. Обрадуй меня, скажи, что битва наконец-то перенесется к порогу Каэлар.~ */ DO ~SetGlobal("bd_plot","global",402)
~ GOTO 51
  IF ~  IsValidForPartyDialogue("MINSC")
~ THEN REPLY #38071 /* ~Прибереги поздравления, Недерлок. Обрадуй меня, скажи, что битва наконец-то перенесется к порогу Каэлар.~ */ DO ~SetGlobal("bd_plot","global",402)
~ EXTERN ~BDMINSCJ~ 92
END

IF ~~ THEN BEGIN 51 // from: 50.0 50.2 50.3
  SAY #38073 /* ~Освободители отступают к Драконьему Копью. Если мы хотим покончить с этим, у нас не будет лучшей возможности. Бери в лагере всё, что может тебе понадобится и пойдем. Пора встретиться с командующими осадой у врат Драконьего Копья.~ [BD38073] */
  IF ~~ THEN DO ~AddJournalEntry(66746,QUEST)
RemoveAreaFlag(NOTRAVEL)
EscapeAreaObject("npc_exit")
~ EXIT
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN DO ~RemoveAreaFlag(NOTRAVEL)
~ EXTERN ~BDCORWIJ~ 169
END

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
Global("bd_nederlok_plot","bd4000",1)
~ THEN BEGIN 52 // from:
  SAY #38291 /* ~<CHARNAME>. Ты по-прежнему с нами.~ */
  IF ~~ THEN REPLY #38292 /* ~Конечно. Какова обстановка?~ */ DO ~SetGlobal("bd_nederlok_plot","bd4000",2)
~ GOTO 55
  IF ~~ THEN REPLY #38293 /* ~Удивлен?~ */ DO ~SetGlobal("bd_nederlok_plot","bd4000",2)
~ GOTO 53
  IF ~~ THEN REPLY #38294 /* ~На минуту.~ */ DO ~SetGlobal("bd_nederlok_plot","bd4000",2)
~ GOTO 58
END

IF ~~ THEN BEGIN 53 // from: 52.1
  SAY #38295 /* ~Доволен. Ты пригодишься нам.~ */
  IF ~~ THEN REPLY #38296 /* ~Что ты задумал?~ */ GOTO 55
  IF ~~ THEN REPLY #38297 /* ~Пригожусь? Мне казалось, мы побеждаем.~ */ GOTO 54
  IF ~~ THEN REPLY #38298 /* ~Ты рассматриваешь иные варианты, кроме как выехать на моей спине к победе?~ */ GOTO 60
END

IF ~~ THEN BEGIN 54 // from: 53.1
  SAY #38299 /* ~Пока что мы справлялись хорошо, но возможно дальше дело не пойдет.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 52.0 53.0 54.0 58.0 60.0
  SAY #38300 /* ~Мы можем удержать эту часть внутреннего двора, но дальше мы не продвинемся. Освободители как саранча... мы пытаемся остановить их, но меньше их не становится.~ [BD38300] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #38301 /* ~Если мы хотим настигнуть Каэлар внутри крепости, кто-то должен остановить потоки пехотинцев из лагеря, тогда, мы сможем пробиться во внутренний двор.~ [BD38301] */
  IF ~~ THEN REPLY #38302 /* ~Посмотрим, чем я смогу помочь.~ */ GOTO 57
  IF ~~ THEN REPLY #38303 /* ~Итак, ты хочешь, чтобы я, рискуя жизнью пробил<PRO_HIMHER> путь в сердце лагеря освободителей? Это я могу. Немного смертей расшевелят это болото.~ */ GOTO 57
  IF ~~ THEN REPLY #38304 /* ~Кто бы не командовал крестоносцами — он должен умереть.~ */ GOTO 59
END

IF ~~ THEN BEGIN 57 // from: 56.0 56.1
  SAY #38305 /* ~Пусть Тимора присмотрит за тобой.~ */
  IF ~~ THEN DO ~AddJournalEntry(59807,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 58 // from: 52.2
  SAY #38306 /* ~Надеюсь, ты немного задержишься у нас. Мне нужна твоя помощь.~ */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 59 // from: 56.2
  SAY #38307 /* ~Если они не сбавят натиск, нам придется отступить. Мы не сможем удерживать эту позицию вечно.~ */
  IF ~~ THEN DO ~AddJournalEntry(59807,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 60 // from: 53.2
  SAY #38308 /* ~Несколько, но надеюсь, они мне не понадобятся.~ */
  IF ~~ THEN GOTO 55
END

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 61 // from:
  SAY #38309 /* ~Мы должны как-то остановить освободителей, лезущих из лагеря. Они наверняка остановят наступление, если падет командующая лагерем, но добраться до нее будет той еще задачкой.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",450)
~ THEN BEGIN 62 // from:
  SAY #38305 /* ~Пусть Тимора присмотрит за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 63 // from: 30.1
  SAY #50843 /* ~Среди нас шпион? Ты знаешь, кто?~ [BD50843] */
  IF ~  Dead("BDHELVDA")
Global("SDD303_BOTTLE","GLOBAL",2)
~ THEN REPLY #50844 /* ~Рядовой Хелвдар. На одном из его флаконов с зельем была найдена инкриминирующая записка.~ */ GOTO 64
  IF ~  Dead("BDSIMONE")
!Global("SDD303_PAPER","GLOBAL",0)
~ THEN REPLY #50845 /* ~Стражница Туэджд. Инкриминирующие записи на странице были найдены в её зашифрованной книге.~ */ GOTO 64
  IF ~  Global("SDD303_ACCUSED_COL","GLOBAL",1)
~ THEN REPLY #50846 /* ~Малден Кол. Когда я уличил его, он признался во всём и был арестован.~ */ GOTO 68
  IF ~  Global("sdd303_seal_found","bd3000",2)
~ THEN REPLY #67111 /* ~Малден Кол. Я нашёл эту печать в его кармане.~ */ GOTO 64
  IF ~~ THEN REPLY #50848 /* ~Ещё нет. Мне нужно исследовать дальше.~ */ GOTO 70
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.1 63.3
  SAY #50849 /* ~Где я могу найти предателя?~ */
  IF ~~ THEN REPLY #50850 /* ~Я был вынужден защищаться. Шпион мёртв.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58643 /* ~Предатель

Я сообщил имя предателя.

Я подошёл к маршалу Недерлоку со своей информацией о предателе. Он не был доволен, что я взял на себя это дело, но принял результаты моего расследования.~ */ GOTO 65
  IF ~~ THEN REPLY #50851 /* ~Кормит червей.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58643 /* ~Предатель

Я сообщил имя предателя.

Я подошёл к маршалу Недерлоку со своей информацией о предателе. Он не был доволен, что я взял на себя это дело, но принял результаты моего расследования.~ */ GOTO 65
  IF ~~ THEN REPLY #50852 /* ~Мёртв, от моей руки. Это нужно было сделать.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58643 /* ~Предатель

Я сообщил имя предателя.

Я подошёл к маршалу Недерлоку со своей информацией о предателе. Он не был доволен, что я взял на себя это дело, но принял результаты моего расследования.~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0 64.1 64.2
  SAY #50854 /* ~На данный момент, я верю твоим показаниям, но я не хочу больше упрощённого судопроизводства. В следующий раз, проконсультируйся со мной, прежде чем убивать одного из наших, понятно?~ [BD50854] */
  IF ~~ THEN REPLY #50855 /* ~Понятно.~ */ GOTO 66
  IF ~~ THEN REPLY #50856 /* ~Ты мог бы хоть немного поблагодарить. Я спас нас всех от предательства.~ */ GOTO 67
  IF ~~ THEN REPLY #50857 /* ~Как всегда, я делаю то, что считаю необходимым.~ */ GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0 65.2 69.0 69.1 69.2
  SAY #50858 /* ~Тогда иди. Свободен.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 65.1
  SAY #50859 /* ~Так ты говоришь. Надеюсь, что ты прав. Свободен.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 68 // from: 63.2
  SAY #50860 /* ~Малден Кол. Я хорошо его знал - или думал, что знаю. Мы должны ужесточить меры безопасности. Никому больше нельзя доверять, даже нашим собственным силам.~ [BD50860] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #50865 /* ~Спасибо за то, что довёл это до моего сведения. Я могу предложить тебе этот короткий лук в качестве награды.~ */
  IF ~~ THEN REPLY #50866 /* ~Мне не нужна награда. С предателем было покончено - только это имеет значение.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
ReputationInc(1)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58644 /* ~Предатель

Я сообщил имя предателя.

Я сообщил маршалу Недерлоку о предательстве Малдена Кола. Он был расстроен мыслью о предателе в лагере, но был рад, что я разобрался с этим. Мы должны быть в дальнейшем более бдительными - никому нельзя доверять.~ */ GOTO 66
  IF ~~ THEN REPLY #50867 /* ~Очень признателен.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
GiveItemCreate("BDBOW03",LastTalkedToBy,0,0,0)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58644 /* ~Предатель

Я сообщил имя предателя.

Я сообщил маршалу Недерлоку о предательстве Малдена Кола. Он был расстроен мыслью о предателе в лагере, но был рад, что я разобрался с этим. Мы должны быть в дальнейшем более бдительными - никому нельзя доверять.~ */ GOTO 66
  IF ~~ THEN REPLY #58547 /* ~Единственная награда, которую я хочу - это голова Каэлар Аргент на пике.~ */ DO ~SetGlobal("SDD303","GLOBAL",2)
AddexperienceParty(6000)
~ SOLVED_JOURNAL #58644 /* ~Предатель

Я сообщил имя предателя.

Я сообщил маршалу Недерлоку о предательстве Малдена Кола. Он был расстроен мыслью о предателе в лагере, но был рад, что я разобрался с этим. Мы должны быть в дальнейшем более бдительными - никому нельзя доверять.~ */ GOTO 66
END

IF ~~ THEN BEGIN 70 // from: 63.4
  SAY #50868 /* ~Ну, возвращайся к делу тогда, мужчина.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd4100")
Global("bd_mdd1271","LOCALS",0)
~ THEN BEGIN 71 // from:
  SAY #65582 /* ~Рад снова тебя видеть, <CHARNAME>. Мы удерживаем вход в туннели и следим за тем, чтобы все освободители, возвращающиеся этим путём, были захвачены или убиты. ~ [BD65582] */
  IF ~~ THEN REPLY #65584 /* ~Что делать мне?~ */ DO ~SetGlobal("bd_mdd1271","LOCALS",1)
~ GOTO 73
  IF ~~ THEN REPLY #65585 /* ~Тогда продолжайте.~ */ DO ~SetGlobal("bd_mdd1271","LOCALS",1)
~ GOTO 73
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #65586 /* ~У меня нет на это времени.~ */ DO ~SetGlobal("bd_mdd1271","LOCALS",1)
~ EXTERN ~BDCORWIJ~ 332
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #65586 /* ~У меня нет на это времени.~ */ DO ~SetGlobal("bd_mdd1271","LOCALS",1)
~ GOTO 75
END

IF ~~ THEN BEGIN 72 // from: 75.1
  SAY #65587 /* ~О, боги, чёрт возьми, битва ещё даже не кончилась...! Офицер Гранц, разберитесь с этим, пожалуйста.~ [BD65587] */
  IF ~~ THEN EXTERN ~BDFF1271~ 1
END

IF ~  AreaCheck("bd4100")
Global("bd_mdd1271_journal","bd4100",0)
~ THEN BEGIN 73 // from: 71.0 71.1
  SAY #65598 /* ~Каэлар скрылась под нами в подвале. Бенс Дункан готовится схватить её. Спустись по лестнице и покончи с этим.~ [BD65598] */
  IF ~~ THEN REPLY #65599 /* ~Я собираюсь это сделать. Коалиция победит сегодня.~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 75
  IF ~~ THEN REPLY #65600 /* ~Что ты можешь сказать мне о местоположении Каэлар?~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 74
  IF ~~ THEN REPLY #65601 /* ~Я это сделаю, в своё время и по-своему. Прощай.~ */ DO ~SetGlobal("bd_mdd1271_journal","bd4100",1)
AddJournalEntry(65604,QUEST)
~ GOTO 75
END

IF ~~ THEN BEGIN 74 // from: 73.1
  SAY #65602 /* ~Всё, что я знаю, это то, что капрал Дункан думает, что она у него в ловушке. Ему может пригодиться твоя помощь.~ [BD65602] */
  IF ~~ THEN GOTO 75
END

IF ~  AreaCheck("bd4100")
~ THEN BEGIN 75 // from: 71.3 73.0 73.2 74.0
  SAY #65603 /* ~У тебя есть более важные дела, чем стоять и разговаривать мной. Свободен!~ [BD65603] */
  IF ~~ THEN EXIT
  IF ~  Global("bd_sdd1248_plot","global",2)
~ THEN REPLY #65583 /* ~Я обнаружил, что некоторые солдаты пользуются своим положением. Они грабят ценности, которые здесь находят.~ */ GOTO 72
END
