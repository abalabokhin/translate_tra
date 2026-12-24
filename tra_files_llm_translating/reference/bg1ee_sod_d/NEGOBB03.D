// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NEGOBB03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NEGOBB03~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #28161 /* ~Этот идиот опять позволил кому-то вломиться сюда! Разберитесь тут, пока Рогдок не узнал и не наказал нас всех!~ [NEH1] */
  IF ~~ THEN DO ~Shout(911)
Enemy()
~ EXIT
END
