// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DADROW11.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DADROW11~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #57357 /* ~Do not bother me. I must concentrate on the lessons of the overseer.~ */
  IF ~~ THEN EXIT
END
