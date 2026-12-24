// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDANINE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDANINE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 10 7 3 13 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67268 /* ~Сейчас я получаю всю боевую практику, которая мне когда-либо понадобится.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 10 7 3 13 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66674 /* ~Стрижка и плетение, стрижка и плетение. Освободители никогда не видели моего прихода.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 /* Triggers after states #: 10 7 3 13 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
~ THEN BEGIN 2 // from:
  SAY #47946 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #47947 /* ~Приступим, рядовой. Атакуй одного из своих спутников, в то время как я буду оценивать твою технику.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",1)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,47948)
Wait(1)
ActionOverride("BDCLOVIS",MoveToPoint([138.642]))
MoveToPoint([163.625])
FaceObject("BDCLOVIS")
ActionOverride("BDCLOVIS",FaceObject("BDDANINE"))
SmallWait(6)
DisplayStringHead(Myself,61528)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK)
Wait(1)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
Recoil()
Wait(1)
SetSequence(SEQ_ATTACK)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #58240 /* ~Ладно, давай разберёмся с этим. Ударь своего друга всем, что у тебя есть.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",1)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,47948)
Wait(1)
ActionOverride("BDCLOVIS",MoveToPoint([138.642]))
MoveToPoint([163.625])
FaceObject("BDCLOVIS")
ActionOverride("BDCLOVIS",FaceObject("BDDANINE"))
SmallWait(6)
DisplayStringHead(Myself,61528)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK)
Wait(1)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
Recoil()
Wait(1)
SetSequence(SEQ_ATTACK)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #58241 /* ~Я похож на кусок хлеба, гнида? Нет? Тогда перестань пытаться меня умаслить! Видишь этого новобранца там? УБЕЙ!~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",1)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,47948)
Wait(1)
ActionOverride("BDCLOVIS",MoveToPoint([138.642]))
MoveToPoint([163.625])
FaceObject("BDCLOVIS")
ActionOverride("BDCLOVIS",FaceObject("BDDANINE"))
SmallWait(6)
DisplayStringHead(Myself,61528)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK)
Wait(1)
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
Recoil()
Wait(1)
SetSequence(SEQ_ATTACK)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BD_DANINE_INTRO","BD3000",1)
~ THEN BEGIN 3 // from:
  SAY #47952 /* ~Что скажете, <PRO_SIRMAAM>?~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #47953 /* ~Ты неуверена в своей атаке и слишком много перемещаешься. Постарайся уклоняться на месте вместо того, чтобы отпрыгивать. И бей намного сильнее.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",3)
IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_danine_skill","global",2)
~ GOTO 8
  IF ~  Class(Player1,THIEF_ALL)
~ THEN REPLY #47954 /* ~Твой стиль похож на мой. Позволь мне показать тебе некоторые методы, чтобы пройти мимо вражеской охраны. Ты сможешь взять их врасплох таким образом...~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_danine_skill","global",2)
~ GOTO 6
  IF ~  CheckStatGT(Player1,10,DEX)
IsValidForPartyDialogue("Safana")
~ THEN REPLY #47955 /* ~Я хочу, чтобы ты приблизилась к врагу и ударила более интенсивно. Попробуй так.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
~ EXTERN ~BDSAFANJ~ 217
  IF ~  CheckStatGT(Player1,10,DEX)
!IsValidForPartyDialogue("Safana")
~ THEN REPLY #47955 /* ~Я хочу, чтобы ты приблизилась к врагу и ударила более интенсивно. Попробуй так.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",3)
~ GOTO 9
  IF ~  CheckStatLT(Player1,11,DEX)
IsValidForPartyDialogue("Safana")
~ THEN REPLY #47956 /* ~Твоя проблема в том, что ты недостаточно уклоняешься. Постарайся зайти к врагу за спину или вертись на месте.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
~ EXTERN ~BDSAFANJ~ 217
  IF ~  CheckStatLT(Player1,11,DEX)
!IsValidForPartyDialogue("Safana")
~ THEN REPLY #47956 /* ~Твоя проблема в том, что ты недостаточно уклоняешься. Постарайся зайти к врагу за спину или вертись на месте.~ */ DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
~ GOTO 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47958 /* ~Вы хотите сказать, что я должна попытаться сражаться... скажем так, бесчестнее? Что, если бы я ударила ниже, вот так... и сделала ложный выпад в другую сторону...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
PlaySound("ACT_07")
ReallyForceSpellRES("BDDANIN2",Myself)
JumpToPoint([108.656])
FaceObject("BDCLOVIS")
Wait(1)
ReallyForceSpellRES("BDDANIN1",Myself)
ApplyDamage("BDCLOVIS",1,1)
SetSequence(SEQ_ATTACK)
ActionOverride("BDCLOVIS",SetSequence(SEQ_DIE))
Wait(1)
ActionOverride("BDCLOVIS",SetSequence(SEQ_AWAKE))
Wait(1)
ActionOverride("Safana",StartDialogNoSet("bddanine"))
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 7.0 7.1
  SAY #47960 /* ~Так и сделаю! Спасибо!~ */
  IF ~~ THEN DO ~AddJournalEntry(61856,QUEST)
SetGlobal("BD_TRAINED_DANINE","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDCLOVIS",MoveToPoint([103.653]))
MoveToPoint([179.610])
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",0)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1
  SAY #47961 /* ~Вы хотите сказать, что я должна попытаться сражаться... скажем так, бесчестнее? Что, если бы я ударила ниже, вот так... и сделала ложный выпад в другую сторону...~ */
  IF ~~ THEN DO ~SetGlobal("BD_DANINE_INTRO","BD3000",2)
PlaySound("ACT_07")
ReallyForceSpellRES("BDDANIN2",Myself)
JumpToPoint([108.656])
FaceObject("BDCLOVIS")
Wait(1)
ReallyForceSpellRES("BDDANIN1",Myself)
ApplyDamage("BDCLOVIS",1,1)
SetSequence(SEQ_ATTACK)
ActionOverride("BDCLOVIS",SetSequence(SEQ_DIE))
Wait(1)
ActionOverride("BDCLOVIS",SetSequence(SEQ_AWAKE))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BD_DANINE_INTRO","BD3000",2)
~ THEN BEGIN 7 // from:
  SAY #61498 /* ~Думаю, мне нравится этот способ.~ */
  IF ~~ THEN REPLY #47962 /* ~Теперь ты начинаешь вникать. Мы не сражаемся за честь. Мы сражаемся за наши жизни. Мы сражаемся, чтобы победить.~ */ GOTO 5
  IF ~~ THEN REPLY #58242 /* ~Да, вот как это делается. Бей их туда, где больнее.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #47963 /* ~Вот так?~ */
  IF ~~ THEN DO ~FaceObject("BDCLOVIS")
ActionOverride("BDCLOVIS",FaceObject("BDDANINE"))
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
SmallWait(8)
ApplyDamage("BDCLOVIS",1,1)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.3
  SAY #47963 /* ~Вот так?~ */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_danine_skill","global",1)
FaceObject("BDCLOVIS")
ActionOverride("BDCLOVIS",FaceObject("BDDANINE"))
ActionOverride("BDCLOVIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
SmallWait(8)
ApplyDamage("BDCLOVIS",1,1)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BD_DANINE_INTRO","BD3000",3)
~ THEN BEGIN 10 // from:
  SAY #61498 /* ~Думаю, мне нравится этот способ.~ */
  IF ~~ THEN REPLY #61499 /* ~Ты делаешь явные успехи. Продолжай тренироваться, и всё будет отлично.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0 12.0
  SAY #47965 /* ~Так точно, <PRO_SIRMAAM>!~ */
  IF ~~ THEN DO ~AddJournalEntry(61856,QUEST)
SetGlobal("BD_TRAINED_DANINE","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDCLOVIS",MoveToPoint([103.653]))
MoveToPoint([179.610])
SetGlobal("BD_STOP_SWINGING_DANINE","BD3000",0)
SetGlobal("BD_STOP_SWINGING_CLOVIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 3.5
  SAY #47966 /* ~Ну... ладно, как скажете.~ */
  IF ~~ THEN REPLY #47967 /* ~Продолжать в том же духе, солдат!~ */ GOTO 11
END

IF WEIGHT #0 ~  Global("BD_TRAINED_DANINE","BD3000",1)
~ THEN BEGIN 13 // from:
  SAY #47968 /* ~Удар... удар... уклонение!~ */
  IF ~~ THEN EXIT
END
