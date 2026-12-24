// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTEX.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTEX~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66872 /* ~Мы готовы идти с тобой!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66873 /* ~Как далеко Замок Драконьего Копья? Я ненавижу спать на земле.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66874 /* ~Я хотел бы, чтобы мы просто телепортировали всю армию вместо того, чтобы ходить, как обычные люди.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66875 /* ~Во имяя славы и города! Мы положим конец этому Освободительному походу!~ */
  IF ~~ THEN EXIT
END
