// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDNOBL90.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDNOBL90~

IF ~~ THEN BEGIN 0 // from:
  SAY #69812 /* ~Виновен, я говорю! ВИНОВЕН!~ [BD69812] */
  IF ~~ THEN EXTERN ~BDBELT~ 20
  IF ~  Gender(Player1,FEMALE)
~ THEN EXTERN ~BDBELT~ 21
END
