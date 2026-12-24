// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MONKTB14.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MONKTB14~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31118 /* ~Для того чтобы персонаж смог подняться или спуститься по лестнице, нужно нажать на ее верхнюю часть.~ */
  IF ~~ THEN EXIT
END
