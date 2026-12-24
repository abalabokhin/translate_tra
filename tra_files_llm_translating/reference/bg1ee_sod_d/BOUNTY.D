// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BOUNTY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BOUNTY~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 7 even though they appear after this state */
~  NumTimesTalkedToLT(3)
~ THEN BEGIN 0 // from:
  SAY #8705 /* ~Привет, <GIRLBOY>, рад видеть тебя. Ужасно жаль, но я вынужден сообщить, что мы прибыли убить тебя. За твою голову обещана награда и всё такое, так что это всего лишь спорт, и если ты не станешь сопротивляться, мы всё сделаем быстро.~ */
  IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8706 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 1
  IF ~  NumberOfTimesTalkedTo(1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8707 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 2
  IF ~  NumberOfTimesTalkedTo(2)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8708 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8709 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 2
  IF ~  NumTimesTalkedToGT(0)
NumTimesTalkedToLT(3)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8710 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8711 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~~ THEN REPLY #8712 /* ~Если думаешь, что у тебя хватит сил одолеть меня, то давай проверим! Поражение будет означать твою смерть!~ */ GOTO 6
  IF ~~ THEN REPLY #8713 /* ~Я имею право знать своих обвинителей! Кто тебя нанял и почему?!~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0 5.0
  SAY #8714 /* ~Возможно. Меня может заинтересовать сумма, равная цене, назначенной за твою голову, но только лишь потому, что ты мне нравишься. 3000 золотых будет вполне достаточно. Что скажешь на это?~ */
  IF ~~ THEN REPLY #8715 /* ~Я не смогу заплатить такую сумму. Не сделаешь для меня исключение?~ */ GOTO 4
  IF ~  PartyGoldGT(3000)
~ THEN REPLY #8716 /* ~Вот твое золото. С тобой приятно иметь дело.~ */ DO ~TakePartyGold(3000)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.3 5.1 5.3
  SAY #8717 /* ~Твои преступления ужасны, но их можно простить... за соответствующую сумму. За спасительные 8000 золотых я сохраню тебе жизнь до следующего раза. Таково мое предложение.~ */
  IF ~~ THEN REPLY #8718 /* ~Я не смогу заплатить такую сумму. Не сделаешь для меня исключение?~ */ GOTO 4
  IF ~  PartyGoldGT(8000)
~ THEN REPLY #8719 /* ~Вот твое золото. С тобой приятно иметь дело.~ */ DO ~TakePartyGold(8000)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.1 2.1
  SAY #8720 /* ~Я не имею дел с такими, как ты. Мы никогда не встречались. Такова моя версия, и я буду ее придерживаться. Всего хорошего.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.2 0.4 0.5 1.0 2.0 5.2 5.4 5.5
  SAY #8721 /* ~Одним словом, нет. Я настоящий охотник за головами, и ты заплатишь головой за свои преступления!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.7
  SAY #8722 /* ~Если хочешь знать, меня наняли местные власти, чтобы положить конец твоим злодеяниям. Грубо говоря, ты — преступн<MANWOMAN>, а я — закон. Есть еще вопросы?~ */
  IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8723 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 1
  IF ~  NumberOfTimesTalkedTo(1)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8724 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 2
  IF ~  NumberOfTimesTalkedTo(2)
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #8725 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8726 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 2
  IF ~  NumTimesTalkedToGT(0)
NumTimesTalkedToLT(3)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #8727 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #8728 /* ~Разве мы не можем прийти к какому-нибудь соглашению? Возможно, немного золота «упростит» твое отношение к своему делу?~ */ GOTO 4
  IF ~~ THEN REPLY #8729 /* ~Если думаешь, что у тебя хватит сил одолеть меня, то давай проверим! Поражение будет означать твою смерть!~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 0.6 5.6
  SAY #8731 /* ~Я слишком хорошо знаю свое дело, так что сомневаюсь, что поражение — это по мне. Защищайся!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 7 // from:
  SAY #8904 /* ~Возможно, сейчас я сохраню тебе жизнь, <GIRLBOY>. Однако когда мы встретимся в следующий раз, меня сложно будет уговорить. Просто дружеское предупреждение.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 8 // from:
  SAY #8905 /* ~Весьма глупо с твоей стороны было думать, что твоя жалкая магическая трепотня собьет меня с твоего следа. Тебе надо было бежать, пока был шанс!~ */
  IF ~~ THEN DO ~Shout(1)
Enemy()
~ EXIT
END
