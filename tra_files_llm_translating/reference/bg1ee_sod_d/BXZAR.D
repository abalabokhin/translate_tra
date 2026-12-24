// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BXZAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BXZAR~

IF ~  InteractingWith("Montaron")
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #14505 /* ~Расскажи нам историю, Монти. Что-нибудь про медведей и золото.~ [XZARR27] */
  IF ~~ THEN EXTERN ~BMONTA~ 0
END

IF ~  InteractingWith("Montaron")
RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #14506 /* ~Ха-ха, Монтарон! Отличная драка, приятель!~ [XZARR28] */
  IF ~~ THEN EXTERN ~BMONTA~ 1
END

IF ~  InteractingWith("Montaron")
~ THEN BEGIN 2 // from:
  SAY #14507 /* ~Ох, ну же, Монтарон, взбодрись. Почему ты всегда такой угрюмый?~ [XZARR29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14508 /* ~К чему нам чужие заботы? Давай займемся своими делами.~ [XZARR30] */
  IF ~~ THEN EXTERN ~BJAHEI~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14509 /* ~Мне открывается твоя истинная натура. Другого я и не ожидал — только Арфисты бывают такими отвратительно праведными.~ [XZARR31] */
  IF ~~ THEN DO ~SetGlobal("Xzarfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14564 /* ~К чему нам чужие заботы? Давай займемся своими делами.~ [XZARR30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14582 /* ~К чему нам чужие заботы? Давай займемся своими делами.~ [XZARR30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14583 /* ~К чему нам чужие заботы? Давай займемся своими делами.~ [XZARR30] */
  IF ~~ THEN EXTERN ~BKHALI~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14391 /* ~Ох, ну же, Монтарон, взбодрись. Почему ты всегда такой угрюмый?~ [XZARR29] */
  IF ~~ THEN EXTERN ~BMONTA~ 2
END
