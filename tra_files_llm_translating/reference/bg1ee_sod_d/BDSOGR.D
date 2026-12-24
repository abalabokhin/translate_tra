// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSOGR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSOGR~

IF ~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #61515 /* ~Ступай прочь, <PRO_RACE>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #61516 /* ~Проваливай отсюда, <PRO_RACE>.~ */
  IF ~~ THEN EXIT
END
