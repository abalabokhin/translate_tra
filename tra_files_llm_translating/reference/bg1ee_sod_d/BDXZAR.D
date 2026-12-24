// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDXZAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDXZAR~

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
GlobalGT("bd_joined","locals",0)
~ THEN BEGIN 0 // from:
  SAY #66555 /* ~Так вот где ты оставил меня. Я знал, что тебе нельзя доверять.~ */
  IF ~~ THEN REPLY #66556 /* ~Побудь здесь некоторое время, Кзар. Я тебя найду, если понадобятся твои навыки.~ */ GOTO 1
  IF ~  OR(2)
!Range("ff_camp",999)
NextTriggerObject("ff_camp")
!IsOverMe("xzar")
~ THEN REPLY #66557 /* ~Вернись ко входу в склеп и жди меня там.~ */ GOTO 2
  IF ~~ THEN REPLY #66558 /* ~Оставить тебя? Нет. Будь рядом и иди с осторожностью. Мы не знаем, что впереди.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66559 /* ~Если ты считаешь это мудрым, тогда я сделаю, как ты просишь. Если я потребуюсь, ты найдешь меня здесь... ожидающим.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #66560 /* ~Как ты хочешь, так и будет. Если понадобятся мои навыки, ты их найдешь... и их владельца... у входа в это место.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
SetGlobal("bd_npc_camp","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #66561 /* ~Твоя забота трогательна... очень трогательна. Почти толкает... подталкивает... прекратить это! Убери свою заботу от меня - сосредоточься на задаче!~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
~ THEN BEGIN 4 // from:
  SAY #66562 /* ~Ты разыскал меня. Что тебе нужно?~ */
  IF ~~ THEN REPLY #66563 /* ~Ты нужен мне, Кзар. Ты присоединишься ко мне?~ */ GOTO 5
  IF ~~ THEN REPLY #66564 /* ~Мне ничего не нужно от тебя.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #66565 /* ~Давай посмотрим, что это место может предложить, да?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #66566 /* ~Вот что они все говорят. Многие жалеют об этом. Если ты сделаешь то же самое, я буду здесь для тебя.~ */
  IF ~~ THEN EXIT
END
