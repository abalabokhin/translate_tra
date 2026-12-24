// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FELONI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FELONI~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10456 /* ~Ну, надо же! Какому злобному божеству я перешел дорогу, чтобы терпеть в своем доме бандюгу с оружием наперевес? Такое вторжение не просто грубо, а еще и незаконно! Что ты можешь сказать в свое оправдание, чтобы я не приказал заковать тебя в кандалы?~ */
  IF ~~ THEN REPLY #10457 /* ~Сделаешь хоть шаг в направлении к этой двери, и я сверну твою тощую шею! Я просто хочу взглянуть на некоторые твои экспонаты.~ */ GOTO 1
  IF ~  Global("Baldurian","GLOBAL",1)
~ THEN REPLY #10458 /* ~Не волнуйся, старина, я просто хочу взглянуть на несколько статуй, которые якобы есть в твоем доме. Я быстро управлюсь.~ */ GOTO 2
  IF ~  PartyGoldGT(299)
Global("Baldurian","GLOBAL",1)
~ THEN REPLY #10460 /* ~Подожди минутку, дружище. Я не останусь в долгу. Как насчет 300 золотых, только за то, что я осмотрюсь здесь? Я просто хочу взглянуть на несколько твоих статуй.~ */ GOTO 3
  IF ~~ THEN REPLY #10557 /* ~Извини за беспокойство. Я уже ухожу.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10459 /* ~Л-л-ладно, тогда не вижу причин задерживать тебя. О-осмотрись здесь, если хочешь. Не буду тебе мешать. Только... только постарайся ничего не разбить. Некоторые вещи очень хрупкие.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10461 /* ~Ты уберешься отсюда еще быстрее. Сейчас я позову стражу, и они с тобой разберутся!~ */
  IF ~~ THEN DO ~CreateCreature("FLAMEN",[455.732],NW)
CreateCreature("FLAMEN",[489.705],NW)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10462 /* ~300 золотых, говоришь? Ну, я думаю, никакого вреда не будет, если ты посмотришь на них. Только быстро.~ */
  IF ~~ THEN DO ~TakePartyGold(300)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #10558 /* ~Отлично! И постарайся больше не топтать пол.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 5 // from:
  SAY #31993 /* ~Если тебе больше не на что тут глазеть, я любезно прошу тебя уйти.~ */
  IF ~~ THEN EXIT
END
