// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : REPMAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~REPMAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #11029 /* ~Slow down! Who are you, and what is going on here?~ */
  IF ~~ THEN REPLY #11030 /* ~I shall neither help nor free you.~ */ DO ~ReputationInc(-1)
~ EXIT
  IF ~~ THEN REPLY #11031 /* ~You must excuse me, ladies. I have no time to speak with you.~ */ DO ~ReputationInc(1)
~ EXIT
END
