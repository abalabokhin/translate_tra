// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BCORAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BCORAN~

IF ~  InteractingWith("Safana")
RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #14414 /* ~Сафана, ты так обаятельна и остроумна.~ [CORAN27] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Safana")
RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #14415 /* ~Иногда, Сафана, меня влечет к тебе... несмотря на твои наглые и мелочные придирки.~ [CORAN28] */
  IF ~~ THEN EXTERN ~BSAFAN~ 0
END

IF ~  InteractingWith("Safana")
RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #14416 /* ~В последнее время все мои мысли лишь о тебе, Сафана. Это отвлекает меня от дел.~ [CORAN29] */
  IF ~~ THEN EXTERN ~BSAFAN~ 1
END

IF ~  InteractingWith("Safana")
RandomNum(8,4)
~ THEN BEGIN 3 // from:
  SAY #14417 /* ~Не будь ты такой распутной девицей... ты бы нравилась мне гораздо меньше.~ [CORAN30] */
  IF ~~ THEN EXTERN ~BSAFAN~ 2
END

IF ~  InteractingWith("Safana")
RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #14418 /* ~Признай, Сафана, иногда я тебе симпатичен!~ [CORAN31] */
  IF ~~ THEN EXTERN ~BSAFAN~ 4
END

IF ~  InteractingWith("Safana")
RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #14517 /* ~В последнее время все мои мысли лишь о тебе, Сафана. Это отвлекает меня от дел.~ [CORAN29] */
  IF ~~ THEN EXTERN ~BSAFAN~ 1
END

IF ~  InteractingWith("Safana")
RandomNum(8,7)
~ THEN BEGIN 6 // from:
  SAY #14518 /* ~Не будь ты такой распутной девицей... ты бы нравилась мне гораздо меньше.~ [CORAN30] */
  IF ~~ THEN EXTERN ~BSAFAN~ 3
END

IF ~  InteractingWith("Safana")
RandomNum(8,8)
~ THEN BEGIN 7 // from:
  SAY #14519 /* ~Признай, Сафана, иногда я тебе симпатичен!~ [CORAN31] */
  IF ~~ THEN EXTERN ~BSAFAN~ 3
END

IF ~  InteractingWith("Safana")
~ THEN BEGIN 8 // from:
  SAY #14520 /* ~Признай, Сафана, иногда я тебе симпатичен!~ [CORAN31] */
  IF ~~ THEN EXTERN ~BSAFAN~ 5
END
