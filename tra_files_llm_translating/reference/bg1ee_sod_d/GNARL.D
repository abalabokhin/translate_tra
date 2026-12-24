// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GNARL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GNARL~

IF ~  NumberOfTimesTalkedTo(0)
!Dead("Hairtooth")
~ THEN BEGIN 0 // from:
  SAY #683 /* ~Стоять! Твоя никуда не ходить! Это наш мост. Твоя платить за ходить по нему!~ [GNARL01] */
  IF ~~ THEN EXTERN ~HAIRTO~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #684 /* ~100 золота за все головы или терять головы! Отличная сделка!~ */
  IF ~  PartyGoldGT(99)
~ THEN REPLY #6982 /* ~Ладно, 100 золотых — это более разумно. Я заплачу и пойду своей дорогой.~ */ DO ~TakePartyGold(100)
~ GOTO 3
  IF ~~ THEN REPLY #6983 /* ~Всё равно многовато, мне кажется. Я лучше пойду в обход.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #685 /* ~Нет! Пусть платить еще 200 золота и быстро! Вдруг есть больше золота! Вдруг не из бедных!~ */
  IF ~~ THEN EXTERN ~HAIRTO~ 5
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #686 /* ~Твоя иметь умная голова, твоя остаться с головой!~ */
  IF ~~ THEN DO ~AddexperienceParty(250)
~ EXTERN ~HAIRTO~ 3
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #687 /* ~Твоя иметь глупая голова, твоя не будет скучать по ней!~ */
  IF ~~ THEN EXTERN ~HAIRTO~ 4
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #6987 /* ~Твоя слишком долго тут торчать. Теперь мы твоя убивать!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
