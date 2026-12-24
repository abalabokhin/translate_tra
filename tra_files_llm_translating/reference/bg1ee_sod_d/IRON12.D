// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON12.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON12~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7588 /* ~Эй, никому не разрешается находиться здесь. Сообщи, по какому ты делу, пока я не надрал тебе задницу.~ */
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7594 /* ~Не надо так волноваться! Я лишь собираюсь проверить некоторые товары, купленные мной у Железного Трона.~ */ GOTO 1
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7595 /* ~Не надо так волноваться! Я лишь собираюсь проверить некоторые товары, купленные мной у Железного Трона.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7596 /* ~Я из новобранцев. Мне сказали осмотреться тут, так что я как раз этим и занимаюсь.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7597 /* ~Я из новобранцев. Мне сказали осмотреться тут, так что я как раз этим и занимаюсь.~ */ GOTO 4
  IF ~~ THEN REPLY #7598 /* ~Отведай стали, подонок!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7589 /* ~Меня об этом не предупреждали, так что думаю, ты лжешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7590 /* ~Ладно, тогда продолжай заниматься своими делами.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7591 /* ~Лживая мразь! Нет у нас никаких новобранцев.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7592 /* ~Ну, даже если это и правда, тебе всё равно не полагается находиться в подвале. Убирайся отсюда.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7599 /* ~Эй, <GIRLBOY>, можешь находиться здесь, сколько захочешь. У нас тут всё не слишком строго с тех пор, как двое из боссов уехали.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9222 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
