// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTBE5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTBE5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8094 /* ~Хм-м? Да? Тебе что-нибудь нужно?~ */
  IF ~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN REPLY #8101 /* ~Кто вы будете, сэр?~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN REPLY #8102 /* ~Кто вы будете, сэр?~ */ GOTO 2
  IF ~~ THEN REPLY #8103 /* ~Мне не нужно ничего, что мог бы дать такой простолюдин, как ты.~ */ GOTO 3
  IF ~~ THEN REPLY #8104 /* ~Ты не запираешь двери? Прямо как эти глупые полурослики.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #8095 /* ~Я «буду» Борландом из Берегоста. Моя дверь всегда открыта для всех, кто нуждается в убежище. Постарайся не злоупотреблять моим доверием и сможешь приходить и уходить, когда захочешь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #8096 /* ~Я Борланд из Берегоста. Не знаю, почему для тебя это так важно. Такую информацию можно легко выведать у любого встречного на улице, и вряд ли ради этого стоило врываться в мой дом. Пожалуйста, уходи и избавь меня от необходимости испытывать к тебе неприязнь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #8097 /* ~В самом деле? Если это действительно так, тогда ты не откажешь мне в одолжении уйти отсюда, как можно быстрее. Вон из моего «простецкого» дома.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #8098 /* ~Уверен, это было оскорбление, но я не буду рассматривать его таким образом. Полурослики принадлежат к числу самых великодушных рас из тех, с которыми я когда-либо имел удовольствие иметь дело. Стоять в одном ряду с ними — это большая похвала для меня, хотя, должен признаться, мне не хватает присущего им такта и хороших манер. Например, им бы в голову никогда не пришла мысль о том, чтобы стража вытащила тебя из какой-нибудь, принадлежащей им норы, а я как раз об этом и думал. Печально, что мне недостает их чувства самоконтроля. Пожалуй, тебе стоит уйти, пока я не занялся воплощением этих планов.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 7 even though they appear after this state */
~  ReactionGT(LastTalkedToBy(Myself),HOSTILE_UPPER)
~ THEN BEGIN 5 // from:
  SAY #8099 /* ~Привет еще раз. Надеюсь, ты наслаждаешься Берегостом во всём его скудном великолепии?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 7 even though they appear after this state */
~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 6 // from:
  SAY #8100 /* ~Тебе не рады в моем доме. Я не привык произносить эту фразу, но, тем не менее, это правда. Пожалуйста, уходи.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8105 /* ~Ха-ха-ха! Тебе не было смысла очаровывать меня, я слишком незначительный персонаж.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #9050 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
