// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BKAGAI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BKAGAI~

IF ~~ THEN BEGIN 0 // from:
  SAY #14450 /* ~Ты самый тупой дворф, какого я когда-либо встречал! Ты позоришь весь наш род!~ [KAGAN27] */
  IF ~~ THEN EXTERN ~BYESLI~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14451 /* ~Йеслик, с твоих дурацких шахт начались все беды.~ [KAGAN28] */
  IF ~~ THEN EXTERN ~BYESLI~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #14452 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #14453 /* ~Ты дебил, Йеслик! Еще раз доведешь меня, и я тебе башку оторву.~ [KAGAN30] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14454 /* ~Ты, вшивое подобие дворфа, я сейчас тебе еще одну дырку в заднице сделаю.~ [KAGAN31] */
  IF ~~ THEN DO ~SetGlobal("Yeslickfight","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14565 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #14566 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #14567 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #14568 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #14569 /* ~Ты самый тупой дворф, какого я когда-либо встречал! Ты позоришь весь наш род!~ [KAGAN27] */
  IF ~~ THEN EXTERN ~BYESLI~ 7
END

IF ~~ THEN BEGIN 10 // from:
  SAY #14570 /* ~Ты самый тупой дворф, какого я когда-либо встречал! Ты позоришь весь наш род!~ [KAGAN27] */
  IF ~~ THEN EXTERN ~BYESLI~ 8
END

IF ~~ THEN BEGIN 11 // from:
  SAY #14396 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #14397 /* ~Йеслик, заткни свою поганую пасть и убирайся с глаз моих.~ [KAGAN29] */
  IF ~~ THEN EXTERN ~BYESLI~ 11
END

IF ~~ THEN BEGIN 13 // from:
  SAY #14634 /* ~Ты дебил, Йеслик! Еще раз доведешь меня, и я тебе башку оторву.~ [KAGAN30] */
  IF ~~ THEN EXTERN ~BYESLI~ 7
END

IF ~~ THEN BEGIN 14 // from:
  SAY #14636 /* ~Йеслик, с твоих дурацких шахт начались все беды.~ [KAGAN28] */
  IF ~~ THEN EXTERN ~BYESLI~ 14
END

IF ~~ THEN BEGIN 15 // from:
  SAY #14637 /* ~Йеслик, с твоих дурацких шахт начались все беды.~ [KAGAN28] */
  IF ~~ THEN EXTERN ~BYESLI~ 15
END

IF ~~ THEN BEGIN 16 // from:
  SAY #14640 /* ~Ты самый тупой дворф, какого я когда-либо встречал! Ты позоришь весь наш род!~ [KAGAN27] */
  IF ~~ THEN EXTERN ~BYESLI~ 16
END
