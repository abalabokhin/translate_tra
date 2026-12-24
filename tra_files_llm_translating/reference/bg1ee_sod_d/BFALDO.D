// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BFALDO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BFALDO~

IF ~  InteractingWith("Jaheira")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14435 /* ~Ты глупа, Джахейра, если думаешь, что люди могут сосуществовать с природой и не разрушать ее.~ [FALDN27] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Jaheira")
RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #14436 /* ~Твоя жалость унижает наш орден.~ [FALDN28] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Jaheira")
RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #14437 /* ~Однажды, женщина, мы с тобой уладим все наши разногласия.~ [FALDN29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Jaheira")
~ THEN BEGIN 3 // from:
  SAY #14438 /* ~Джахейра, твой выбор партнера соответствует твоей слабой натуре.~ [FALDN30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14439 /* ~Пришло время избавить наше братство от твоего дурного влияния.~ [FALDN31] */
  IF ~~ THEN EXIT
END
