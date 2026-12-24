// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DORNP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DORNP~

IF ~  Global("DORNPARTY","GLOBAL",0)
ReputationLT(Player1,19)
~ THEN BEGIN 0 // from:
  SAY #28548 /* ~Рад встрече, <CHARNAME>. Мой клинок тут уже заскучал. Тебе он нужен?~ [DN4] */
  IF ~~ THEN REPLY #28549 /* ~Разумеется, я здесь как раз за тобой.~ */ DO ~ReputationInc(-2)
SetGlobal("DORNPARTY","GLOBAL",1)
EraseJournalEntry(30817)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #28550 /* ~Извини, Дорн, но сейчас я в тебе не нуждаюсь.~ */ GOTO 4
END

IF ~  Global("DORNPARTY","GLOBAL",1)
OR(2)
ReputationLT(Player1,19)
HappinessGT(Myself,-290)
~ THEN BEGIN 1 // from:
  SAY #30478 /* ~Хочешь, чтобы я ушел?~ [DNR131] */
  IF ~~ THEN REPLY #30479 /* ~Да. Убирайся отсюда.~ */ GOTO 2
  IF ~~ THEN REPLY #30480 /* ~Нет, не сейчас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #28392 /* ~Хм. Не спеши обзаводиться привычкой совершать подобные ошибки. Потом их будет еще больше. Если передумаешь, найдешь меня в гостинице «Дружеская рука».~ [DN29] */
  IF ~~ THEN DO ~ReputationInc(2)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
SetGlobal("DORNPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",1132,727,S)
~ JOURNAL #30817 /* ~Скатертью дорога
Я на некоторое время отстранил Дорна от наших совместных путешествий. Несмотря на свое недовольство, он высказал намерение вернуться в гостиницу «Дружеская рука». Возможно, если в будущем мне понадобятся его особые таланты, я смогу нанять его там.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #30482 /* ~Твоя неуверенность — признак слабости. Тебе надо быть решительнее. Показывать свою силу!~ [DNR133] */
  IF ~~ THEN REPLY #30483 /* ~Чтобы быть сильнее, я окружаю себя союзниками.~ */ DO ~JoinParty()
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
  IF ~~ THEN REPLY #30484 /* ~Это мне и хотелось услышать. Это была проверка, Дорн. Ты прошел ее.~ */ DO ~JoinParty()
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
  IF ~~ THEN REPLY #30485 /* ~Сила зачастую оказывается внушительнее, когда сокрыта. Не стоит недооценивать ни мою силу, ни мою хитрость.~ */ DO ~JoinParty()
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
~ EXIT
END

IF ~  Global("DORNPARTY","GLOBAL",0)
ReputationGT(Player1,18)
~ THEN BEGIN 4 // from: 0.1
  SAY #28551 /* ~Вскоре ты поймешь ошибочность своих действий. Проваливай.~ [DN6] */
  IF ~~ THEN EXIT
END

IF ~  OR(2)
ReputationGT(Player1,18)
HappinessLT(Myself,-290)
~ THEN BEGIN 5 // from:
  SAY #28392 /* ~Хм. Не спеши обзаводиться привычкой совершать подобные ошибки. Потом их будет еще больше. Если передумаешь, найдешь меня в гостинице «Дружеская рука».~ [DN29] */
  IF ~~ THEN DO ~ReputationInc(2)
ActionOverride("DORN",ChangeAIScript("DORN",OVERRIDE))
SetGlobal("DORNPARTY","GLOBAL",0)
EscapeAreaMove("AR2301",1132,727,S)
~ EXIT
END
