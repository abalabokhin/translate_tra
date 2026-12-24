// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDORNJ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDORNJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #46011 /* ~Нет пощады пешкам Саревока! Вырежьте их, каждого!~ [BD46011] */
  IF ~~ THEN DO ~AddJournalEntry(66638,QUEST)
SetGlobal("bd_porios_plot","bd0120",2)
ActionOverride("bdporios",Enemy())
Attack("bdporios")
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #46120 /* ~Я покрашу эти стены в малиновый цвет их крови!~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 13
  IF ~  IsValidForPartyDialogue("DYNAHEIR")
~ THEN EXTERN ~BDDYNAHJ~ 6
END

IF ~~ THEN BEGIN 2 // from:
  SAY #46122 /* ~Твоё нежелание видеть пролитую вражескую кровь беспокоит меня. Может быть только одна награда за противостояние Дорну Иль-Хану, и это смерть.~ */
  IF ~~ THEN EXTERN ~BDMUMMY~ 13
END

IF ~~ THEN BEGIN 3 // from:
  SAY #46163 /* ~<CHARNAME>, это было правильно. Не может быть милости тем, кто стоит на нашем пути.~ */
  IF ~~ THEN EXTERN ~BDDYNAHJ~ 10
END

IF ~~ THEN BEGIN 4 // from:
  SAY #64261 /* ~Но это разумный поступок.~ */
  IF ~~ THEN EXTERN ~BDKHARMY~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #46645 /* ~Просто скажи слово...~ */
  IF ~~ THEN EXTERN ~BDTHIRRI~ 12
END

IF ~~ THEN BEGIN 6 // from:
  SAY #46688 /* ~Для детей, возможно. Сильные не ждут, когда всё закончится... Они решают, чего они хотят, а затем делают это.~ */
  IF ~~ THEN EXTERN ~BDRASAAJ~ 25
END

IF ~~ THEN BEGIN 7 // from:
  SAY #46690 /* ~Скажи это своей няне, мальчик. Я не буду слушать такую чушь.~ */
  IF ~  TimeOfDay(DAY)
~ THEN EXTERN ~BDELANDR~ 19
  IF ~  TimeOfDay(NIGHT)
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("bdc208a",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #46725 /* ~Ты можешь успокоиться сам или я могу успокоить твоё беспокойное сердце навсегда. Выбор за тобой.~ */
  IF ~~ THEN EXTERN ~BDELANDR~ 22
END

IF ~~ THEN BEGIN 9 // from:
  SAY #49532 /* ~Не лги мальчику, <CHARNAME>. Правда сурова, но она будет служить ему лучше, чем пустые обещания.~ */
  IF ~~ THEN EXTERN ~BDSENDER~ 10
END

IF ~~ THEN BEGIN 10 // from:
  SAY #52477 /* ~Если она нет, то я да.~ */
  IF ~~ THEN EXTERN ~BDKRUNTU~ 10
END

IF ~~ THEN BEGIN 11 // from:
  SAY #50815 /* ~Постоянное тявкание этой собаки раздражает меня. Пошла прочь, шавка!~ */
  IF ~~ THEN EXTERN ~BDDOGW01~ 4
END

IF ~~ THEN BEGIN 12 // from:
  SAY #50553 /* ~Следи за своим языком, человек, иначе я заставлю тебя его съесть.~ */
  IF ~~ THEN EXTERN ~BDOTILDA~ 14
END

IF ~~ THEN BEGIN 13 // from:
  SAY #50596 /* ~Ты не доверяешь <PRO_RACE>у. Я не могу винить тебя за это. Но мы связаны кровью. Расскажи мне свою историю.~ */
  IF ~~ THEN EXTERN ~BDKAVA~ 10
END

IF ~~ THEN BEGIN 14 // from:
  SAY #50652 /* ~Я доверяю этим низшим существам не больше, чем ты, брат, но тебе было бы неплохо не ссориться с <CHARNAME>. Расскажи ему, что <PRO_HESHE> хочет знать.~ */
  IF ~~ THEN EXTERN ~BDREND~ 8
END

IF ~~ THEN BEGIN 15 // from:
  SAY #47476 /* ~Уважай лучших, освободитель.~ */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 3
END

IF ~~ THEN BEGIN 16 // from:
  SAY #47496 /* ~Наконец-то здравомыслие восторжествовало. Давай продолжим наш путь.~ */
  IF ~~ THEN EXTERN ~BDLEOPAS~ 11
END

IF ~~ THEN BEGIN 17 // from:
  SAY #47537 /* ~Правду, червь. Скажи её нам, или ни один бог на небесах или Ториле не спасёт тебя от моего гнева!~ */
  IF ~~ THEN EXTERN ~BDCORINT~ 11
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 62
END

IF ~~ THEN BEGIN 18 // from:
  SAY #47544 /* ~Или нет, и я буду смотреть, как ты будешь страдать так, как никогда не представлял.~ */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN EXTERN ~BDCORINT~ 8
  IF ~  !CheckStatGT(Player1,17,CHR)
~ THEN EXTERN ~BDCORINT~ 11
END

IF ~~ THEN BEGIN 19 // from:
  SAY #47653 /* ~Мне не нравится, на что ты там намекаешь. Осторожнее, женщина.~ */
  IF ~~ THEN EXTERN ~BDRAVOC~ 1
END

IF ~~ THEN BEGIN 20 // from:
  SAY #52386 /* ~Воскрешён четыре раза. Когда я убиваю кого-то, то предпочитаю, чтобы они оставались мертвы.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 82
END

IF ~~ THEN BEGIN 21 // from:
  SAY #52387 /* ~Убийство мужчины, который не остаётся мертвым — это не праздник.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 82
END

IF ~~ THEN BEGIN 22 // from:
  SAY #52098 /* ~Ты оказываешь себе медвежью услугу, живя в условиях рабской зависимости в организации, которой наплевать на тебя.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 94
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN EXTERN ~BDGLINTJ~ 65
END

IF ~~ THEN BEGIN 23 // from:
  SAY #52100 /* ~Будешь продолжать болтать, гном, перестанешь, когда я вырву язык из твоего рта.~ */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 94
END

IF ~~ THEN BEGIN 24 // from:
  SAY #36416 /* ~Мое терпение подходит к концу, <CHARNAME>. Мой хозяин жаждет крови — и быстрее.~ [BD36416] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #62127 /* ~Потребуется нечто побольше, чем эта вонь, чтобы свернуть Дорна Иль-Хана с его пути.~ */
  IF ~~ THEN EXTERN ~BDDYINGM~ 3
END

IF ~~ THEN BEGIN 26 // from:
  SAY #62131 /* ~Потребуется нечто большее, чем какой-то тухлый гриб, чтобы свернуть Дорна Иль-Хана с выбранного им пути.~ */
  IF ~  !IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDJAHEIJ~ 34
  IF ~  IsValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~BDEDWINJ~ 64
END

IF ~~ THEN BEGIN 27 // from:
  SAY #40063 /* ~Ты мне нравишься, <CHARNAME>.~ */
  IF ~~ THEN EXTERN ~BDBSENT1~ 2
END

IF ~~ THEN BEGIN 28 // from:
  SAY #59501 /* ~Как овцам дело до волков.~ */
  IF ~~ THEN EXTERN ~BDQING~ 2
END

IF ~~ THEN BEGIN 29 // from:
  SAY #51525 /* ~Когда мой покровитель обращается ко мне, я чувствую его голос аж в костном мозгу.~ */
  IF ~~ THEN EXTERN ~BDKJARVA~ 6
END

IF ~~ THEN BEGIN 30 // from:
  SAY #58795 /* ~Иногда кулаки лучше убеждают, чем слова.~ */
  IF ~~ THEN EXTERN ~BDDENELD~ 45
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 321
END

IF ~~ THEN BEGIN 31 // from:
  SAY #41085 /* ~У этого внушительная фигура для огра. Он мог бы одолеть тех двух сразу.~ */
  IF ~~ THEN EXTERN ~BDMURS~ 3
END

IF ~~ THEN BEGIN 32 // from:
  SAY #41087 /* ~Это огр — ЖЕНЩИНА?.. Интересно.~ */
  IF ~~ THEN EXTERN ~BDARBING~ 1
END

IF ~~ THEN BEGIN 33 // from:
  SAY #60123 /* ~Окрасим землю багровой кровь огров!~ */
  IF ~~ THEN DO ~SetGlobal("BD_AllOgresHostile","MYAREA",1)
~ EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #40331 /* ~Пусть висят. Их трудности нас не касаются.~ */
  IF ~~ THEN EXTERN ~BDPCRUS~ 1
END

IF ~~ THEN BEGIN 35 // from:
  SAY #60784 /* ~Позволь мне проучить их, <CHARNAME>. Они быстро поймут, какую глупость совершили и, обещаю тебе, больше никогда не повторят подобную ошибку.~ */
  IF ~~ THEN EXTERN ~BDDAGF21~ 24
END

IF ~~ THEN BEGIN 36 // from:
  SAY #37453 /* ~Какая скромность. Фу.~ [BD37453] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 2
END

IF ~~ THEN BEGIN 37 // from:
  SAY #37474 /* ~Ленивые запоминают только то, что им удобно.~ [BD37474] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 15
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 21
END

IF ~~ THEN BEGIN 38 // from:
  SAY #37481 /* ~Крестовый поход, Пламенный Кулак, Теневые Воры, Арфисты, Зентарим... Мне всё равно, кто кому служит. Любой, кому хватит глупости пойти против меня и моих товарищей, отведает вкуса стали.~ [BD37481] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 15
END

IF ~~ THEN BEGIN 39 // from:
  SAY #37531 /* ~Для того, чтобы руководить, нужно посеять страх в своих последователях. Они должны знать, что неповиновение обойдется им дороже, чем столкновение с любым врагом.~ [BD37531] */
  IF ~~ THEN EXTERN ~BDDELANC~ 8
END

IF ~~ THEN BEGIN 40 // from:
  SAY #37535 /* ~Приличия для дворян и их подхалимов. Мы здесь, чтобы уничтожить Сияющую Леди, а не для того, чтобы наслаждаться прекрасным ужином с ней.~ [BD37535] */
  IF ~~ THEN EXTERN ~BDDELANC~ 7
END

IF ~~ THEN BEGIN 41 // from:
  SAY #60889 /* ~Хорошо сказано, <CHARNAME>. Убийство врага - уже само по себе награда. А если это ещё и принесёт ценную информацию, тем лучше.~ [BD60889] */
  IF ~~ THEN EXTERN ~BDSTONEH~ 18
END

IF ~~ THEN BEGIN 42 // from:
  SAY #37568 /* ~Ты проявляешь к врагам милосердие. Они не сделают то же самое.~ [BD37568] */
  IF ~~ THEN EXTERN ~BDDELANC~ 25
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 35
END

IF ~~ THEN BEGIN 43 // from:
  SAY #37570 /* ~«Друг»? Ты слишком далеко заходишь, монах.~ [BD37570] */
  IF ~~ THEN EXTERN ~BDDELANC~ 25
END

IF ~~ THEN BEGIN 44 // from:
  SAY #43972 /* ~Ты правильно понимаешь.~ [BD43972] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 36
END

IF ~~ THEN BEGIN 45 // from:
  SAY #43978 /* ~Ты слишком добр, Селунит. Безусловно, очень добр.~ [BD43978] */
  IF ~~ THEN EXTERN ~BDNEDERL~ 36
END

IF ~~ THEN BEGIN 46 // from:
  SAY #44043 /* ~Если только один способ гарантировать, чтобы это не произошло... если ещё не слишком поздно.~ [BD44043] */
  IF ~~ THEN EXTERN ~BDCORWIJ~ 152
END

IF ~~ THEN BEGIN 47 // from:
  SAY #44110 /* ~Нам больше нечем заняться, кроме как приглядывать за тобой, ты праздная растрёпа. Возвращайся в лагерь.~ [BD44110] */
  IF ~~ THEN EXTERN ~BDSKIE~ 41
END

IF ~~ THEN BEGIN 48 // from:
  SAY #37815 /* ~Отправляйся к свету, слуга Каэлар!~ [BD37815] */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",350)
ActionOverride("bdbelben",Enemy())
ActionOverride("bdbelben",Shout(ASSIST))
~ EXIT
END

IF ~~ THEN BEGIN 49 // from:
  SAY #50383 /* ~МЁРТВЫЙ водный мефит!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from:
  SAY #37844 /* ~Запомни, что это Дорн Иль-Кхан, слуга Ур-Готоза, бросил тебя в адскую яму!~ [BD37844] */
  IF ~~ THEN EXTERN ~BDVOICE~ 5
END

IF ~~ THEN BEGIN 51 // from:
  SAY #37855 /* ~Умрите за свою Сияющую Леди, пешки Каэлар!~ [BD37855] */
  IF ~~ THEN DO ~ActionOverride("bdhepher",Enemy())
ActionOverride("bdesseri",Enemy())
ActionOverride("bdolvena",Enemy())
ActionOverride("bdhepher",GlobalShout(125))
~ EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #38663 /* ~Когда ты в следующий раз увидишь мой стяг, он будет колыхаться во главе армии, которая идет за тобой. За справедливость. За правосудие.~ [BD38663] */
  IF ~~ THEN EXTERN ~BDDELANC~ 47
END

IF ~~ THEN BEGIN 53 // from:
  SAY #60460 /* ~У грязной твари нет ни единого шанса — мой клинок жаждет испить крови орога!~ [BD60460] */
  IF ~~ THEN EXTERN ~BDGRIMGO~ 3
END

IF ~~ THEN BEGIN 54 // from:
  SAY #61335 /* ~Я позабочусь об этом. Давненько я не отрывал идиотам их недалекие головы.~ [BD61335] */
  IF ~~ THEN EXTERN ~BDHELDMO~ 4
END

IF ~~ THEN BEGIN 55 // from:
  SAY #44218 /* ~Я буду с ними. Это лучше, чем ненадёжное благословение богов.~ [BD44218] */
  IF ~~ THEN EXIT
  IF ~  Global("bd_mdd1247_journal","bd4000",0)
~ THEN DO ~SetGlobal("bd_mdd1247_journal","bd4000",1)
AddJournalEntry(66147,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 56 // from:
  SAY #62268 /* ~Прекрати ныть, <CHARNAME>. Солдаты Каэлар падут перед нами. Это славная битва! Вперед!~ [BD62268] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #38750 /* ~Что у тебя для меня, <CHARNAME>? Это не Ад для Дорн Иль-Кхана.~ [BD38750] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 58 // from:
  SAY #38774 /* ~Да! Оторвем им крылья!~ [BD38774] */
  IF ~~ THEN EXTERN ~BDILLARU~ 2
END

IF ~~ THEN BEGIN 59 // from:
  SAY #65408 /* ~Овцы следуют за своим пастухом даже в том случае, если он ведёт их на бойню.~ [BD65408] */
  IF ~~ THEN EXTERN ~BDDARNAS~ 5
END

IF ~~ THEN BEGIN 60 // from:
  SAY #39823 /* ~Да. Очень забавно.~ [BD39823] */
  IF ~  RandomNum(4,1)
~ THEN EXTERN ~BDTHRIX~ 50
  IF ~  RandomNum(4,2)
~ THEN EXTERN ~BDTHRIX~ 51
  IF ~  RandomNum(4,3)
~ THEN EXTERN ~BDTHRIX~ 52
  IF ~  RandomNum(4,4)
~ THEN EXTERN ~BDTHRIX~ 53
  IF ~  !Global("BD_NumInParty","bd4500",1)
!Global("BD_NumInParty","bd4500",2)
!Global("BD_NumInParty","bd4500",3)
!Global("BD_NumInParty","bd4500",4)
~ THEN EXTERN ~BDTHRIX~ 114
END

IF ~~ THEN BEGIN 61 // from:
  SAY #38882 /* ~МЫ должны убить ее.~ */
  IF ~~ THEN EXTERN ~BDTHRIX~ 12
END

IF ~~ THEN BEGIN 62 // from:
  SAY #39009 /* ~Существует только один хозяин Дорн Иль-Кхана, перед которым он встанет на колени. Ур-Готоз! Направляй мою руку, чтобы уничтожить этого дьявола, который смеет командовать твоим слугой!~ [BD39009] */
  IF ~~ THEN DO ~SetGlobal("bd_thrix_won","global",1)
~ EXTERN ~BDTHRIX~ 140
END

IF ~  Global("BD_Sacrifice_Dorn","bd4500",1)
~ THEN BEGIN 63 // from:
  SAY #39073 /* ~Ты бросил<PRO_HIMHER> меня этому дьяволу, как кусок мяса бешеной собаке. Объяснись.~ [BD39073] */
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
OR(2)
CheckStatGT(Player1,16,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #39074 /* ~Я допустил<PRO_HIMHER> ошибку, теперь я это понял<PRO_HIMHER>. Знаю, что ты не примешь извинений, так что не стану их давать. Просто помни, что в будущем я буду более аккуратнее.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 64
  IF ~  Global("bd_thrix_mark_dorn","global",1)
OR(2)
CheckStatGT(Player1,16,STR)
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #39074 /* ~Я допустил<PRO_HIMHER> ошибку, теперь я это понял<PRO_HIMHER>. Знаю, что ты не примешь извинений, так что не стану их давать. Просто помни, что в будущем я буду более аккуратнее.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
CheckStatLT(Player1,17,STR)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #39074 /* ~Я допустил<PRO_HIMHER> ошибку, теперь я это понял<PRO_HIMHER>. Знаю, что ты не примешь извинений, так что не стану их давать. Просто помни, что в будущем я буду более аккуратнее.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 65
  IF ~  Global("bd_thrix_mark_dorn","global",1)
CheckStatLT(Player1,17,STR)
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #39074 /* ~Я допустил<PRO_HIMHER> ошибку, теперь я это понял<PRO_HIMHER>. Знаю, что ты не примешь извинений, так что не стану их давать. Просто помни, что в будущем я буду более аккуратнее.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_lost","GLOBAL",1)
~ THEN REPLY #39075 /* ~Ты действительно думал, что я позволю этому дьяволу забрать тебя, Дорн? На самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 66
  IF ~  Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_lost","GLOBAL",1)
~ THEN REPLY #39075 /* ~Ты действительно думал, что я позволю этому дьяволу забрать тебя, Дорн? На самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_won","GLOBAL",1)
~ THEN REPLY #39075 /* ~Ты действительно думал, что я позволю этому дьяволу забрать тебя, Дорн? На самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 67
  IF ~  Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_won","GLOBAL",1)
~ THEN REPLY #39075 /* ~Ты действительно думал, что я позволю этому дьяволу забрать тебя, Дорн? На самом деле?~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_lost","GLOBAL",1)
~ THEN REPLY #39076 /* ~Ты не глуп, полуорк. Разберись как-нибудь сам.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 66
  IF ~  Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_lost","GLOBAL",1)
~ THEN REPLY #39076 /* ~Ты не глуп, полуорк. Разберись как-нибудь сам.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
  IF ~  !Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_won","GLOBAL",1)
~ THEN REPLY #39076 /* ~Ты не глуп, полуорк. Разберись как-нибудь сам.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 67
  IF ~  Global("bd_thrix_mark_dorn","global",1)
Global("BD_Thrix_riddle_won","GLOBAL",1)
~ THEN REPLY #39076 /* ~Ты не глуп, полуорк. Разберись как-нибудь сам.~ */ DO ~SetGlobal("BD_Sacrifice_Dorn","bd4500",3)
~ GOTO 68
END

IF ~~ THEN BEGIN 64 // from: 63.0
  SAY #39077 /* ~Следи за тем, что делаешь. Я обещаю, что следующая оплошность в суждениях, станет твоей последней.~ [BD39077] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 65 // from: 63.2
  SAY #39078 /* ~У тебя нет будущего, предате<PRO_SONDAUGHTER>!~ [BD39078] */
  IF ~~ THEN DO ~DestroyAllFragileEquipment(ADAMANTINE)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 66 // from: 63.4 63.8
  SAY #39079 /* ~Ты играл<PRO_HIMHER> по правилам Трикса, чтобы добиться своих целей, и проиграв, понял<PRO_HIMHER>, что не можешь потерять меня. Да, теперь я это понимаю. Я бы сделал тоже самое. Хорошо. Сияющая Ведьма до сих пор жива. Давай отыщем ее и исправим эту ситуацию.~ [BD39079] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 67 // from: 63.6 63.10
  SAY #39080 /* ~Ты играл<PRO_HIMHER> по правилам Трикса, чтобы добиться своих целей, и преуспел<PRO_HIMHER> в этом. Но ты понимал<PRO_HIMHER>, что не можешь позволить себе потерять меня и не хотел<PRO_HIMHER> придерживаться соглашению, если бы оно обернулось поражением. Да, теперь я это понимаю. Я бы сделал тоже самое. Хорошо. Каэлар до сих пор жива, и я хочу исправить это как можно скорее.~ [BD39080] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 68 // from: 63.1 63.3 63.5 63.7 63.9 63.11
  SAY #69995 /* ~Моя душа уже принадлежит другому. Этот дьявол не может ничего потребовать от меня, и когда он вернётся, я его порублю в клочья. Если ты продолжишь путешествовать со мной, то сможешь принять участие в этом кровопролитии.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 69 // from:
  SAY #39229 /* ~Я бы оставил.~ [BD39229] */
  IF ~~ THEN EXTERN ~BDAUN~ 16
  IF ~  IsValidForPartyDialogue("VOGHILN")
~ THEN EXTERN ~BDVOGHIJ~ 43
END

IF ~~ THEN BEGIN 70 // from:
  SAY #39286 /* ~Мне не нравится это место, меня ожидает иной ад. Давайте вернемся в Драконье Копье.~ [BD39286] */
  IF ~~ THEN EXTERN ~BDAUN~ 30
END

IF ~~ THEN BEGIN 71 // from:
  SAY #39334 /* ~Портал закрыт. Давайте оставим эту дверь склепа открытой. Мне нужно поговорить с Торсин де Ленси о его решении запереть меня здесь с ордой Кругов Ада.~ [BD39334] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 72 // from:
  SAY #39406 /* ~Похоже не только меня одного раздражало беспрерывное нытье этой девки. Я уже был сыт ею по горло, поэтому рад, что ты убил<PRO_HIMHER> ее.~ [BD39406] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #48295 /* ~Наконец-то разумное решение.~ */
  IF ~~ THEN EXTERN ~BDDOSIA~ 20
END

IF ~~ THEN BEGIN 74 // from:
  SAY #40131 /* ~Дроу права. Судьбы этих существ ничего не значат. Идем дальше.~ */
  IF ~~ THEN EXTERN ~BDCHORST~ 0
END

IF ~~ THEN BEGIN 75 // from:
  SAY #40962 /* ~Чести они никоим образом не заслужили.~ */
  IF ~~ THEN EXTERN ~BDJAMVEN~ 15
END

IF ~~ THEN BEGIN 76 // from:
  SAY #40693 /* ~Похоже сахуагины сбежали. Придется найти другую пищу.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("neera")
~ THEN EXTERN ~BDNEERAJ~ 67
END

IF ~~ THEN BEGIN 77 // from:
  SAY #40701 /* ~Да. Славная кровавая резня, судя по всему.~ */
  IF ~~ THEN DO ~Kill("bdgfguax")
~ EXIT
  IF ~  IsValidForPartyDialogue("mkhiin")
~ THEN EXTERN ~BDMKHIIJ~ 125
END

IF ~~ THEN BEGIN 78 // from:
  SAY #40265 /* ~Когда мы превратились в простых рабочих, которые тратят свое время на перетаскивание мешков с зерном?~ */
  IF ~~ THEN EXTERN ~BDLADLE~ 26
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN EXTERN ~BDSAFANJ~ 116
END

IF ~  Global("bd_DornRomance1","GLOBAL",1)
~ THEN BEGIN 79 // from:
  SAY #54159 /* ~Хорошо быть вне этой проклятой клетки. Я уже неделями чувствую на своей спине шишку.~ */
  IF ~~ THEN REPLY #54160 /* ~О чём ты думал, нападая на весь этот народ?~ */ DO ~SetGlobal("bd_DornRomance1","GLOBAL",2)
~ GOTO 80
  IF ~~ THEN REPLY #54161 /* ~Массаж спины может творить чудеса.~ */ DO ~SetGlobal("bd_DornRomance1","GLOBAL",2)
~ GOTO 81
  IF ~~ THEN REPLY #54162 /* ~У меня нет времени на нытье.~ */ DO ~SetGlobal("bd_DornRomance1","GLOBAL",2)
~ GOTO 82
END

IF ~~ THEN BEGIN 80 // from: 79.0 81.0 82.0 84.2
  SAY #54163 /* ~Я напал на одну персону. К сожалению, меня заставили напасть на него, когда он обращался ко всем в лагере.~ */
  IF ~~ THEN REPLY #54164 /* ~Что ты имеешь в виду, что тебя «заставили» напасть на него?~ */ GOTO 83
  IF ~~ THEN REPLY #54165 /* ~Зачем тебе нападать на кого-то?~ */ GOTO 83
  IF ~~ THEN REPLY #54166 /* ~У меня нет времени на нытье.~ */ GOTO 82
END

IF ~~ THEN BEGIN 81 // from: 79.1 82.1
  SAY #54167 /* ~Я не какой-то ребёнок, которого нужно обнять.~ */
  IF ~~ THEN REPLY #54168 /* ~Забудь, что я сказал. Почему бы тебе не рассказать мне, почему ты напал на весь этот народ?~ */ GOTO 80
  IF ~~ THEN REPLY #54169 /* ~Это не то, что я имел ввиду.~ */ GOTO 84
  IF ~~ THEN REPLY #54170 /* ~Не смей говорить со мной в таком тоне. Вспомни, кто из нас сидел в клетке, как собака.~ */ GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 79.2 80.2 81.2 83.2
  SAY #54171 /* ~Я пропущу это мимо ушей. Считай, что тебе повезло, что ты освободил меня, <CHARNAME>. Я был бы не таким снисходителным тогда.~ */
  IF ~~ THEN REPLY #54172 /* ~Мои слова были небрежны. Расскажи мне, почему ты напал на весь этот народ?~ */ GOTO 80
  IF ~~ THEN REPLY #54173 /* ~Ты выглядишь ужасно напряженным, Дорн. Возможно, тебе стоит почесать спинку?~ */ GOTO 81
  IF ~~ THEN REPLY #54174 /* ~Нападёшь на меня, и не успеешь моргнуть, как окажешься в этой клетке. Хватит болтать. Давай выдвигаться.~ */ GOTO 90
END

IF ~~ THEN BEGIN 83 // from: 80.0 80.1
  SAY #54175 /* ~Мне было поручено уничтожить Хорморна, священника Каэлар, когда он совершал так называемый ритуал Просвещения Освободительного похода, меня не предупредели, что в ритуале принимали участие почти все освободители в радиусе десяти миль.~ */
  IF ~~ THEN REPLY #54176 /* ~Тогда зачем ты это сделал?~ */ GOTO 85
  IF ~~ THEN REPLY #54177 /* ~Не самая лёгкая задача в мире. Но ты всё равно решился?~ */ GOTO 85
  IF ~~ THEN REPLY #54178 /* ~Достаточно твоей бессмысленной болтовни. Нам нужно двигаться дальше.~ */ GOTO 82
END

IF ~~ THEN BEGIN 84 // from: 81.1
  SAY #54179 /* ~Тогда что ты имел ввиду?~ */
  IF ~~ THEN REPLY #54180 /* ~Надеюсь, ты со временем это поймёшь.~ */ GOTO 90
  IF ~~ THEN REPLY #54181 /* ~Ты. И я. Вместе. Наедине. Массаж.~ */ GOTO 91
  IF ~~ THEN REPLY #54182 /* ~Это не имеет значения. Почему ты напал на Освободительный поход?~ */ GOTO 80
END

IF ~~ THEN BEGIN 85 // from: 83.0 83.1
  SAY #54183 /* ~Я должен делать то, что приказывает мой господин Ур-Готоз, несмотря на мои личные чувства по этому поводу. Мой обет с ним требует моего послушания. В обмен он дарует мне мою тёмную силу.~ */
  IF ~~ THEN REPLY #54184 /* ~Что это сила даёт, если тебе приходиться вступать в битву, в которой нельзя победить?~ */ GOTO 86
  IF ~~ THEN REPLY #54185 /* ~А если ты ослушаешься?~ */ GOTO 87
  IF ~~ THEN REPLY #54186 /* ~Тогда ты ничто иное как раб. Я думал о тебе лучше, Дорн.~ */ GOTO 88
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #54187 /* ~Ты понятия не имеешь. Я был силой, с которой нужно было считаться ещё до моей договорённости с Ур-Готозом. Теперь моя сила, моя власть не имеет себе равных.~ */
  IF ~~ THEN REPLY #54188 /* ~И что произойдёт, если ты ослушаешься?~ */ GOTO 87
  IF ~~ THEN REPLY #54189 /* ~Тогда ты ничто иное как раб. Я думал о тебе лучше, Дорн.~ */ GOTO 88
  IF ~~ THEN REPLY #54190 /* ~Это правда. Ты невероятная сила на поле битвы.~ */ GOTO 89
END

IF ~~ THEN BEGIN 87 // from: 85.1 86.0
  SAY #54191 /* ~В лучшем случае, Ур-Готоз лишил бы меня его силы. Он, по всей вероятности, убил бы меня за мою наглость.~ */
  IF ~~ THEN REPLY #54192 /* ~Однако, тем временем, у тебя есть сила и смелость, подобных которых я никогда не видел.~ */ GOTO 89
  IF ~~ THEN REPLY #54193 /* ~Тогда ты ничто иное как раб. Я думал о тебе лучше, Дорн.~ */ GOTO 88
  IF ~~ THEN REPLY #54194 /* ~Мне кажется, что мы все должны платить цену за наши способности. Пошли. Мы должны двигаться дальше.~ */ GOTO 90
END

IF ~~ THEN BEGIN 88 // from: 85.2 86.1 87.1
  SAY #54195 /* ~Я сделал то, что было необходимо. Было бы разумно не недооценивать то, что я получил, привязыв себя к Ур-Готозу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 89 // from: 86.2 87.0
  SAY #54196 /* ~Я рад, что ты заметил.~ */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 82.2 84.0 87.2 89.0 91.0
  SAY #54197 /* ~Веди и я последую за тобой в бой. Постарайся скорее привести меня к своим врагам, чтобы я смог утолить свою жажду крови.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 91 // from: 84.1
  SAY #54198 /* ~Сейчас не самое подходящее время и место. Возможно, позже.~ */
  IF ~~ THEN GOTO 90
END

IF ~  Global("bd_DornRomance2","GLOBAL",1)
~ THEN BEGIN 92 // from:
  SAY #54199 /* ~Это бессмысленно. Мы были бы намного быстрее и эффективнее в небольших группах.~ */
  IF ~~ THEN REPLY #54200 /* ~Спасибо за твоё экспертное мнение, Дорн. Очевидно, ты видел многие осады.~ */ DO ~SetGlobal("bd_DornRomance2","GLOBAL",2)
~ GOTO 93
  IF ~~ THEN REPLY #54201 /* ~Возможно, но именно таким образом мы ведём дела.~ */ DO ~SetGlobal("bd_DornRomance2","GLOBAL",2)
~ GOTO 94
  IF ~~ THEN REPLY #54202 /* ~Согласен. Когда придёт время, мы оставим этих дураков в пыли и сделаем все правильно.~ */ DO ~SetGlobal("bd_DornRomance2","GLOBAL",2)
~ GOTO 95
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #54203 /* ~Я сразу распознаю идиотскую затею, <CHARNAME>.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 94 // from: 92.1
  SAY #54204 /* ~Безопасный вариант редко бывает самым эффективным.~ */
  IF ~~ THEN REPLY #54205 /* ~Только потому, что что-то безопасно, не означает, что это опрометчиво.~ */ GOTO 96
  IF ~~ THEN REPLY #54206 /* ~И что бы ты конкретно предложил? Фронтальную атаку крошечной группы авантюристов против целой армии?~ */ GOTO 96
  IF ~~ THEN REPLY #54207 /* ~Но ЭТОТ безопасный.~ */ GOTO 96
END

IF ~~ THEN BEGIN 95 // from: 92.2
  SAY #54208 /* ~Хорошо. Рад видеть, что у тебя всё ещё голова на плечах.~ */
  IF ~~ THEN GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 93.0 94.0 94.1 94.2 95.0
  SAY #54209 /* ~Лучше всего было бы отказаться от этой глупости и позволить крестьянам ссориться между собой. Однако ясно, что ты решил довести это дело до конца.~ */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #54210 /* ~Иногда... я... завидую твоей свободе, <CHARNAME>.~ */
  IF ~~ THEN REPLY #54211 /* ~Почему ты так говоришь?~ */ GOTO 98
  IF ~~ THEN REPLY #54212 /* ~Какая свобода?~ */ GOTO 98
  IF ~~ THEN REPLY #54213 /* ~Да, я могу представить.~ */ GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0 97.1 97.2
  SAY #54214 /* ~Ты сражаешься за своё собственное знамя. Ты выбираешь свои цели, свои причины, свои кампании.~ */
  IF ~~ THEN REPLY #54215 /* ~И ты исполняешь прихоти Ур-Готоза.~ */ GOTO 99
  IF ~~ THEN REPLY #54216 /* ~Я не настолько свободен, как ты думаешь.~ */ GOTO 100
  IF ~~ THEN REPLY #54217 /* ~Ты думаешь, что я правильно выбираю?~ */ GOTO 102
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #54218 /* ~В некотором смысле, да. В другом - я решил служить. Это было моё решение привязать себя к своему господину.~ */
  IF ~~ THEN REPLY #54219 /* ~Однако, правда ли это? Или ты был бессилен поступить иначе?~ */ GOTO 104
  IF ~~ THEN REPLY #54220 /* ~Я понимаю. Я тоже не настолько свободен, как ты думаешь.~ */ GOTO 100
  IF ~~ THEN REPLY #54221 /* ~А мои решения? Как ты думаешь, я правильно выбираю?~ */ GOTO 102
  IF ~~ THEN REPLY #54222 /* ~Мы должны двигаться дальше.~ */ GOTO 105
END

IF ~~ THEN BEGIN 100 // from: 98.1 99.1
  SAY #54223 /* ~Нет? Объясни.~ */
  IF ~~ THEN REPLY #54224 /* ~Ты думаешь, что я делаю то, что выбираю? Нет. Это всегда решалось другими, так или иначе. Во многом я так же бессилен, как и ты.~ */ GOTO 104
  IF ~~ THEN REPLY #54225 /* ~Может быть, я могу свободно выбирать свой путь, но мне требуются союзники, чтобы идти по нему. Я попросил тебя сражаться вместе со мной, потому что ты мне нужен.~ */ GOTO 101
  IF ~~ THEN REPLY #54226 /* ~Я принимаю решения, которые хочу, но в конечном итоге я должен отвечать тем, кто следует за мной. Как ты думаешь, я правильно выбираю?~ */ GOTO 102
END

IF ~~ THEN BEGIN 101 // from: 100.1
  SAY #54227 /* ~По крайней мере, у тебя есть чувство распознать ценного союзника, когда ты его видишь.~ */
  IF ~~ THEN GOTO 104
END

IF ~~ THEN BEGIN 102 // from: 98.2 99.2 100.2
  SAY #54228 /* ~Если у тебя есть какие-либо сомнения относительно решений, которые ты принимаешь, уходи с поста лидера. Ты не имеешь права отдавать приказы, если ты не знаешь, что делаешь.~ */
  IF ~~ THEN GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.0
  SAY #54229 /* ~Это прозвучало жёстче, чем я хотел. В прошлом, я следовал за некомпетентными лидерами и это привело к грязным концам. Я не хочу, чтобы это произошло здесь.~ */
  IF ~~ THEN REPLY #54230 /* ~Я тоже.~ */ GOTO 105
  IF ~~ THEN REPLY #54231 /* ~Следи за языком, чёрный страж. У меня нет желания быть отчитанным одним из моих меньших.~ */ GOTO 105
  IF ~~ THEN REPLY #54232 /* ~Забудь об этом. Давай выдвигаться.~ */ GOTO 105
END

IF ~~ THEN BEGIN 104 // from: 99.0 100.0 101.0
  SAY #54233 /* ~Я далеко не бессилен. Но власть - это не свобода.~ */
  IF ~~ THEN GOTO 105
END

IF ~~ THEN BEGIN 105 // from: 99.3 103.0 103.1 103.2 104.0
  SAY #54234 /* ~От этого разговора о свободе и выборе возникает вопрос в моей голове. Есть ли среди нашей группы, кого ты считаешь потенциальным партнёром? Я хочу знать, кому ты предан.~ */
  IF ~  OR(2)
Global("bd_neera_romanceactive","global",1)
Global("bd_neera_romanceactive","global",2)
~ THEN REPLY #54235 /* ~Да. Это Нира.~ */ GOTO 106
  IF ~  Global("bd_safana_romanceactive","global",1)
~ THEN REPLY #54236 /* ~Должна признать, что постоянно думаю о Сафане.~ */ GOTO 106
  IF ~  Global("bd_corwin_romanceactive","global",1)
~ THEN REPLY #54237 /* ~Корвин - красивая женщина. Я часто думаю о ней.~ */ GOTO 106
  IF ~  Global("bd_rasaad_romanceactive","global",1)
~ THEN REPLY #54238 /* ~Мы с Расаадом хорошо ладим. Наша дружба может перерасти во что-то большее.~ */ GOTO 106
  IF ~  Global("bd_glint_romanceactive","global",1)
~ THEN REPLY #54239 /* ~Да. Глинт добивается моих чувств.~ */ GOTO 106
  IF ~  Global("bd_viconia_romanceactive","global",1)
~ THEN REPLY #54240 /* ~Викония восхищает меня.~ */ GOTO 106
  IF ~  Global("bd_voghiln_romanceactive","global",1)
~ THEN REPLY #70625 /* ~Вогильн попался на глаза.~ */ GOTO 106
  IF ~~ THEN REPLY #54241 /* ~На самом деле я нахожу тебя довольно интригующим, Дорн.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_rasaad_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_voghiln_romanceactive","global",3)
~ GOTO 108
  IF ~~ THEN REPLY #54242 /* ~Я считаю свою миссию более важной, чем романтические отношения. У меня нет любовника, и я не хочу его заводить.~ */ DO ~SetGlobal("bd_neera_romanceactive","global",3)
SetGlobal("bd_safana_romanceactive","global",3)
SetGlobal("bd_corwin_romanceactive","global",3)
SetGlobal("bd_rasaad_romanceactive","global",3)
SetGlobal("bd_glint_romanceactive","global",3)
SetGlobal("bd_viconia_romanceactive","global",3)
SetGlobal("bd_voghiln_romanceactive","global",3)
SetGlobal("bd_dorn_romanceactive","global",3)
~ GOTO 107
END

IF ~~ THEN BEGIN 106 // from: 105.0 105.1 105.2 105.3 105.4 105.5 105.6
  SAY #54243 /* ~Я буду внимательно присматривать за ними. Если они введут тебя в заблуждение, они познают мой гнев.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dorn_romanceactive","global",3)
~ EXIT
END

IF ~~ THEN BEGIN 107 // from: 105.8
  SAY #54244 /* ~Мудрый план действий. Я уважаю твоё решение.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 108 // from: 105.7
  SAY #54245 /* ~Не глупи. Мы находимся в состоянии войны, и я не какая-то глупая хозяйка за которой нужно ухаживать.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_DornRomance3","GLOBAL",1)
~ THEN BEGIN 109 // from:
  SAY #54246 /* ~Это невыносимо!~ */
  IF ~~ THEN REPLY #54247 /* ~Что случилось?~ */ DO ~SetGlobal("bd_DornRomance3","GLOBAL",2)
~ GOTO 110
  IF ~~ THEN REPLY #54248 /* ~Согласен. Я терпеть не могу болтаться вокруг этих тёмных пещер.~ */ DO ~SetGlobal("bd_DornRomance3","GLOBAL",2)
~ GOTO 110
  IF ~~ THEN REPLY #54249 /* ~Не сейчас, Дорн.~ */ DO ~SetGlobal("bd_DornRomance3","GLOBAL",2)
~ GOTO 111
END

IF ~~ THEN BEGIN 110 // from: 109.0 109.1
  SAY #54250 /* ~Мы должны атаковать врага с поднятой головой. Они должны видеть лица тех, кто их уничтожит.~ */
  IF ~~ THEN REPLY #54251 /* ~Доверься мне. Они увидят. Они просто станут немного слабее, когда мы это сделаем.~ */ GOTO 112
  IF ~~ THEN REPLY #54252 /* ~У нас будет ещё много битв впереди. МНОГО. Я рассчитываю увидеть тебя в крови от головы до пяток.~ */ GOTO 112
  IF ~~ THEN REPLY #54253 /* ~Тихо, Дорн. У меня итак дел по горло.~ */ GOTO 111
END

IF ~~ THEN BEGIN 111 // from: 109.2 110.2 112.2 118.3
  SAY #54254 /* ~Очевидно, что моё мнение не важно. Я запомню это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 112 // from: 110.0 110.1
  SAY #54255 /* ~Хмм. Возможно, у этого плана есть определённый смысл. В данный момент ты напоминаешь мне кое-кого, кого я когда-то знал.~ */
  IF ~~ THEN REPLY #54256 /* ~Воспоминание? Это не похоже на тебя.~ */ GOTO 113
  IF ~~ THEN REPLY #54257 /* ~Кого?~ */ GOTO 114
  IF ~~ THEN REPLY #54258 /* ~У нас нет времени на пустую болтовню.~ */ GOTO 111
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #54259 /* ~Воспоминание требует любви или ностальгии: я не балуюсь ни тем, ни другим. Я просто поделился наблюдением.~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 112.1 113.0
  SAY #54260 /* ~Когда я был мальчиком, племенем Иль-Хана руководил свирепый воин, мужчина по имени Аркташ.~ */
  IF ~~ THEN GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 114.0
  SAY #54261 /* ~Истории гласят, что он тоже использовал хитрость в свою пользу.~ */
  IF ~~ THEN REPLY #54262 /* ~Лестное сравнение.~ */ GOTO 116
  IF ~~ THEN REPLY #54263 /* ~Знаешь, я предпочитаю прямой бой по мере возможности.~ */ GOTO 116
  IF ~~ THEN REPLY #54264 /* ~Продолжай. Я хотел бы услышать больше об этом Аркташе, на которого я так сильно похож.~ */ GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 115.0 115.1 115.2
  SAY #54265 /* ~Я боготворил его какое-то время. Было ясно, что он был умным и хитрым. Впечатляющий лидер, который сделал много для нашего племени за своё короткое правление.~ */
  IF ~~ THEN REPLY #54266 /* ~Что случилось?~ */ GOTO 117
  IF ~~ THEN REPLY #54267 /* ~Спасибо за сравнение.~ */ GOTO 117
  IF ~~ THEN REPLY #54268 /* ~Умный и хитрый, так и есть. Но я также жестокий. Моя кровь просто кипит. Разве ты не чувствуешь тепло, исходящее от моего тела, когда стоишь рядом со мной?~ */ GOTO 120
END

IF ~~ THEN BEGIN 117 // from: 116.0 116.1
  SAY #54269 /* ~Аркташ потворствовал его пути к власти; он не заработал своё место кровью. Несмотря на то добро, что он сделал для племени, его соперники работали над тем, чтобы уничтожить его.~ */
  IF ~~ THEN GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #54270 /* ~Но он был убит менее чем за сезон своего правления. Похоже, что он недостаточно уважал своих врагов, чтобы открыто с ними встретиться, и пострадал от последствий.~ */
  IF ~~ THEN REPLY #54271 /* ~Ты не можешь сравнивать это с тем, что мы делаем, Дорн. Это совершенно разные ситуации.~ */ GOTO 119
  IF ~~ THEN REPLY #54272 /* ~К чему именно ты клонишь?~ */ GOTO 119
  IF ~~ THEN REPLY #54273 /* ~Да, мне нравится взвешивать шансы, но у меня также и боевой дух. Ты хотел оскорбить или предупредить меня своей историей? Ты распалил меня. Я докажу тебе свою силу.~ */ GOTO 120
  IF ~~ THEN REPLY #54274 /* ~Какая оскорбительная история. Никогда больше не говори со мной так.~ */ DO ~SetGlobal("bd_dorn_romanceactive","global",3)
~ GOTO 111
END

IF ~~ THEN BEGIN 119 // from: 118.0 118.1
  SAY #54275 /* ~Не позволяй своей хитрости сделать себя мягким. Всё, что я могу сделать для тебя, так это защитить тебя на поле боя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 120 // from: 116.2 118.2
  SAY #54276 /* ~Я вижу страсть в твоих глазах, но ты должен подкрепить свои слова действием. Время покажет, закончится ли твоя история, как у Аркташа, или ты создашь свою собственную судьбу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_DornRomance4","GLOBAL",1)
~ THEN BEGIN 121 // from:
  SAY #54277 /* ~<CHARNAME>... на пару слов?~ */
  IF ~~ THEN REPLY #54278 /* ~Что такое?~ */ DO ~SetGlobal("bd_DornRomance4","GLOBAL",2)
~ GOTO 123
  IF ~~ THEN REPLY #54279 /* ~Если будешь краток. Мы можем ненадолго остановиться.~ */ DO ~SetGlobal("bd_DornRomance4","GLOBAL",2)
~ GOTO 123
  IF ~~ THEN REPLY #54280 /* ~«Закрой рот». Этих слов будет достаточно для тебя?~ */ DO ~SetGlobal("bd_DornRomance4","GLOBAL",2)
~ GOTO 123
END

IF ~~ THEN BEGIN 122 // from:
  SAY #54281 /* ~Твой колючий язык потерпел неудачу пролить кровь, но я придержу свой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from: 121.0 121.1 121.2
  SAY #54282 /* ~Я думал о последнем нашем разговоре. Я хочу кое-что добавить.~ */
  IF ~~ THEN REPLY #54283 /* ~Я слушаю.~ */ GOTO 124
  IF ~~ THEN REPLY #54284 /* ~Ещё одна история о орке-воине, который умер ужасной смертью и которая напоминает тебе обо мне? В таком случае, я пас.~ */ GOTO 124
  IF ~~ THEN REPLY #54285 /* ~Говори тогда.~ */ GOTO 124
END

IF ~~ THEN BEGIN 124 // from: 123.0 123.1 123.2
  SAY #54286 /* ~Возможно, до сих пор, я не оказывал тебе должного, чтобы возглавить нас, доверия. Я не стратег. Я — воин. Я... восхищаюсь твоей способностью думать несмотря на опасность.~ */
  IF ~~ THEN REPLY #54287 /* ~Спасибо. Благодаря этому я до сих пор жив.~ */ GOTO 125
  IF ~~ THEN REPLY #54288 /* ~Это... это был комплимент? Дорн. Я не знаю, что и ответить.~ */ GOTO 126
  IF ~~ THEN REPLY #54289 /* ~Если ты высказался, давай двигаться дальше.~ */ DO ~SetGlobal("bd_dorn_romanceactive","global",2)
~ GOTO 131
END

IF ~~ THEN BEGIN 125 // from: 124.0
  SAY #54290 /* ~Наиболее желательные навыки - те, которые заставляют наши сердца биться минута за минутой.~ */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 126 // from: 124.1
  SAY #54291 /* ~Ещё один прекрасный пример твоей сообразительности во время стресса. Тебе повезло, что у меня игровое настроении.~ */
  IF ~~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 125.0 126.0
  SAY #54292 /* ~Сила может проявляется в разных формах. Это я усвоил. Твоя сила более утонченная. Моя, одарённая Ур-Готозом, - это сила телесности.~ */
  IF ~~ THEN REPLY #54293 /* ~У тебя, безусловно, мощное тело.~ */ GOTO 128
  IF ~~ THEN REPLY #54294 /* ~Скажу, что твои мышцы впечатляют.~ */ GOTO 128
  IF ~~ THEN REPLY #54295 /* ~Да, ты славный воин. Может продолжим путь?~ */ DO ~SetGlobal("bd_dorn_romanceactive","global",2)
~ GOTO 131
END

IF ~~ THEN BEGIN 128 // from: 127.0 127.1
  SAY #54296 /* ~И ты ещё не видел всего, на что оно способно. Да, я воин, но я могу использовать это тело в гораздо более приятных целях.~ */
  IF ~~ THEN REPLY #54297 /* ~Я могу представить. На самом деле я представлял. Много раз...~ */ GOTO 129
  IF ~~ THEN REPLY #54298 /* ~Поверь мне, я заметил твою фигуру. Сейчас просто не время. Однако, не стоит сомневаться, ты будешь в моих мыслях.~ */ GOTO 131
  IF ~~ THEN REPLY #54299 /* ~Это не тот разговор, которого я ожидал от тебя, Дорн. С этого момента думай о нашей миссии.~ */ DO ~SetGlobal("bd_dorn_romanceactive","global",3)
~ GOTO 131
END

IF ~~ THEN BEGIN 129 // from: 128.0
  SAY #54300 /* ~Нам нужно идти, я знаю. Но мы можем найти минутку для друг друга.~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #54301 /* ~Моя кровь кипит от предвкушения. Давай продолжим путь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_dorn_romanceactive","global",2)
~ EXIT
END

IF ~~ THEN BEGIN 131 // from: 124.2 127.2 128.1 128.2
  SAY #54302 /* ~Быть по сему.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_DornRomance5","GLOBAL",1)
~ THEN BEGIN 132 // from:
  SAY #54303 /* ~Авернус. Это было неизбежно. Путь, по которому я иду, может привести меня только в тот или иной ад.~ */
  IF ~~ THEN REPLY #54304 /* ~Цель - просто посетить, а не остаться навсегда.~ */ DO ~SetGlobal("bd_DornRomance5","GLOBAL",2)
~ GOTO 133
  IF ~~ THEN REPLY #54305 /* ~Почему ты думаешь, что попадёшь в ад?~ */ DO ~SetGlobal("bd_DornRomance5","GLOBAL",2)
~ GOTO 134
  IF ~~ THEN REPLY #54306 /* ~Давай сделаем это.~ */ DO ~SetGlobal("bd_DornRomance5","GLOBAL",2)
~ GOTO 142
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #54307 /* ~Если всё пойдёт хорошо, мы вернёмся. Если нет... тогда, возможно, останемся навсегда.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 134 // from: 132.1
  SAY #54308 /* ~Убийство многих не остаётся незамеченным или безнаказанным.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 133.0 134.0
  SAY #54309 /* ~По крайней мере, когда я умру, я буду обеспечен. Я буду коротать вечность на службе Ур-Готоза, и посею разрушения в Кровавой войне во имя его.~ */
  IF ~~ THEN REPLY #54310 /* ~Это звучит не очень привлекательно.~ */ GOTO 136
  IF ~~ THEN REPLY #54311 /* ~Кровавая война?~ */ GOTO 137
  IF ~~ THEN REPLY #54312 /* ~Нам стоит замолчать и покончить с этим.~ */ GOTO 142
END

IF ~~ THEN BEGIN 136 // from: 135.0
  SAY #54313 /* ~Я уверен, что это большая честь.~ */
  IF ~~ THEN GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 135.1 136.0
  SAY #54314 /* ~Кровавая война - это бесконечная битва между дьяволами и демонами. Время от времени оба одерживали верх, и я не сомневаюсь, что мы скоро встретимся с одной из главных сил в войне.~ */
  IF ~~ THEN REPLY #54315 /* ~Если мы должны пойти в Девять Кругов Ада, чтобы покончить с этим, тогда мы это сделаем. И мы победим.~ */ GOTO 138
  IF ~~ THEN REPLY #54316 /* ~Звучит как подходящая судьба для тебя... и, возможно, когда-нибудь, для меня.~ */ GOTO 138
  IF ~~ THEN REPLY #54317 /* ~Тогда давай покончим с этим.~ */ GOTO 142
END

IF ~~ THEN BEGIN 138 // from: 137.0 137.1
  SAY #54318 /* ~Огонь портала отражает тьму в твоём сердце. Мы с тобой единственные в своём роде, <CHARNAME>.~ */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 138.0
  SAY #54319 /* ~В моих жилах горит кровь орков. Если мы не будем действовать в ближайшее время, мне придётся либо кого-нибудь убить, либо бросить вызов тебе.~ */
  IF ~~ THEN REPLY #54320 /* ~Тогда позволь нам пройти через этот портал, и я буду наблюдать за тобой, как ты убиваешь легионы извергов на той стороне.~ */ GOTO 141
  IF ~~ THEN REPLY #54321 /* ~Я думаю, ты знаешь, какой из этих двух вариантов я бы предпочёл.~ */ GOTO 140
  IF ~~ THEN REPLY #54322 /* ~Хватит болтать. Давай покончим с этим.~ */ GOTO 142
END

IF ~~ THEN BEGIN 140 // from: 139.1
  SAY #54323 /* ~Поскольку нам не хватает времени и уединения, я удовлетворю себя только твоим вкусом, прежде чем разорвать наших врагов на куски.~ */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 141 // from: 139.0
  SAY #54324 /* ~Да! Сначала я удовлетворю себя вкусом тебя, а потом мы поставим легионы ада на колени!~ */
  IF ~~ THEN GOTO 142
END

IF ~~ THEN BEGIN 142 // from: 132.2 135.2 137.2 139.2 140.0 141.0
  SAY #54325 /* ~Через портал! В пекло!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 143 // from:
  SAY #54775 /* ~Я поверю в это, когда увижу это, гном... возможно, даже и тогда нет. Если я отрежу тебе язык и твои пальцы, ты все равно найдёшь способ донести свои мысли. Это слабость твоего характера: ты не можешь справиться с собой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 144 // from:
  SAY #51733 /* ~Мы зря тратим время. Резня неизбежна - давайте начнём, чем быстрее, тем лучше.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 128
END

IF ~~ THEN BEGIN 145 // from:
  SAY #51749 /* ~Я не вижу тут проблемы. Совершенно никаких проблем.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 8
END

IF ~~ THEN BEGIN 146 // from:
  SAY #56452 /* ~Более лучших.~ */
  IF ~~ THEN EXTERN ~BDRAGGEM~ 13
END

IF ~~ THEN BEGIN 147 // from:
  SAY #56470 /* ~Нас следовало дать им быструю смерть, не более того. Гоблин права.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 144
END

IF ~~ THEN BEGIN 148 // from:
  SAY #50314 /* ~Какая разница? Теперь они мертвы, и нас не беспокоят.~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 3
  IF ~  IsValidForPartyDialogue("dynaheir")
~ THEN EXTERN ~BDDYNAHJ~ 129
END

IF ~~ THEN BEGIN 149 // from:
  SAY #50316 /* ~Оглянись вокруг, ведьма. Враг побеждён.~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 3
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN EXTERN ~BDCORWIJ~ 313
END

IF ~~ THEN BEGIN 150 // from:
  SAY #50346 /* ~Уважение нужно заслужить, монах. Они получили то, что заслужили, если не лучше.~ */
  IF ~~ THEN EXTERN ~BDHALAT~ 14
END

IF ~~ THEN BEGIN 151 // from:
  SAY #48967 /* ~Заикающийся кретин в кои то веки прав. То, что ты понимаешь, всегда легче уничтожить.~ */
  IF ~~ THEN EXTERN ~BDDENELD~ 9
END

IF ~~ THEN BEGIN 152 // from:
  SAY #49047 /* ~Монстр ходит рядом с тобой, <CHARNAME>. Подумай над своими словами, чтобы не сказать то, о чём я заставлю тебя сожалеть.~ */
  IF ~~ THEN EXTERN ~BDRAVOC~ 13
END

IF ~~ THEN BEGIN 153 // from:
  SAY #58813 /* ~Да. «Даже» орк.~ */
  IF ~~ THEN EXTERN ~BDRAVOC~ 15
END

IF ~~ THEN BEGIN 154 // from:
  SAY #58816 /* ~Монстр падёт.~ */
  IF ~~ THEN EXTERN ~BDSINDRE~ 14
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 87
END

IF ~~ THEN BEGIN 155 // from:
  SAY #58818 /* ~Но мы сделаем тебе больно, если ты подашь повод.~ */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 156 // from: 155.0
  SAY #58819 /* ~Дай нам повод. Пожалуйста.~ */
  IF ~~ THEN EXTERN ~BDULORI~ 2
END

IF ~~ THEN BEGIN 157 // from:
  SAY #47934 /* ~Я кое-что чувствую в тебе, солдат. Тьму, которая напоминает мне о моей собственной. Тебе нравится убивать, не так ли?~ */
  IF ~~ THEN EXTERN ~BDMORLIS~ 5
END

IF ~~ THEN BEGIN 158 // from:
  SAY #47936 /* ~Поддайся этому желанию. Не пытайся подавить свою истинную природу. Когда ты убьёшь своих врагов, ты услышишь зов в своей душе. Ответь, если не боишься.~ */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_morlis_skill","global",2)
~ EXTERN ~BDMORLIS~ 6
END

IF ~  Global("bd_dorn_reputation_warning","GLOBAL",1)
~ THEN BEGIN 159 // from:
  SAY #60663 /* ~Ты расстраиваешь меня, <CHARNAME>. Я думал, ты стремишься к силе. Но теперь я вижу, что ты жаждешь одобрения этих недостойных твоего внимания людишек.~ [BD60663] */
  IF ~~ THEN REPLY #60664 /* ~Не спеши сбрасывать со счетов простолюдинов.~ */ DO ~SetGlobal("bd_dorn_reputation_warning","GLOBAL",2)
~ GOTO 161
  IF ~~ THEN REPLY #60665 /* ~Мне жаль разочаровывать тебя, Дорн. Нет, погоди, не жаль. Ни капельки.~ */ DO ~SetGlobal("bd_dorn_reputation_warning","GLOBAL",2)
~ GOTO 160
  IF ~~ THEN REPLY #60666 /* ~Думаешь, это слабость, что другие видят во мне хорошее? Подумай ещё раз. Доверие других - важная вещь. Они никогда не понимают, что произойдёт до тех пор, пока не станет слишком поздно.~ */ DO ~SetGlobal("bd_dorn_reputation_warning","GLOBAL",2)
~ GOTO 162
  IF ~~ THEN REPLY #60667 /* ~Ты так говоришь, словно твоё одобрение что-то значит для меня.~ */ DO ~SetGlobal("bd_dorn_reputation_warning","GLOBAL",2)
~ GOTO 163
END

IF ~~ THEN BEGIN 160 // from: 159.1
  SAY #60668 /* ~Даю тебе слово, что это изменится, если ты продолжишь потворствовать простолюдинам. Они насекомые, которых надо давить ногами, и не больше. Не обманывай себя, пытаясь думать по-другому.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 161 // from: 159.0
  SAY #60669 /* ~Они насекомые, которых надо давить ногами, и не больше. Не обманывай себя, пытаясь думать по-другому.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 162 // from: 159.2
  SAY #60670 /* ~Я впечатлён. Ты хитрее, чем я думал. Но ты должен знать, что, открыв мне свои мысли, ты лишился всякой возможности добиться моего доверия. Я слежу за тобой, <CHARNAME>. А сейчас? Сейчас мне нравится то, что я вижу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 163 // from: 159.3
  SAY #60671 /* ~Лучше бы ты принял во внимание мои слова. Пренебрежёшь ими - и ты уже в опасности. Пренебрежёшь мной - и ты пожалеешь об этом.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 164 // from:
  SAY #62577 /* ~Я не слышал об этом замке.~ */
  IF ~~ THEN EXTERN ~BDJULANN~ 2
END
