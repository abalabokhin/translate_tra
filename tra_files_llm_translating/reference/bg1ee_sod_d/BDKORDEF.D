// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKORDEF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKORDEF~

IF ~  GlobalLT("bd_plot","global",20)
~ THEN BEGIN 0 // from:
  SAY #46081 /* ~Госпожа! На нас напали!! Это он!~ */
  IF ~~ THEN DO ~SetGlobal("bd_plot","global",20)
~ EXIT
  IF ~  !Dead("bdkorlas")
~ THEN DO ~SetGlobal("bd_plot","global",20)
~ EXTERN ~BDKORLAS~ 1
END
