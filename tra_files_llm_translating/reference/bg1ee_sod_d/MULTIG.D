// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MULTIG.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MULTIG~

IF ~  GlobalGT("bd_joined","locals",0)
GlobalGT("bd_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #66579 /* ~Ты хочешь, чтобы я ушел?~ */
  IF ~~ THEN REPLY #66580 /* ~На данный момент. Подожди здесь, пока я не вернусь.~ */ GOTO 1
  IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
~ THEN REPLY #66581 /* ~Да. Иди ко входу в склеп. Я найду тебя там, если ты мне понадобишься.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 1
  IF ~  Global("chapter","global",7)
!AreaCheck("BD0120")
!AreaCheck("BD0130")
~ THEN REPLY #66582 /* ~Возвращайся в Дворец Герцогов. Я найду тебя там, если ты мне понадобишься.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 1
  IF ~  GlobalGT("chapter","global",7)
GlobalLT("chapter","global",11)
~ THEN REPLY #66583 /* ~Возвращайся в лагерь. Я найду тебя там, если ты мне понадобишься.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
~ GOTO 1
  IF ~~ THEN REPLY #66584 /* ~Вообще-то, оставайся со мной.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2 0.3
  SAY #66585 /* ~Как пожелаешь.~ */
  IF ~~ THEN DO ~SetGlobal("bd_joined","locals",0)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.4
  SAY #66586 /* ~Хорошо, я останусь.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
Global("bd_joined","locals",0)
GlobalGT("bd_plot","global",0)
~ THEN BEGIN 3 // from:
  SAY #66587 /* ~Мне присоединиться к тебе еще раз?~ */
  IF ~~ THEN REPLY #66588 /* ~Да, пойдем со мной.~ */ GOTO 5
  IF ~~ THEN REPLY #66589 /* ~Нет. Остаться здесь на некоторое время.~ */ GOTO 4
  IF ~  OR(2)
AreaCheck("BD0120")
AreaCheck("BD0130")
~ THEN REPLY #66590 /* ~Вернись ко входу в склеп. Я найду тебя там, если ты мне понадобишься.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ GOTO 4
  IF ~  Global("chapter","global",7)
!AreaCheck("BD0120")
!AreaCheck("BD0130")
~ THEN REPLY #66591 /* ~Возвращайся в Дворец Герцогов. Я найду тебя там, если ты мне понадобишься.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ GOTO 4
  IF ~  GlobalGT("chapter","global",7)
GlobalLT("chapter","global",11)
~ THEN REPLY #66592 /* ~Вернись в лагерь. Я найду тебя там, если я буду нуждаться в тебе.~ */ DO ~SetGlobal("bd_npc_camp","locals",1)
ChangeAIScript("bdparty",DEFAULT)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2 3.3 3.4
  SAY #66 /* ~Есть еще одна работа, которая может тебя заинтересовать. Твои услуги щедро вознаградятся. Хочешь узнать больше?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #66 /* ~Есть еще одна работа, которая может тебя заинтересовать. Твои услуги щедро вознаградятся. Хочешь узнать больше?~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END
