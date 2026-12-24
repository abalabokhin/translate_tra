// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NHUNTD.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NHUNTD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #31099 /* ~Пусть они и называют себя друидами, но они ничем не лучше диких животных.~ */
  IF ~~ THEN EXIT
END
