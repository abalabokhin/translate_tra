// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BAJANT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BAJANT~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  False()
~ THEN BEGIN 0 // from:
  SAY #14398 /* ~Твои действия противоречат всем законам Хелма!~ [AJANT27] */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  InParty([0.0.0.0.0.0.MASK_EVIL])
InParty("Xan")
See("Xan")
RandomNum(2,1)
~ THEN BEGIN 1 // from:
  SAY #14399 /* ~Есть лишь добро и зло. Подозреваю, что ты относишься к последнему.~ [AJANT28] */
  IF ~~ THEN EXTERN ~BXANNN~ 4
END

IF WEIGHT #2 ~  InParty([0.0.0.0.0.0.MASK_EVIL])
InParty("Xan")
See("Xan")
RandomNum(2,2)
~ THEN BEGIN 2 // from:
  SAY #14400 /* ~Зло нужно искоренять повсюду, даже среди соратников.~ [AJANT29] */
  IF ~~ THEN EXTERN ~BXANNN~ 3
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  InParty([0.0.0.0.0.0.MASK_EVIL])
~ THEN BEGIN 3 // from:
  SAY #14401 /* ~Тебя окружает омерзительный смрад зла.~ [AJANT30] */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  InParty([0.0.0.0.0.0.MASK_EVIL])
RandomNum(10,1)
~ THEN BEGIN 4 // from:
  SAY #14402 /* ~Я больше этого не потерплю. Приготовь оружие и защищайся!~ [AJANT31] */
  IF ~~ THEN DO ~Attack([0.0.0.0.0.0.MASK_EVIL])
~ EXIT
END
