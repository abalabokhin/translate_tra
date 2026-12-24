// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDMNK03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDMNK03~

IF ~~ THEN BEGIN 0 // from:
  SAY #28907 /* ~Убьем же монаха Солнечной Души и всех, кто с ним!~ [RSC103] */
  IF ~~ THEN EXTERN ~RASAADJ~ 0
END
