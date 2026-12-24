// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BQUAYL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BQUAYL~

IF ~  InteractingWith("Tiax")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14475 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14476 /* ~Воистину ты сейчас выглядишь «великим». Даже, я бы сказал, величайшим кретином на свете.~ [QUAYL28] */
  IF ~~ THEN EXTERN ~BTIAX~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14477 /* ~Да ну?! Да в моем мизинце ума больше, чем в твоем мизинце! Не, не так... Погоди-ка.~ [QUAYL29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14478 /* ~Насилие — признак низкого интеллекта!~ [QUAYL30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14479 /* ~Не обращай внимания на то, что говорят другие. Твоя музыка не для слабоумных.~ [QUAYL31] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Tiax")
RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #14602 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 1
END

IF ~  InteractingWith("Tiax")
RandomNum(3,3)
~ THEN BEGIN 6 // from:
  SAY #14603 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 5
END

IF ~  InteractingWith("Tiax")
~ THEN BEGIN 7 // from:
  SAY #14604 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 2
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14621 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 8
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14622 /* ~Властелин мира, хм? Разве что избранный... рациональным путем.~ [QUAYL27] */
  IF ~~ THEN EXTERN ~BTIAX~ 3
END
