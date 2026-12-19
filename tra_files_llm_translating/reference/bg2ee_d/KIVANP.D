// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KIVANP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KIVANP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15812 /* ~Lord Ophal~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15813 /* ~Lord Ophal~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15844 /* ~Lady Ophal~ */
  IF ~~ THEN REPLY #15845 /* ~Lady Ophal~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #15846 /* ~Harrold~ */ DO ~~ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15847 /* ~Harrold~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #15848 /* ~Mrs. Harrold~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #16634 /* ~There should not be a problem with that, my lord. Thank you.~ */
  IF ~~ THEN DO ~~ EXIT
END
