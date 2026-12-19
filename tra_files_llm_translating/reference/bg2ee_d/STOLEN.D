// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STOLEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STOLEN~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #58585 /* ~Thief!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()~ EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #58586 /* ~Dirty thief, I'll show you!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()~ EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #58587 /* ~No one steals from me!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()~ EXIT
END
