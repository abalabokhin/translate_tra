// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : DARRYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~DARRYL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10261 /* ~Привет.~ */
  IF ~~ THEN EXIT
END
