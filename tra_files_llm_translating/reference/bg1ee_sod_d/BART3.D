// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15270 /* ~Я могу чем-нибудь помочь тебе?~ */
  IF ~~ THEN REPLY #15271 /* ~На данный момент ничем.~ */ EXIT
  IF ~~ THEN REPLY #15272 /* ~Не мог бы ты показать свой перечень услуг?~ */ DO ~StartStore("Inn3357",LastTalkedToBy(Myself))
~ EXIT
END
