// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCOMM90.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCOMM90~

IF ~~ THEN BEGIN 0 // from:
  SAY #69764 /* ~Дитя убийцы! Зло отравляет твою кровь!~ */
  IF ~~ THEN EXTERN ~BDBELT~ 5
  IF ~  Global("bd_not_hero","global",1)
~ THEN EXTERN ~BDBELT~ 3
  IF ~  Global("bd_not_hero","global",1)
Gender(Player1,FEMALE)
~ THEN EXTERN ~BDBELT~ 4
END
