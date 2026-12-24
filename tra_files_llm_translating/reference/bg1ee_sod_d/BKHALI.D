// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BKHALI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BKHALI~

IF ~~ THEN BEGIN 0 // from:
  SAY #14455 /* ~П-пожалуйста, Джахейра, не б-будь такой... такой... ох...~ [KHALD27] */
  IF ~~ THEN EXTERN ~BJAHEI~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14456 /* ~Да, именно!~ [KHALD28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14457 /* ~Да... нет, нет, нет, нет! Оставайся прекрасной. Вопреки самой себе.~ [KHALD29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Montaron")
RandomNum(2,1)
~ THEN BEGIN 3 // from:
  SAY #14458 /* ~Обычно в каждом оказывается что-то хорошее, но ты... меня тревожишь.~ [KHALD30] */
  IF ~~ THEN EXTERN ~BMONTA~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14459 /* ~Не думал я, что кто-то может быть н-н-настолько обделен д-добродетелью. Тебе однозначно нужна п-помощь.~ [KHALD31] */
  IF ~~ THEN EXTERN ~BXZAR~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14562 /* ~П-пожалуйста, Джахейра, не б-будь такой... такой... ох...~ [KHALD27] */
  IF ~~ THEN EXTERN ~BJAHEI~ 2
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14575 /* ~П-пожалуйста, Джахейра, не б-будь такой... такой... ох...~ [KHALD27] */
  IF ~~ THEN EXTERN ~BJAHEI~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14576 /* ~П-пожалуйста, Джахейра, не б-будь такой... такой... ох...~ [KHALD27] */
  IF ~~ THEN EXTERN ~BJAHEI~ 2
END

IF ~  InteractingWith("Xzar")
RandomNum(2,1)
~ THEN BEGIN 8 // from:
  SAY #14577 /* ~Обычно в каждом оказывается что-то хорошее, но ты... меня тревожишь.~ [KHALD30] */
  IF ~~ THEN EXTERN ~BXZAR~ 6
END

IF ~  InteractingWith("Xzar")
~ THEN BEGIN 9 // from:
  SAY #14578 /* ~Обычно в каждом оказывается что-то хорошее, но ты... меня тревожишь.~ [KHALD30] */
  IF ~~ THEN EXTERN ~BXZAR~ 7
END

IF ~  InteractingWith("Montaron")
~ THEN BEGIN 10 // from:
  SAY #14579 /* ~Обычно в каждом оказывается что-то хорошее, но ты... меня тревожишь.~ [KHALD30] */
  IF ~~ THEN EXTERN ~BMONTA~ 5
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14580 /* ~Не думал я, что кто-то может быть н-н-настолько обделен д-добродетелью. Тебе однозначно нужна п-помощь.~ [KHALD31] */
  IF ~~ THEN EXTERN ~BMONTA~ 4
END
