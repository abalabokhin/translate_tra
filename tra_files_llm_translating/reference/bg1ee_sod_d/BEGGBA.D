// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BEGGBA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BEGGBA~

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 0 // from:
  SAY #8500 /* ~Прошу вас, миледи, если угодно. Не пожалуете монетку?~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8513 /* ~Возьми золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 9
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8512 /* ~Вот тебе золотой, вшивый бродяга!~ */ DO ~TakePartyGold(1)
~ GOTO 11
  IF ~~ THEN REPLY #8514 /* ~Прочь с дороги, бродяга!~ */ EXIT
END

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 1 // from:
  SAY #8501 /* ~Прошу вас, милорд, если угодно. Не пожалуете монетку?~ */
  IF ~~ THEN REPLY #8515 /* ~Заткнись, уличное отребье!~ */ EXIT
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8516 /* ~Вот тебе золотой, забирай его и убирайся моей с дороги. Вшивый попрошайка.~ */ DO ~TakePartyGold(1)
~ GOTO 10
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8517 /* ~Возьми золотой.~ */ DO ~TakePartyGold(1)
~ GOTO 8
END

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 2 // from:
  SAY #8502 /* ~Прошу прощения, высокородный господин, но я не ел уже три дня. Не пожалуете монетку?~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8519 /* ~Возьми золотой и используй его с толком.~ */ DO ~TakePartyGold(1)
~ GOTO 7
  IF ~~ THEN REPLY #8518 /* ~Найди работу!~ */ EXIT
END

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 3 // from:
  SAY #8503 /* ~Прошу прощения, высокородная госпожа, но я не ел уже три дня. Не пожалуете монетку?~ */
  IF ~  PartyGoldGT(0)
~ THEN REPLY #8520 /* ~Возьми монетку, бедняга.~ */ DO ~TakePartyGold(1)
~ GOTO 9
  IF ~~ THEN REPLY #8521 /* ~Извини, но мне нечего тебе дать.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8504 /* ~Не пожалуешь ли немного мелочи?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8505 /* ~Подайте, подайте на пропитание...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8506 /* ~Не пожалуешь ли монетку на удачу мужчине, которому не повезло?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0
  SAY #8507 /* ~Спасибо! Пусть удача улыбается вам.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 1.2
  SAY #8508 /* ~Вы святой, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0 3.0
  SAY #8509 /* ~Вы святая, миледи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1
  SAY #8510 /* ~Пусть боги будут к вам благосклонны.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 0.1
  SAY #8511 /* ~Вы так добры ко мне. Да благословят вас боги.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 12 // from:
  SAY #8522 /* ~Я вшивый уличный бродяга, а вы слишком хороши, чтобы я был вашим другом. Просто оставьте меня в покое.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #8940 /* ~Здесь у тебя нет друзей! Проваливай!~ */
  IF ~~ THEN EXIT
END
