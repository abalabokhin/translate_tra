// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSETHYL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSETHYL~

IF ~~ THEN BEGIN 0 // from:
  SAY #54972 /* ~Возможно, ТЫ умрёшь тихой, ужасной смертью от рук моих слуг. И любимого паука Яшны.~ */
  IF ~~ THEN GOTO 1
  IF ~  OR(2)
Race(Player1,ELF)
Race(Player1,HALF_ELF)
~ THEN GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54973 /* ~Убить кёрилна!~ */
  IF ~~ THEN DO ~ActionOverride("BDYASHNA",Enemy())
ActionOverride("BDKAG",Enemy())
ActionOverride("BDWISTAK",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #54974 /* ~В атаку! Убить дартири!~ */
  IF ~~ THEN DO ~ActionOverride("BDYASHNA",Enemy())
ActionOverride("BDKAG",Enemy())
ActionOverride("BDWISTAK",Enemy())
Enemy()
~ EXIT
END
