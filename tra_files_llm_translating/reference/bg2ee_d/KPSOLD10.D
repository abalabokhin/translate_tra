// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KPSOLD10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KPSOLD10~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49223 /* ~*cough*... there are... too many... Go back!~ */
  IF ~~ THEN DO ~Kill(Myself)~ EXIT
END
