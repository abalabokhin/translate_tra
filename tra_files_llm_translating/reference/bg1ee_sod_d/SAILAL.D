// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAILAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAILAL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19639 /* ~Эй, <GIRLBOY>, слышь, чего спрошу... Как называется рыба без глаз?~ */
  IF ~~ THEN REPLY #19640 /* ~Не знаю...~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19641 /* ~Рыбное филе! Ха-ха-ха, ты явно не шаришь в морском деле, если тебе никогда не доводилось такого видеть, <GIRLBOY>!~ */
  IF ~~ THEN EXIT
END
