// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HACTONG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HACTONG~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #30447 /* ~You there! You are trespassing in the home of the Vice-Regent of Athkatla! You will remove yourself from this place immediately!~ */
  IF ~~ THEN DO ~SetGlobalTimer("ActonGuards","GLOBAL",15)~ EXIT
END
