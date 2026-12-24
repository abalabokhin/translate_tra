// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POGHM7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POGHM7~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #3419 /* ~Приветствую. Я координатор уровня. Могу ли я чем-нибудь помочь?~ */
  IF ~~ THEN REPLY #3421 /* ~Нет, мне не нужна твоя помощь.~ */ EXIT
  IF ~~ THEN REPLY #3483 /* ~Подскажи, где мне найти Тетторила?~ */ GOTO 1
  IF ~~ THEN REPLY #3485 /* ~Я хочу знать, где можно найти Улраунта?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3487 /* ~Тетторил очень занятой человек, и я не слежу за его распорядком. Извини.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #3491 /* ~Ты сможешь найти Улраунта в его покоях на шестом этаже. Но на твоем месте, я бы не стал его беспокоить, он не любит незваных гостей.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6365 /* ~Хочешь, я прочитаю тебе проповедь о мудрости Огмы, <BROTHERSISTER>? Нет? Что ж, может быть, в другой раз.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9107 /* ~Будет мудро с твоей стороны удалиться. Немедленно.~ */
  IF ~~ THEN EXIT
END
