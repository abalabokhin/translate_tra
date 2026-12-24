// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOBE8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOBE8~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8185 /* ~Ой! Я так напугалась из-за тебя. Я не привыкла видеть здесь незнакомых, ведь путешествовать сейчас слишком опасно. Пожалуйста, не задерживайся тут надолго. Дети с подозрением относятся к тем, кого не знают, а утихомирить их нелегко, особенно когда я одна. Если бы только мой муж не ушел работать на шахты в Нашкель...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8186 /* ~Кто ты, что можешь вот так запросто ворваться сюда? Путешествовать сейчас слишком опасно, и неудивительно, что в городе остались только такие отмороженные, как ты. Пожалуйста, уйди, пока дети не расстроились, увидев, как незнаком<MALEFEMALE> расхаживает по их дому. Они и так вряд ли заснут, боятся пропустить момент, когда придет их отец, если он вообще вернется домой. Мне бы их уверенность.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  True()
~ THEN BEGIN 2 // from:
  SAY #8187 /* ~Если ты немедленно не уйдешь, я позову кого-нибудь, кто «поможет» тебе это сделать.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8188 /* ~Мне нечего сказать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9060 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END
