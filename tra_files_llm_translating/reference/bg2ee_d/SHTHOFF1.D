// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SHTHOFF1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SHTHOFF1~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #33289 /* ~We are ready, Ama.~ */
  IF ~~ THEN EXTERN ~SHTHASS1~ 20
END
