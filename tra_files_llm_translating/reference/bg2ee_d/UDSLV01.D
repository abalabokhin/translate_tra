// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDSLV01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDSLV01~

IF ~Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 0 // from:
  SAY #52880 /* ~I... I am doing my work, mistress... as quickly as I can! Excuse me...~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,15)~ EXIT
END

IF ~Gender(LastTalkedToBy,MALE)~ THEN BEGIN 1 // from:
  SAY #52881 /* ~I cannot help you, male... I am only a slave. Please... leave me be...~ */
  IF ~~ THEN EXIT
END
