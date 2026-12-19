// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARMAN02.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARMAN02~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #64229 /* ~You... you're one of them, aren't you? A B-b-bhaalspawn! Don't hurt me, please!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,180)
~ EXIT
END
