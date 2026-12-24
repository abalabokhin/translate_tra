// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTCF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTCF~

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
~ THEN BEGIN 0 // from:
  SAY #69846 /* ~Ты уничтожил Железный Трон и Освободительный поход Каэлар. Думаю, благородное дитя - не большая плата за всё это.~ [BD69846] */
  IF ~~ THEN EXIT
END
