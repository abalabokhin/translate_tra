// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST5~

IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 0 // from:
  SAY #8279 /* ~Отвали! Я жду в гости одного джентльмена и не хочу, чтобы кто-нибудь его спугнул. Он такой... чувствительный.~ */
  IF ~~ THEN EXIT
END

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 1 // from:
  SAY #8280 /* ~М-м-м, привет. Почему бы тебе не вернуться позже, когда я буду посвободнее? Тогда и поговорим... о делах.~ */
  IF ~~ THEN EXIT
END

IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 2 // from:
  SAY #8281 /* ~О-о, привет, детка. Почему бы тебе не вернуться позже, когда я буду посвободнее? Тогда и поговорим... о делах. Я думала о том, чтобы расширить бизнес, охватить другие рынки услуг. А мы бы с тобой... м-м-м... всё это попробовали.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8282 /* ~Я же сказала, что занята! А теперь уходи!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8283 /* ~Могу лишь посоветовать тебе, быть поосторожнее со Слитом и Кристин, любовь моя. Они чокнутые.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9101 /* ~Только подойди ко мне еще раз, и я подам твои потроха на блюде!~ */
  IF ~~ THEN EXIT
END
