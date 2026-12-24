// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKAGAIN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKAGAIN~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66453 /* ~Ты думаешь, я замедляю тебя, да? Нет, нет, я всё понимаю. Ладно, всё в порядке. Просто оставь меня здесь и делай, что хочешь.~ */
  IF ~~ THEN REPLY #66454 /* ~Я буду искать тебя здесь, если ты мне понадобишься, Кагайн.~ */ GOTO 2
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("kagain")
~ THEN REPLY #66455 /* ~Не оставайся здесь - возвращайся туда, где мы впервые вошли в склеп.~ */ GOTO 3
  IF ~~ THEN REPLY #66456 /* ~Нет. Ты останешься со мной. Возможно, ты мне понадобишься. Идём.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #66457 /* ~Я иду, я иду. Не все из нас такие же проворные, как ты, понимаешь ли...~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #66458 /* ~Следите за своими шагами - пол неровный. Все это место - сплошное безобразие, вот что это такое. И это называется обслуживанием? Не знаю. Нам повезет, если нас не убьёт, когда это всё рухнет.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #66459 /* ~Да, все верно. Я буду у входа, если понадоблюсь. Но я не расстроюсь, если не понадоблюсь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66460 /* ~З-з-з-з-з... х-х-х-х? Что...?~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66461 /* ~О, чёрт. Я как раз собирался вздремнуть. Чего тебе надо?~ */
  IF ~~ THEN REPLY #66462 /* ~Твоя поддержка в том, что находится впереди. Ты присоединишься ко мне?~ */ GOTO 6
  IF ~~ THEN REPLY #66463 /* ~Я собирался попросить тебя присоединиться ко мне, но не хочу прерывать сон пожилого человека. Пока оставайся здесь.~ */ GOTO 7
  IF ~~ THEN REPLY #66464 /* ~Ничего. Жди меня здесь.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #66465 /* ~Да, да. Я теперь не засну. Давай сделаем это.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #66466 /* ~Пожилого? Если бы я не был таким усталым, я бы дал тебе по глупой голове. С возрастом драконы становятся опаснее.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #66467 /* ~Что я и делаю. Я просто собирался немного поспать, пока делал это.~ */
  IF ~~ THEN EXIT
END
