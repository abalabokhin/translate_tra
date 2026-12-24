// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HOUSG3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HOUSG3~

IF ~  OR(3)
StateCheck(Myself,STATE_CHARMED)
IsGabber("SKIE")
IfValidForPartyDialogue("SKIE")
~ THEN BEGIN 0 // from:
  SAY #7455 /* ~Я наемник. Мне платят не за ум, а за безопасность этого поместья.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #7445 /* ~Эй, ты! Что ты делаешь в поместье Энтара Сильвершилда?~ */
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7450 /* ~Я здесь, чтобы обсудить кое-какие дела с Энтаром Сильвершилдом. Мне пришлось проделать долгий путь из Вотердипа. А теперь, не мог бы ты позволить мне заняться своими делами?~ */ GOTO 5
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7451 /* ~Я здесь, чтобы обсудить кое-какие дела с Энтаром Сильвершилдом. Мне пришлось проделать долгий путь из Вотердипа. А теперь, не мог бы ты позволить мне заняться своими делами?~ */ GOTO 6
  IF ~~ THEN REPLY #7452 /* ~Я коллекционирую предметы искусства. Я здесь, чтобы забрать мраморные статуи, оплаченные еще неделю назад. И мне нужен кто-нибудь, чтобы помочь их вынести.~ */ GOTO 3
  IF ~~ THEN REPLY #7453 /* ~Я представляю Пламенный Кулак. Защищенность поместья Энтара вызывает некоторые сомнения. Я здесь, чтобы обеспечить его безопасность.~ */ GOTO 3
  IF ~~ THEN REPLY #7454 /* ~Я не знаю.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9260 /* ~Тебе здесь не место! Убирайся, или я вышвырну тебя отсюда!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2 1.3
  SAY #7448 /* ~Твоя ложь не поможет тебе, ворюга! Защищайся!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.4
  SAY #7449 /* ~Ты не знаешь?! Да ты явно не в себе, а значит, от тебя следует избавиться.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.0
  SAY #7446 /* ~Хорошо, проходи.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.1
  SAY #7447 /* ~Мы об этом ничего не слышали. Как по мне, то ты больше походишь на ворюгу, и обращаться с тобой я буду соответственно.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
