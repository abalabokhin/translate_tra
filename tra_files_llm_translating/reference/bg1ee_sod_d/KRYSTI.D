// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KRYSTI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KRYSTI~

IF ~~ THEN BEGIN 0 // from:
  SAY #17034 /* ~Не знаю, Слит. Выглядит очень грозно... Ой, я ошиблась, перепутала кое с кем еще.~ */
  IF ~~ THEN EXTERN ~SLYTHE~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #17036 /* ~Слит, малыш, говори всё как есть, радость моя...~ */
  IF ~~ THEN EXTERN ~SLYTHE~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #17038 /* ~М-м-м, люблю тебя за твой ум, Слит.~ */
  IF ~~ THEN DO ~ActionOverride("Slythe",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #17320 /* ~Один готов, двое осталось. Бедные герцоги... Может, было бы лучше, если б они все вместе умерли?~ */
  IF ~~ THEN EXTERN ~SLYTHE~ 2
END
