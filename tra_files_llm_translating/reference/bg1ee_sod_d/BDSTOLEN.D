// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSTOLEN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSTOLEN~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #69258 /* ~Вор!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()
~ EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #69259 /* ~Грязный вор, я тебе покажу!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()
~ EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #69260 /* ~Никому не позволю у меня красть!~ */
  IF ~~ THEN DO ~ReputationInc(-2)
Enemy()
~ EXIT
END
