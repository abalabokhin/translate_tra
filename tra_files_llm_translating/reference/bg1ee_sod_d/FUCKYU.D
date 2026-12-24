// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FUCKYU.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FUCKYU~

IF ~~ THEN BEGIN 0 // from:
  SAY #1475 /* ~Если нужно, за небольшое денежное подношение мы можем исцелить недуг, что беспокоит тебя.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1476 /* ~Пусть Глиттерголд направляет тебя в твоих странствиях.~ */
  IF ~~ THEN EXIT
END
