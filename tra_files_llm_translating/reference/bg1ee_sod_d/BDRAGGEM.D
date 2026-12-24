// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRAGGEM.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRAGGEM~

IF ~~ THEN BEGIN 0 // from:
  SAY #51643 /* ~Все, кто хочет пройти вперёд, должны заплатить пошлину.~ */
  IF ~~ THEN EXTERN ~BDBATTUK~ 3
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDSICKLY~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51643 /* ~Все, кто хочет пройти вперёд, должны заплатить пошлину.~ */
  IF ~~ THEN EXTERN ~BDBATTUK~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51661 /* ~Они не хотят драться, они должны платить.~ */
  IF ~~ THEN REPLY #51662 /* ~Платить?~ */ EXTERN ~BDSICKLY~ 3
  IF ~  CheckStatGT(LastTalkedToBy,13,STR)
~ THEN REPLY #51663 /* ~Осторожно, хобгоблин. Не хотеть драться - это не то же самое, что не желать драться.~ */ EXTERN ~BDBATTUK~ 4
  IF ~  !CheckStatGT(LastTalkedToBy,13,STR)
~ THEN REPLY #51663 /* ~Осторожно, хобгоблин. Не хотеть драться - это не то же самое, что не желать драться.~ */ EXTERN ~BDSICKLY~ 3
  IF ~  CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #51664 /* ~Платить тебе? Я так не считаю. Максимум, что ты получишь от меня, так это быструю смерть. Отойди в сторону или пострадаешь от последствий.~ */ EXTERN ~BDBATTUK~ 4
  IF ~  !CheckStatGT(LastTalkedToBy,14,STR)
~ THEN REPLY #51664 /* ~Платить тебе? Я так не считаю. Максимум, что ты получишь от меня, так это быструю смерть. Отойди в сторону или пострадаешь от последствий.~ */ EXTERN ~BDBATTUK~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #51689 /* ~Твои змеиные слова не дадут тебе пройти мимо нас, <PRO_RACE>. Ты платишь пошлину, золотом или своей жизнью.~ */
  IF ~~ THEN EXTERN ~BDSICKLY~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #51691 /* ~Замолчи, Сикли! Старшие будут говорить. Не обращай внимания на мальчика. Пошлина 50 золотых с головы.~ */
  IF ~  NumInParty(1)
PartyGoldGT(49)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(50)
~ EXTERN ~BDBATTUK~ 8
  IF ~  NumInParty(2)
PartyGoldGT(99)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(100)
~ EXTERN ~BDBATTUK~ 8
  IF ~  NumInParty(3)
PartyGoldGT(149)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(150)
~ EXTERN ~BDBATTUK~ 8
  IF ~  NumInParty(4)
PartyGoldGT(199)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(200)
~ EXTERN ~BDBATTUK~ 8
  IF ~  NumInParty(5)
PartyGoldGT(249)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(250)
~ EXTERN ~BDBATTUK~ 8
  IF ~  NumInParty(6)
PartyGoldGT(299)
~ THEN REPLY #51692 /* ~По рукам.~ */ DO ~TakePartyGold(300)
~ EXTERN ~BDBATTUK~ 8
  IF ~~ THEN REPLY #51693 /* ~Я считаю, это тяжкое бремя.~ */ EXTERN ~BDBATTUK~ 9
  IF ~~ THEN REPLY #51694 /* ~Я не буду платить за это. Полагаю, я вернусь туда, откуда пришёл.~ */ EXTERN ~BDBATTUK~ 2
  IF ~  OR(2)
Race(LastTalkedToBy,HALFORC)
CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51695 /* ~У меня есть встречное предложение: дай мне 50 золотых, и я оставлю тебе ТВОЮ голову.~ */ EXTERN ~BDBATTUK~ 10
  IF ~  !Race(LastTalkedToBy,HALFORC)
!CheckStatGT(LastTalkedToBy,17,STR)
~ THEN REPLY #51695 /* ~У меня есть встречное предложение: дай мне 50 золотых, и я оставлю тебе ТВОЮ голову.~ */ EXTERN ~BDBATTUK~ 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #51712 /* ~Так и есть. Мы этого не допустим. Освободите эту женщину, <PRO_RACE> или поплатитесь.~ */
  IF ~~ THEN REPLY #51713 /* ~М'Кхиин не моя заложница - она свободна делать всё, что захочет. Я сомневаюсь, что она добровольно пойдёт с вами.~ */ EXTERN ~BDSICKLY~ 4
  IF ~~ THEN REPLY #51714 /* ~Давай поговорим о цене. Сколько будет стоить для нас, чтобы пройти здесь без кого-либо насилия?~ */ EXTERN ~BDBATTUK~ 15
  IF ~~ THEN REPLY #51718 /* ~Назад или КТО-ТО поплатится.~ */ EXTERN ~BDBATTUK~ 17
END

IF ~~ THEN BEGIN 6 // from:
  SAY #51721 /* ~Гоблины должны быть с гоблинами.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 127
  IF ~  IsValidForPartyDialogue("CORWIN")
~ THEN EXTERN ~BDCORWIJ~ 309
END

IF ~~ THEN BEGIN 7 // from:
  SAY #51741 /* ~Придержи свой болтающийся язык или выдерну его!~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 128
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 126
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51751 /* ~Хватит разговоров! Убейте <PRO_RACE>! Убейте <PRO_HISHER>!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",4)
SetGlobal("BDSDD251_TALK","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #51754 /* ~Кто сказал, что ты вообще что-нибудь решаешь? Придержи свой болтающийся язык, или я выдерну его!~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 128
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BDRASAAJ~ 126
END

IF ~~ THEN BEGIN 10 // from:
  SAY #56433 /* ~Прояви хоть какую-то твёрдость, Баттукс! Ты просишь пощады у ноющего дитя!~ */
  IF ~~ THEN EXTERN ~BDSICKLY~ 5
END

IF ~~ THEN BEGIN 11 // from:
  SAY #56439 /* ~Заткнись, Баттукс. Я говорящий с призраками! Я объединяю души!~ */
  IF ~~ THEN EXTERN ~BDSICKLY~ 6
END

IF ~~ THEN BEGIN 12 // from:
  SAY #56449 /* ~Баттукс! Ты лидер. Ты не можешь позволить этой, этой... лукочистке занять твоё место!~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 134
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56453 /* ~Ты слышишь? Она думает, что она лучше, чем её подобные! Покажи ей и её друзьям, кто тут лучшие!~ */
  IF ~  PartyGoldGT(99)
CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #56454 /* ~Я бы предпочёл не убивать вас ради М'Кхиин. Примите ли вы 100 золотых в знак моего уважения и отпустите нас?~ */ EXTERN ~BDBATTUK~ 21
  IF ~  PartyGoldGT(99)
!CheckStatGT(LastTalkedToBy,12,CHR)
~ THEN REPLY #56454 /* ~Я бы предпочёл не убивать вас ради М'Кхиин. Примите ли вы 100 золотых в знак моего уважения и отпустите нас?~ */ EXTERN ~BDBATTUK~ 23
  IF ~~ THEN REPLY #56455 /* ~Если я просто соглашусь, что вы здесь лучшие, это избавит меня от сражения?~ */ GOTO 14
  IF ~~ THEN REPLY #56456 /* ~Это не займёт много времени. Заключите мир с Магублиетом или каким-либо другим дворянским богом, которому вы поклоняетесь, гоблин.~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 13.2
  SAY #56457 /* ~<PRO_RACE> боится нас! Убейте <PRO_HIMHER>! Сокрушите их кости и искупайтесь в их крови!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",4)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 13.3
  SAY #56458 /* ~Убейте их! Сокрушите их кости и искупайтесь в их крови!~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDD251","GLOBAL",4)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #56459 /* ~Гнусная змеюга называет нас детьми! Они должны умереть.~ */
  IF ~~ THEN EXTERN ~BDSICKLY~ 7
END
