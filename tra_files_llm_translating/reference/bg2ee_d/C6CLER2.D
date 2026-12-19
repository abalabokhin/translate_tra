// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6CLER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6CLER2~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #53494 /* ~I am here from the temple of the Watcher, <CHARNAME>. We do a great service this day, protecting all of Athkatla from this evil cancer which grows in its breast!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #53535 /* ~What?! <CHARNAME> orders us attacked?! Let us leave this place if treachery is what we receive here!~ */
  IF ~~ THEN EXIT
END
