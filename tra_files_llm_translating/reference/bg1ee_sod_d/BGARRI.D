// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BGARRI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BGARRI~

IF ~  InteractingWith("Skie")
~ THEN BEGIN 0 // from:
  SAY #14440 /* ~Быть может, тебе стоит послушать мою музыку, Ски. Она совсем не похожа ту, что играет Элдот и звучит приятнее.~ [GARRK27] */
  IF ~~ THEN EXTERN ~BSKIE~ 3
END

IF ~  InteractingWith("Skie")
InParty("Eldoth")
See("Eldoth")
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #14441 /* ~Почему ты с Элдотом, Ски? Ты не видишь, что он только использует тебя?~ [GARRK28] */
  IF ~~ THEN EXTERN ~BSKIE~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14442 /* ~Не говори так со Ски, Элдот. Она заслуживает большего.~ [GARRK29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14443 /* ~Моя музыка лучше твоей, Элдот, ведь я обучался ей в колледже Бердуска.~ [GARRK30] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Skie")
InParty("Minsc")
See("Minsc")
~ THEN BEGIN 4 // from:
  SAY #14444 /* ~Красивая девушка — вечная отрада для глаз.~ [GARRK31] */
  IF ~~ THEN EXTERN ~BSKIE~ 6
END

IF ~  InteractingWith("Skie")
InParty("Eldoth")
See("Eldoth")
RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #14552 /* ~Быть может, тебе стоит послушать мою музыку, Ски. Она совсем не похожа ту, что играет Элдот и звучит приятнее.~ [GARRK27] */
  IF ~~ THEN EXTERN ~BSKIE~ 5
END

IF ~  InteractingWith("Skie")
InParty("Eldoth")
See("Eldoth")
RandomNum(3,3)
~ THEN BEGIN 6 // from:
  SAY #14553 /* ~Красивая девушка — вечная отрада для глаз.~ [GARRK31] */
  IF ~~ THEN EXTERN ~BSKIE~ 7
END

IF ~  InteractingWith("Skie")
InParty("Eldoth")
See("Eldoth")
~ THEN BEGIN 7 // from:
  SAY #14554 /* ~Красивая девушка — вечная отрада для глаз.~ [GARRK31] */
  IF ~~ THEN EXTERN ~BSKIE~ 8
END
