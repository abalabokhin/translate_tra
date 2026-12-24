// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDYNAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDYNAH~

IF ~  InteractingWith("Minsc")
~ THEN BEGIN 0 // from:
  SAY #14419 /* ~Фу... Тебе обязательно держать этого грызуна так близко? Наверняка он грязный.~ [DYNAH27] */
  IF ~~ THEN EXTERN ~BMINSC~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14420 /* ~Спокойно, Минск! Умерь свою заботу.~ [DYNAH28] */
  IF ~~ THEN EXTERN ~BMINSC~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14421 /* ~Зло по твоему суждению? Возможно. Однако многие достойные личности так не считают.~ [DYNAH29] */
  IF ~~ THEN EXTERN ~BMINSC~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14422 /* ~Защищать меня — это лишь любезность, а не необходимость. Моя сила не уступает твоей!~ [DYNAH30] */
  IF ~~ THEN EXTERN ~BEDWIN~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14423 /* ~Ты больше не усомнишься в моих возможностях, когда я подарю твою голову старейшей из отлор!~ [DYNAH31] */
  IF ~~ THEN DO ~SetGlobal("Edwinfight","GLOBAL",1)
~ EXIT
END

IF ~  InteractingWith("Edwin")
InParty("Minsc")
See("Minsc")
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #14425 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 0
END

IF ~  InteractingWith("Edwin")
!InParty("Minsc")
~ THEN BEGIN 6 // from:
  SAY #14522 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 5
END

IF ~  InteractingWith("Edwin")
RandomNum(2,1)
~ THEN BEGIN 7 // from:
  SAY #14523 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14527 /* ~Зло по твоему суждению? Возможно. Однако многие достойные личности так не считают.~ [DYNAH29] */
  IF ~~ THEN EXTERN ~BEDWIN~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14528 /* ~Защищать меня — это лишь любезность, а не необходимость. Моя сила не уступает твоей!~ [DYNAH30] */
  IF ~~ THEN EXTERN ~BEDWIN~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14529 /* ~Ты больше не усомнишься в моих возможностях, когда я подарю твою голову старейшей из отлор!~ [DYNAH31] */
  IF ~~ THEN DO ~SetGlobal("Edwinfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14531 /* ~Зло по твоему суждению? Возможно. Однако многие достойные личности так не считают.~ [DYNAH29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Edwin")
~ THEN BEGIN 12 // from:
  SAY #14532 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 9
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14534 /* ~Зло по твоему суждению? Возможно. Однако многие достойные личности так не считают.~ [DYNAH29] */
  IF ~~ THEN EXTERN ~BEDWIN~ 10
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14536 /* ~Защищать меня — это лишь любезность, а не необходимость. Моя сила не уступает твоей!~ [DYNAH30] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Edwin")
InParty("Minsc")
See("Minsc")
~ THEN BEGIN 15 // from:
  SAY #14537 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 11
END

IF ~  InteractingWith("Edwin")
InParty("Alora")
See("Alora")
~ THEN BEGIN 16 // from:
  SAY #14540 /* ~Мне следует приглядывать за Эдвином. От таких, как он, только и ждать предательства.~ [DYNAH36] */
  IF ~~ THEN EXTERN ~BEDWIN~ 12
END

IF ~~ THEN BEGIN 17 // from:
  SAY #14600 /* ~Спокойно, Минск! Умерь свою заботу.~ [DYNAH28] */
  IF ~~ THEN EXTERN ~BMINSC~ 1
END
