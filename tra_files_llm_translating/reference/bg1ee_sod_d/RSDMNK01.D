// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK01~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #28905 /* ~Вот он, точно как Соррем и описывал. Раб ненавистной богини!~ [RSC101] */
  IF ~~ THEN EXTERN ~RSDMNK02~ 0
END
