// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BTIAX.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BTIAX~

IF ~~ THEN BEGIN 0 // from:
  SAY #14495 /* ~Что даст тебе твоя ученость, когда Тиакс будет править? В лучшем случае, будешь топтать для него виноград!~ [TIAXX27] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14496 /* ~Ума тебе, конечно, не занимать, но никто не сравнится с Тиаксом в величии!~ [TIAXX28] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14497 /* ~Как ты смеешь смеяться надо мной, жирная задница?!~ [TIAXX29] */
  IF ~~ THEN EXTERN ~BQUAYL~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14498 /* ~Весь мир падет к ногам Тиакса!~ [TIAXX30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14499 /* ~Тиакс и его величие раздавят тебя как букашку, ты... ты... наглая БУКАШКА!~ [TIAXX31] */
  IF ~~ THEN DO ~SetGlobal("Tiaxfight","GLOBAL",1)
~ EXTERN ~BQUAYL~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14605 /* ~Ума тебе, конечно, не занимать, но никто не сравнится с Тиаксом в величии!~ [TIAXX28] */
  IF ~~ THEN EXTERN ~BQUAYL~ 1
END

IF ~  InteractingWith("Quayle")
RandomNum(6,1)
~ THEN BEGIN 6 // from:
  SAY #14619 /* ~Что даст тебе твоя ученость, когда Тиакс будет править? В лучшем случае, будешь топтать для него виноград!~ [TIAXX27] */
  IF ~~ THEN EXTERN ~BQUAYL~ 8
END

IF ~  InteractingWith("Quayle")
RandomNum(6,2)
~ THEN BEGIN 7 // from:
  SAY #14620 /* ~Что даст тебе твоя ученость, когда Тиакс будет править? В лучшем случае, будешь топтать для него виноград!~ [TIAXX27] */
  IF ~~ THEN EXTERN ~BQUAYL~ 9
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14623 /* ~Как ты смеешь смеяться надо мной, жирная задница?!~ [TIAXX29] */
  IF ~~ THEN EXIT
END

IF ~  InteractingWith("Quayle")
RandomNum(6,3)
~ THEN BEGIN 9 // from:
  SAY #14624 /* ~Весь мир падет к ногам Тиакса!~ [TIAXX30] */
  IF ~~ THEN EXTERN ~BQUAYL~ 2
END

IF ~  InteractingWith("Branwen")
RandomNum(2,1)
~ THEN BEGIN 10 // from:
  SAY #14625 /* ~Весь мир падет к ногам Тиакса!~ [TIAXX30] */
  IF ~~ THEN EXTERN ~BBRANW~ 3
END

IF ~  InteractingWith("Branwen")
RandomNum(2,2)
~ THEN BEGIN 11 // from:
  SAY #14626 /* ~Весь мир падет к ногам Тиакса!~ [TIAXX30] */
  IF ~~ THEN EXTERN ~BBRANW~ 4
END

IF ~  InteractingWith("Branwen")
~ THEN BEGIN 12 // from:
  SAY #14627 /* ~Весь мир падет к ногам Тиакса!~ [TIAXX30] */
  IF ~~ THEN EXTERN ~BBRANW~ 6
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14630 /* ~Как ты смеешь смеяться надо мной, жирная задница?!~ [TIAXX29] */
  IF ~~ THEN EXTERN ~BBRANW~ 2
END

IF ~  InteractingWith("Quayle")
RandomNum(6,4)
~ THEN BEGIN 14 // from:
  SAY #16369 /* ~Тиакс БУДЕТ править ВСЕМИ!~ [TIAXX21] */
  IF ~~ THEN EXTERN ~BQUAYL~ 0
END

IF ~  InteractingWith("Quayle")
RandomNum(6,5)
~ THEN BEGIN 15 // from:
  SAY #16370 /* ~Тиакс БУДЕТ править ВСЕМИ!~ [TIAXX21] */
  IF ~~ THEN EXTERN ~BQUAYL~ 5
END

IF ~  InteractingWith("Quayle")
RandomNum(6,6)
~ THEN BEGIN 16 // from:
  SAY #16371 /* ~Тиакс сделает это, но не успеешь оглянуться и... БАЦ! Он уже правит!~ [TIAXX25] */
  IF ~~ THEN EXTERN ~BQUAYL~ 6
END

IF ~  InteractingWith("Quayle")
~ THEN BEGIN 17 // from:
  SAY #16372 /* ~Тиакс сделает это, но не успеешь оглянуться и... БАЦ! Он уже правит!~ [TIAXX25] */
  IF ~~ THEN EXTERN ~BQUAYL~ 7
END
