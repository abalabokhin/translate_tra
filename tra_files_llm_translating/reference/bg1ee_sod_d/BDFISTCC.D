// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTCC.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTCC~

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #69842 /* ~Последствия твоих дел скоро тебя настигнут.~ [BD69842] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #69844 /* ~Убирайся отсюда, отродье Баала. В городе и без тебя достаточно проблем.~ [BD69844] */
  IF ~~ THEN EXIT
END
