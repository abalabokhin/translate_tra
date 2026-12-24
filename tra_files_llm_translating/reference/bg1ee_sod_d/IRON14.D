// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : IRON14.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~IRON14~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7618 /* ~Эй, ты! Что ты здесь делаешь? Я не узнаю тебя.~ */
  IF ~  ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
PartyGoldGT(99)
~ THEN REPLY #7626 /* ~Как насчет того, чтобы взять эти 100 золотых и не обращать на меня внимания?~ */ GOTO 1
  IF ~  ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
PartyGoldGT(99)
~ THEN REPLY #7627 /* ~Как насчет того, чтобы взять эти 100 золотых и не обращать на меня внимания?~ */ GOTO 2
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7628 /* ~Я веду дела с вашими руководителями. Я только что из Сембии и валюсь с ног от усталости, так что, если бы ты посторонился, это было бы очень любезно с твоей стороны.~ */ GOTO 3
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7629 /* ~Я веду дела с вашими руководителями. Я только что из Сембии и валюсь с ног от усталости, так что, если бы ты посторонился, это было бы очень любезно с твоей стороны.~ */ GOTO 4
  IF ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7630 /* ~Успокойся, я из новобранцев. Мне просто еще не выдали форму.~ */ GOTO 5
  IF ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7631 /* ~Успокойся, я из новобранцев. Мне просто еще не выдали форму.~ */ GOTO 6
  IF ~~ THEN REPLY #7632 /* ~Я только что из Кормира. Дела там идут хорошо, так что я везу вашему начальству крупную сумму денег сверх оговоренного. Они наверняка не захотели бы ждать.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7619 /* ~Я уже не обращаю на тебя внимания, а теперь, убирайся отсюда.~ */
  IF ~~ THEN DO ~TakePartyGold(100)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7620 /* ~Конечно, я возьму эти деньги... С твоего остывшего трупа, если быть точным.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7621 /* ~Лжешь, можешь считать, что ты покойн<MANWOMAN>.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7622 /* ~Хорошо, извиняюсь за беспокойство.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7623 /* ~У нас нет никаких новобранцев. А что до тебя, думаю, ты здесь шпионишь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7624 /* ~Тогда шевелись и надень форму.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7625 /* ~Забавно, ведь последнее, что я слышал, Железному Трону запретили вести какие-либо дела на территории Кормира. Лживая мразь! Не знаю, как тебе удалось зайти так далеко, но дальше ты не пройдешь.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 8 // from:
  SAY #7633 /* ~Если хочешь поговорить с кем-то из важных шишек, тебе нужно подняться на четвертый этаж.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #9220 /* ~Тебе здесь не место! Ты поплатишься жизнью!~ */
  IF ~~ THEN EXIT
END
