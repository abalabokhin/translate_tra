// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDAPP01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDAPP01~

IF ~~ THEN BEGIN 0 // from:
  SAY #28884 /* ~Смилуйтесь, госпожа! Мы пришли только, чтобы служить Шар.~ [RSH102] */
  IF ~~ THEN EXTERN ~RSDMNK06~ 0
END
