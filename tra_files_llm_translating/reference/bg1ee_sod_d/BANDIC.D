// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BANDIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BANDIC~

IF ~  NumDeadGT("Bandcap",4)
~ THEN BEGIN 0 // from: 4.0
  SAY #6447 /* ~Я сдаюсь! Что?.. Что ты от меня хочешь?~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #6448 /* ~Если стража схватит тебя, то повесит за разбой. Если я расскажу твоим друзьям-грабителям про наш разговор, они прирежут тебя, как предателя. Будь умницей, скажи, где ваш лагерь, или ищи быстрый корабль, который отправляется на юг.~ */ DO ~AddexperienceParty(300)
~ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #6449 /* ~Если стража схватит тебя, то повесит за разбой. Если я расскажу твоим друзьям-грабителям про наш разговор, они прирежут тебя, как предателя. Будь умницей, скажи, где ваш лагерь, или ищи быстрый корабль, который отправляется на юг.~ */ GOTO 2
  IF ~~ THEN REPLY #6450 /* ~Я хочу знать, где находится ваш лагерь, причем правду! Если мне не понравится твоя правда, я сломаю тебе ногу! Если мне покажется, что ты лжешь, я перебью тебе хребет! А теперь спроси себя, ты хочешь хромать или ползать, после того, как мы закончим?!~ */ GOTO 3
  IF ~  False()
~ THEN REPLY #6451 /* ~Я хочу знать, где находится ваш лагерь, причем правду! Если мне не понравится твоя правда, я сломаю тебе ногу! Если мне покажется, что ты лжешь, я перебью тебе хребет! А теперь спроси себя, ты хочешь хромать или ползать, после того, как мы закончим?!~ */ GOTO 4
  IF ~~ THEN REPLY #6452 /* ~Я не хочу причинять тебе вреда, просто скажи, где находится ваш лагерь, и я отпущу тебя.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6455 /* ~Проклятье, и так и этак скверно. Ладно, я сделаю, как ты хочешь. Мне уже всё равно. Вот, я отметил лагерь на твоей карте.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
AddJournalEntry(26858,QUEST)
~ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #6456 /* ~Мне всё равно конец, тупица. Уж лучше я останусь на стороне своих парней, чем предам их!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.4
  SAY #6457 /* ~Я покажу тебе! Вот он на твоей карте, клянусь!~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
AddJournalEntry(26858,QUEST)
~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #6458 /* ~Ты — старая беззубая псина, и твой лай меня не пугает!~ */
  IF ~~ THEN GOTO 0
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6459 /* ~Конечно, <GIRLBOY>. Я отмечу лагерь бандитов на твоей карте. Теперь ты без проблем найдешь его.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
AddJournalEntry(26858,QUEST)
~ GOTO 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #6460 /* ~Не очень-то любезно ты со мной разговариваешь. Похоже, на самом деле, мы с тобой не друзья!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #6461 /* ~Если не возражаешь, то я, пожалуй, пойду. Пора бежать к новой жизни, которую я собираюсь начать, ведь эта уже глубоко увязла на Нижних Планах.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #6462 /* ~Прошу тебя, теперь я могу идти? Пожалуйста? Только не бей меня.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #6463 /* ~Мне, в самом деле, пора, понимаешь? Приятно было с тобой поговорить, но лучше я уже пойду на юг, от греха подальше.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
