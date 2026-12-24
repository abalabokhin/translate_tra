// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BSHART.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BSHART~

IF ~~ THEN BEGIN 0 // from:
  SAY #14485 /* ~Еще слово, Элдот, и я отрежу тебе язык.~ [SHART27] */
  IF ~~ THEN EXTERN ~BELDOT~ 8
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14486 /* ~Твоя дерзость доведет тебя до могилы, Элдот.~ [SHART28] */
  IF ~~ THEN EXTERN ~BELDOT~ 9
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14487 /* ~Элдот, ты бесполезный и ничтожный дегенерат, питающий иллюзии о мужском превосходстве.~ [SHART29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14488 /* ~Следи за языком, Элдот, или я прикончу тебя прямо здесь.~ [SHART30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14489 /* ~Я предупреждала тебя, Элдот! Сейчас ты у меня за всё ответишь.~ [SHART31] */
  IF ~~ THEN DO ~SetGlobal("Eldothfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14551 /* ~Еще слово, Элдот, и я отрежу тебе язык.~ [SHART27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14606 /* ~Твоя дерзость доведет тебя до могилы, Элдот.~ [SHART28] */
  IF ~~ THEN EXTERN ~BELDOT~ 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14607 /* ~Твоя дерзость доведет тебя до могилы, Элдот.~ [SHART28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14608 /* ~Твоя дерзость доведет тебя до могилы, Элдот.~ [SHART28] */
  IF ~~ THEN EXTERN ~BELDOT~ 12
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14609 /* ~Твоя дерзость доведет тебя до могилы, Элдот.~ [SHART28] */
  IF ~~ THEN EXTERN ~BELDOT~ 13
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14612 /* ~Элдот, ты бесполезный и ничтожный дегенерат, питающий иллюзии о мужском превосходстве.~ [SHART29] */
  IF ~~ THEN EXTERN ~BELDOT~ 14
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14613 /* ~Еще слово, Элдот, и я отрежу тебе язык.~ [SHART27] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Eldoth")
RandomNum(3,1)
~ THEN BEGIN 12 // from:
  SAY #16359 /* ~Иногда меня тошнит от запаха мужчин.~ [SHART24] */
  IF ~~ THEN EXTERN ~BELDOT~ 3
END

IF ~  InteractingWith("Eldoth")
RandomNum(3,2)
~ THEN BEGIN 13 // from:
  SAY #16360 /* ~Мужчины никогда не думают головой.~ [SHART26] */
  IF ~~ THEN EXTERN ~BELDOT~ 5
END

IF ~  InteractingWith("Eldoth")
RandomNum(3,3)
~ THEN BEGIN 14 // from:
  SAY #16361 /* ~Мужчины жалки.~ [SHART17] */
  IF ~~ THEN EXTERN ~BELDOT~ 6
END

IF ~  InteractingWith("Eldoth")
~ THEN BEGIN 15 // from:
  SAY #16362 /* ~Иногда меня тошнит от запаха мужчин.~ [SHART24] */
  IF ~~ THEN EXTERN ~BELDOT~ 7
END
