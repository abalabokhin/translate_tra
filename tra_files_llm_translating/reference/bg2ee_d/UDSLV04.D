// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSLV04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSLV04~

IF ~RandomNum(2,1)~ THEN BEGIN 0 // from:
  SAY #52890 /* ~*growl* *snap* I go! I work! I work! *snap*~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,10)~ EXIT
END

IF ~RandomNum(2,2)~ THEN BEGIN 1 // from:
  SAY #52891 /* ~*snap* No beat! Me slave! Work hard! *growl* *snap*~ */
  IF ~~ THEN EXIT
END
