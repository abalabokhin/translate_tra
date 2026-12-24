// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCLOVIS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCLOVIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 9 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67267 /* ~Я уже сломал восемнадцать коленных чашек.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 9 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66673 /* ~Освободительный поход отступает...? Слава богам. Мне нужно - просто нужно минутку... чтобы перевести дыхание. Ух!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 3 9 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
~ THEN BEGIN 2 // from:
  SAY #48074 /* ~За дело! Готова идти, <PRO_SIRMAAM>!~ */
  IF ~~ THEN REPLY #48075 /* ~Вот такой настрой, мне нравится видеть, солдат. Покажи, вот тому рекруту, на что ты способна.~ */ DO ~SetGlobal("BD_CLOVIS_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",1)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48076)
ActionOverride("BDDANINE",MoveToPoint([163.625]))
MoveToPoint([138.642])
FaceObject("BDDANINE")
ActionOverride("BDDANINE",FaceObject("BDCLOVIS"))
SetSequence(SEQ_ATTACK_JAB)
ActionOverride("BDDANINE",SetSequence(SEQ_ATTACK_SLASH))
Wait(1)
ActionOverride("BDDANINE",SetSequence(SEQ_ATTACK_SLASH))
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #58254 /* ~Посмотрим. Покажите одному из своих спутников, что происходит с врагами Даггерфорда.~ */ DO ~SetGlobal("BD_CLOVIS_INTRO","BD3000",1)
DialogueInterrupt(FALSE)
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",1)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",1)
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48076)
ActionOverride("BDDANINE",MoveToPoint([163.625]))
MoveToPoint([138.642])
FaceObject("BDDANINE")
ActionOverride("BDDANINE",FaceObject("BDCLOVIS"))
SetSequence(SEQ_ATTACK_JAB)
ActionOverride("BDDANINE",SetSequence(SEQ_ATTACK_SLASH))
Wait(1)
ActionOverride("BDDANINE",SetSequence(SEQ_ATTACK_SLASH))
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  Global("BD_CLOVIS_INTRO","BD3000",1)
~ THEN BEGIN 3 // from:
  SAY #48077 /* ~Два удара в бедро, один в живот, и ждать, пока он падёт! Всё правильно, <PRO_SIRMAAM>?~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #48078 /* ~Неплохо, но ты бьёшь в тяжело бронированную область. Целься в стыки. Ты сэкономишь энергию и нанесёшь больше урона.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_clovista_skill","global",2)
~ GOTO 5
  IF ~  OR(3)
Race(Player1,DWARF)
Race(Player1,HALFLING)
Race(Player1,GNOME)
~ THEN REPLY #48079 /* ~Ты делаешь то же самое, что и я, когда впервые учился сражаться. Бьёшь по тем областям, до которых можешь добраться. Позволь мне показать тебе другой метод.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_clovista_skill","global",2)
~ GOTO 6
  IF ~  IsValidForPartyDialogue("Mkhiin")
~ THEN REPLY #48080 /* ~Что ты думаешь, М'Кхинн?~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_clovista_skill","global",2)
~ EXTERN ~BDMKHIIJ~ 149
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #48081 /* ~Глинт, похоже, у тебя есть что сказать.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_clovista_skill","global",2)
~ EXTERN ~BDGLINTJ~ 210
  IF ~  CheckStatGT(Player1,10,CON)
~ THEN REPLY #48082 /* ~Ты тратишь силы, ударяя в эти бронепластины снова и снова. Ищи раненых врагов, чтобы прибить их, или бросай вызов солдатам твоего размера.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_clovista_skill","global",1)
~ GOTO 5
  IF ~  CheckStatLT(Player1,11,CON)
~ THEN REPLY #48083 /* ~Тебе нужно найти способ, чтобы твой рост играл тебе на пользу. Целься в лодыжки и колени. Опусти их до своего уровня.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from:
  SAY #48085 /* ~Да, я довольно быстро устаю во время тренировок. Я думала, что мне просто нужно больше тренироваться.~ */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 150
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.4 6.0 6.1
  SAY #48087 /* ~В этом есть смысл. Я сейчас же начну тренироваться!~ */
  IF ~~ THEN DO ~AddJournalEntry(61860,QUEST)
SetGlobal("BD_TRAINED_CLOVISTA","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDDANINE",MoveToPoint([179.610]))
MoveToPoint([103.653])
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",0)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1
  SAY #48088 /* ~Да, я довольно быстро утомляюсь во время тренировок. Я думала, что мне нужно больше тренироваться.~ */
  IF ~~ THEN REPLY #48089 /* ~Удары вверх выматывают тебя и не наносят большого урона. Попытайся ударять в сочленение брони или искать менее бронированных противников.~ */ GOTO 5
  IF ~~ THEN REPLY #58255 /* ~Тренировка полезна, если не учит вредным привычкам. Не позволяй риску открыться превысить урон от удара.~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from: 3.5
  SAY #48090 /* ~Конечно, я могу попробовать это. Я вернусь к тренировкам, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~AddJournalEntry(61860,QUEST)
SetGlobal("BD_TRAINED_CLOVISTA","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDDANINE",MoveToPoint([179.610]))
MoveToPoint([103.653])
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",0)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #48093 /* ~Да, я довольно быстро утомляюсь во время тренировок. Я думала, что мне нужно больше тренироваться.~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 211
END

IF WEIGHT #0 ~  Global("BD_TRAINED_CLOVISTA","BD3000",1)
~ THEN BEGIN 9 // from:
  SAY #48095 /* ~Мне кажется, что у меня начинает уже получаться!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #48125 /* ~Кажется, ты её разозлил<PRO_HIMHER>.~ */
  IF ~~ THEN EXIT
END
