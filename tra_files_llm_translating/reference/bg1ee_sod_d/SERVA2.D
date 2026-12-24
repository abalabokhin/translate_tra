// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SERVA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SERVA2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7420 /* ~Прошу прощения, но я не узнаю тебя. Энтар Сильвершилд не предупреждал, что сегодня кто-то придет. Надеюсь, с моей стороны будет не слишком грубо поинтересоваться, что ты здесь делаешь?~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #7431 /* ~Я здесь, чтобы обсудить кое-какие дела с Энтаром Сильвершилдом. Мне пришлось проделать долгий путь из Вотердипа. А теперь, не мог бы ты позволить мне заняться своими делами?~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #7432 /* ~Я здесь, чтобы обсудить кое-какие дела с Энтаром Сильвершилдом. Мне пришлось проделать долгий путь из Вотердипа. А теперь, не мог бы ты позволить мне заняться своими делами?~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7433 /* ~Я представляю Пламенный Кулак. Защищенность поместья Энтара вызывает некоторые сомнения. Я здесь, чтобы обеспечить его безопасность.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7434 /* ~Я представляю Пламенный Кулак. Защищенность поместья Энтара вызывает некоторые сомнения. Я здесь, чтобы обеспечить его безопасность.~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7435 /* ~На самом деле, мне особо нечего сказать. А теперь, пожалуйста, уйди с дороги!~ */ GOTO 5
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7436 /* ~На самом деле, мне особо нечего сказать. А теперь, пожалуйста, уйди с дороги!~ */ GOTO 6
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #7437 /* ~Я коллекционирую предметы искусства. Я здесь, чтобы забрать мраморные статуи, оплаченные еще неделю назад. И мне нужен кто-нибудь, чтобы помочь их вынести.~ */ GOTO 7
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #7438 /* ~Я коллекционирую предметы искусства. Я здесь, чтобы забрать мраморные статуи, оплаченные еще неделю назад. И мне нужен кто-нибудь, чтобы помочь их вынести.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7421 /* ~Да, конечно. Извиняюсь за беспокойство.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7422 /* ~Я не верю тебе. Я тебя никогда раньше не видел! СТРАЖА!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7423 /* ~Ты не выглядишь, как представите<SONDAUGHTER> Пламенного Кулака. Ох! Клянусь богами, ты, должно быть, разбойн<MANWOMAN>! НА ПОМОЩЬ!~ */
  IF ~~ THEN DO ~GlobalShout(99)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7424 /* ~Придется тебе поверить, должно быть, ты из тайной агентуры, раз на тебе нет никаких знаков отличия.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7425 /* ~Я тебя не пропущу! Ты наверняка бандюга! НА ПОМОЩЬ!~ */
  IF ~~ THEN DO ~GlobalShout(99)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7426 /* ~Извиняюсь. Прошу меня простить.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7427 /* ~Вот как! Я вытираю пыль с коллекции мрамора, принадлежащей моему господину, каждый день в течение уже трех лет. Не знаю, как я буду обходиться без этого.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #7428 /* ~Если это так, тогда скажи, как выглядит одна из статуй!~ */
  IF ~~ THEN REPLY #7439 /* ~Среди них есть статуя лошади.~ */ GOTO 9
  IF ~~ THEN REPLY #7440 /* ~Среди них есть статуя коровы.~ */ GOTO 9
  IF ~~ THEN REPLY #7441 /* ~Среди них есть статуя пегаса.~ */ GOTO 9
  IF ~~ THEN REPLY #7442 /* ~Среди них есть статуя воина.~ */ GOTO 10
  IF ~~ THEN REPLY #7443 /* ~Среди них есть статуя дракона.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2 8.4
  SAY #7429 /* ~Такой статуи нет! Ты лжешь! Ты, должно быть, бандюга! НА ПОМОЩЬ!~ */
  IF ~~ THEN DO ~GlobalShout(99)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.3
  SAY #7430 /* ~Хорошо, я тебе верю. Извиняюсь, что причинил столько беспокойства.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  OR(3)
StateCheck(Myself,STATE_CHARMED)
IfValidForPartyDialogue("SKIE")
IsGabber("SKIE")
~ THEN BEGIN 11 // from:
  SAY #7444 /* ~Я всего лишь скромный слуга, которому мало что известно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9087 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
