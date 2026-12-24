// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGOLT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGOLT~

IF ~  Global("BD_SDD142_BEGIN","BD0040",0)
~ THEN BEGIN 0 // from:
  SAY #57569 /* ~Ты будешь и дальше двигаться, если знаешь, в чём твоя польза.~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57582 /* ~Хе-хе, это верно. Скажи, Ллуис!~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 5
END

IF ~~ THEN BEGIN 2 // from:
  SAY #57593 /* ~Мы надеялись, что ты это скажешь.~ */
  IF ~~ THEN EXTERN ~BDLLUIS~ 7
END
