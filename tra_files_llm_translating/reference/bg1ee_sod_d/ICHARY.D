// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : ICHARY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~ICHARY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18487 /* ~...здесь плоть... достаточно плоти, чтобы сделать меня... снова единым...~ */
  IF ~~ THEN REPLY #18488 /* ~Стой, дух, раскрой свою сущность!~ */ GOTO 1
  IF ~~ THEN REPLY #18489 /* ~Ты отведаешь этой плоти только через мой труп! Погоди-ка...~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18491 /* ~Я Ичарид... величайший из воинов. Я хочу жить и... снова попробовать крови. Твоя будет первой... за сто лет...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18492 /* ~... да, я... вкушу... твоей плоти и... оберну ей свои старые... кости...~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
