// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MULTIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MULTIJ~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #20672 /* ~Значит, ты хочешь принять меня обратно?~ */
  IF ~~ THEN REPLY #20673 /* ~Да.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #20674 /* ~Нет.~ */ EXIT
END
