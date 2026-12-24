// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL7.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL7~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7958 /* ~Что означает это вторжение? Я плачу немалые деньги за свое уединение, по какому праву ты его нарушаешь?!~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #7964 /* ~Приношу свои искренние извинения, сэр. Просто небольшая путаница с номерами комнат.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #7965 /* ~Приношу свои искренние извинения, сэр. Просто небольшая путаница с номерами комнат.~ */ GOTO 2
  IF ~~ THEN REPLY #7966 /* ~Платишь немалые деньги, значит? Насколько немалые и сколько еще ты держишь у себя в комнате?~ */ GOTO 3
  IF ~~ THEN REPLY #7967 /* ~Могу я поинтересоваться, какие дела привели тебя сюда?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7959 /* ~Убедись, что это не повторится. Оставь меня.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7960 /* ~Не сомневаюсь в этом, ведь ты, очевидно, не слишком «сложная» личность. Оставь меня и смотри, не возвращайся.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7961 /* ~Ты точно не в ладах со своей головой, если думаешь, что я стану на это отвечать! Если бы это произошло не в гостинице «Дружеская рука», я бы тебя на пару недель в колодки упек. Не хочу беспокоить персонал из-за такого банального дела, как жалкое воровство, так что разворачивайся и топай туда, откуда тебя принесло.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7962 /* ~Нет, конечно же, не можешь! Мои дела не касаются никого, кроме меня самого. Прочь из моей комнаты, пока я не вызвал стражу.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #7963 /* ~Я ведь уже просил оставить меня в покое. Делай, что говорю, иначе мы оба пожалеем о последствиях.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7968 /* ~Я мало что могу рассказать, большую часть времени я провожу в своей комнате, погруженный в книги.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #9135 /* ~Я не стану с тобой разговаривать после такого поступка!~ */
  IF ~~ THEN EXIT
END
