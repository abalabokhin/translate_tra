// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BMINSC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BMINSC~

IF ~~ THEN BEGIN 0 // from:
  SAY #14465 /* ~Как скажешь. Я поклялся удовлетворять все твои нужды.~ [MINSC27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14466 /* ~Куда Динахейр, туда и мой клинок.~ [MINSC28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14467 /* ~Только пальцем тронь ее, я тебе все щели кочергой выжгу!~ [MINSC29] */
  IF ~~ THEN EXTERN ~BDYNAH~ 4
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #14468 /* ~Держись подальше! Динахейр под моей защитой!~ [MINSC30] */
  IF ~~ THEN EXTERN ~BEDWIN~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14469 /* ~Играй, бард! Эта музыка по вкусу моему пушистому другу.~ [MINSC31] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14516 /* ~Я не обижаюсь на твои замечания. Ты просто не понимаешь, что связывает меня с Бу.~ [MINSC32] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14539 /* ~Только пальцем тронь ее, я тебе все щели кочергой выжгу!~ [MINSC29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Dynaheir")
RandomNum(2,1)
~ THEN BEGIN 7 // from:
  SAY #14599 /* ~Держись подальше! Динахейр под моей защитой!~ [MINSC30] */
  IF ~~ THEN EXTERN ~BDYNAH~ 1
END

IF ~  InteractingWith("Dynaheir")
~ THEN BEGIN 8 // from:
  SAY #14601 /* ~Держись подальше! Динахейр под моей защитой!~ [MINSC30] */
  IF ~~ THEN EXTERN ~BDYNAH~ 17
END
