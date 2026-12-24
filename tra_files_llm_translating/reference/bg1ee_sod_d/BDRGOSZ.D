// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRGOSZ.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRGOSZ~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #47331 /* ~«Отрыжка» сказал что мы убьём их всех!~ [BD47331] */
  IF ~~ THEN REPLY #47332 /* ~Ты не в состоянии причинить нам вред, друг.~ */ EXTERN ~BDGARFOU~ 0
  IF ~~ THEN REPLY #47333 /* ~Что сказало убить их всех?~ */ EXTERN ~BDGARFOU~ 0
  IF ~~ THEN REPLY #47334 /* ~Попробуй, призрак. Я убью тебя во второй раз, возможно, в третий.~ */ EXTERN ~BDDMAKGR~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47338 /* ~ТЫ мёртв! Р'гос «Отрыжка» не мёртв!~ [BD47338] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 24
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47348 /* ~По словам «Отрыжки», личинка Грубдоублер должна умереть!~ [BD47348] */
  IF ~~ THEN REPLY #47349 /* ~Кажется, эти гоблины знают тебя, М'Кхиин.~ */ EXTERN ~BDGARFOU~ 3
  IF ~~ THEN REPLY #47350 /* ~«Отрыжка» лучше скажет, что убило «Отрыжку», или «Отрыжке» не понравится, что произойдёт с «Отрыжкой».~ */ EXTERN ~BDSOTDAR~ 3
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #47351 /* ~Отправь этих негодяев обратно, гоблин. Я больше не могу их терпеть.~ */ EXTERN ~BDMKHIIJ~ 26
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47353 /* ~«Отрыжка» никуда не собирается, пока не вцепиться своими когтями в горло вонючей дочурки!~ [BD47353] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221","GLOBAL",5)
Enemy()
Shout(1)
Wait(1)
StartCutSceneMode()
StartCutSceneEx("BDCUT223",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47366 /* ~Называешь «Отрыжку» слабым? Это делает «Отрыжку» безумным до крови!~ [BD47366] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 28
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47391 /* ~У «Отрыжки» нет друзей!~ [BD47391] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 5
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47393 /* ~«Отрыжка» не может умереть! «Отрыжка»... БЕССМЕРТНЫЙ.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 34
END

IF ~~ THEN BEGIN 7 // from:
  SAY #47397 /* ~ПОЧУВСТВУЙ «ОТРЫЖКУ»!~ [BD47397] */
  IF ~~ THEN DO ~Enemy()
Shout(1)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #47398 /* ~«Отрыжка» никуда не собирается... «Отрыжка» собирается разорвать вас на куски!~ [BD47398] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 35
END

IF ~~ THEN BEGIN 9 // from:
  SAY #47406 /* ~«Отрыжка» возьмёт твоё милосердие и засунет тебе её обратно в ноздрю!~ [BD47406] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD221","GLOBAL",5)
Enemy()
Shout(1)
AddJournalEntry(56508,INFO)
~ EXIT
END
