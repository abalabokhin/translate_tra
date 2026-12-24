// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1697.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1697~

IF ~  AreaCheck("bd0035")
~ THEN BEGIN 0 // from:
  SAY #70366 /* ~Мы не можем позволить вам сделать это, мой лорд.~ [BD70366] */
  IF ~~ THEN EXTERN ~BDENTAR~ 0
END
