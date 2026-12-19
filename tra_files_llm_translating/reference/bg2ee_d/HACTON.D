// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HACTON.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HACTON~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #30446 /* ~Brigands in my home, is it? Bah, where are the guards?! GUARDS!~ */
  IF ~~ THEN DO ~SetGlobalTimer("ActonGuards","GLOBAL",5)
RunAwayFrom(LastTalkedToBy,5)~ EXIT
END
