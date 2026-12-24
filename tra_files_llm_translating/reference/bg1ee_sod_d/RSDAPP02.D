// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RSDAPP02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RSDAPP02~

IF ~~ THEN BEGIN 0 // from:
  SAY #28885 /* ~Это не справедливо. Испытания были слишком сложными!~ [RSH104] */
  IF ~~ THEN EXTERN ~RSDMNK07~ 0
END
