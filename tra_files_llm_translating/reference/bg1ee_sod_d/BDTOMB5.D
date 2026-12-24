// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTOMB5.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTOMB5~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #46014 /* ~Мы не можем! Он убил Саревока!~ */
  IF ~~ THEN EXTERN ~BDPORIOS~ 12
END

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #63953 /* ~Ты опоздал. Он уже исчез.~ [BD63953] */
  IF ~~ THEN REPLY #63954 /* ~О чём ты говоришь?~ */ GOTO 2
  IF ~~ THEN REPLY #63955 /* ~Кто исчез? Что ты там бормочешь?~ */ GOTO 2
  IF ~~ THEN REPLY #63956 /* ~Ты тратишь последние минуты жизни на болтовню. Я иду за тобой.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #63957 /* ~Ну Тимора с тобой. Если ты настолько глуп, чтобы встать на пути Корлаз, тебе потребуется вся удача, какая возможна.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPEAKER_THREAT","BD0120",2)
MoveToPointNoInterrupt([1305.705])
Face(E)
Enemy()
~ EXIT
END
