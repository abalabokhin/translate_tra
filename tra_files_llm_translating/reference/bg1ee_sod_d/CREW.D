// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CREW.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CREW~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #22195 /* ~Эй, <GIRLBOY>. Плохая примета, когда посторонние бродят среди экипажа корабля до отплытия. Надеюсь, у тебя есть разрешение капитана?~ */
  IF ~~ THEN EXIT
END
