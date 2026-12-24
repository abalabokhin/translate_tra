// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON13.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON13~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  !Global("chapter","GLOBAL",7)
~ THEN BEGIN 0 // from:
  SAY #7600 /* ~Добро пожаловать в цитадель Железного Трона. Не объяснишь ли, какое дело привело тебя сюда?~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
PartyGoldGT(99)
~ THEN REPLY #7609 /* ~У меня здесь нет никаких дел, но, возможно, эти 100 золотых позволят мне войти даже при таком раскладе.~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
PartyGoldGT(99)
~ THEN REPLY #7610 /* ~У меня здесь нет никаких дел, но, возможно, эти 100 золотых позволят мне войти даже при таком раскладе.~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7611 /* ~Я веду дела с вашими руководителями. Я только что из Сембии и валюсь с ног от усталости, так что, если бы ты посторонился, это было бы очень любезно с твоей стороны.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7612 /* ~Я веду дела с вашими руководителями. Я только что из Сембии и валюсь с ног от усталости, так что, если бы ты посторонился, это было бы очень любезно с твоей стороны.~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7613 /* ~Я хочу работать на Железный Трон. Если можешь подсказать, где и с кем мне следует переговорить, я сразу же туда направлюсь.~ */ GOTO 5
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7614 /* ~Я хочу работать на Железный Трон. Если можешь подсказать, где и с кем мне следует переговорить, я сразу же туда направлюсь.~ */ GOTO 6
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
PartyGoldGT(199)
~ THEN REPLY #7615 /* ~Если я дам 200 золотых, ты впустишь меня, не задавая вопросов?~ */ DO ~TakePartyGold(200)
~ GOTO 7
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
PartyGoldGT(199)
~ THEN REPLY #7616 /* ~Если я дам 200 золотых, ты впустишь меня, не задавая вопросов?~ */ DO ~TakePartyGold(200)
~ GOTO 8
  IF ~~ THEN REPLY #11827 /* ~Я здесь, чтобы убить всех тех, кто причисляет себя к Железному Трону!~ */ DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7601 /* ~Хм. Думаю, 100 золотых могут убедить меня позволить тебе войти. Только смотри, не доставляй неприятностей.~ */
  IF ~~ THEN DO ~TakePartyGold(100)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7602 /* ~Мы не берем взяток! А теперь убирайся, пока тебя не взгрели.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7603 /* ~Ты явно разбойн<MANWOMAN>, и я не собираюсь пропускать тебя. Убирайся отсюда, пока я не вызвал Пламенный Кулак.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7604 /* ~Странно... Нам ничего не сообщали об этом визите, впрочем, не важно, можешь войти.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7605 /* ~Нам не требуются новые работники. Давай, вали отсюда.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7606 /* ~Работать говоришь, да? Что ж, поднимайся на четвертый этаж, там располагаются несколько специальных кабинетов. В них как раз и сидят те, кто занимается наймом на работу.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7607 /* ~У меня нет никаких вопросов. Входи.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #7608 /* ~Мы не берем взяток! А теперь убирайся, пока тебя здесь не взгрели.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 9 // from:
  SAY #7617 /* ~Рад встрече, <GIRLBOY>! Входи и наслаждайся гостеприимством Железного Трона.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  Global("chapter","GLOBAL",7)
~ THEN BEGIN 10 // from:
  SAY #9221 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
