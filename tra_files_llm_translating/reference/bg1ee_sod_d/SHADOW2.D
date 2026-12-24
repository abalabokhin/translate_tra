// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHADOW2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHADOW2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16966 /* ~Эй, <GIRLBOY>. Похоже, тебя послал Хусам. Что ж, тебе лучше поторопиться, некогда тут бездельничать. Следуй за мной, я покажу тебе вход во дворец.~ */
  IF ~~ THEN DO ~MoveToPoint([593.1777])
~ EXIT
END
