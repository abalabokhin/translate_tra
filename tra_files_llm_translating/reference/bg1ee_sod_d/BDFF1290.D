// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1290.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1290~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #65619 /* ~Освободительному походу Каэлар настал конец!~ */
  IF ~~ THEN EXIT
END
