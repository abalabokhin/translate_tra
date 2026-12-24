// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTAIELD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTAIELD~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 1 3 5 9 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 0 // from:
  SAY #48046 /* ~Доброго времени суток вам, <PRO_SIRMAAM>.~ */
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",0)
~ THEN REPLY #48047 /* ~Ладно, солдат, довольно разговоров. Возьми одного из своих товарищей рекрутов и я дам консультации по вашей технике.~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDGARROL",MoveToPoint([278.712]))
MoveToPoint([237.713])
FaceObject("BDGARROL")
ActionOverride("BDGARROL",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDGARROL",ApplyDamage(Myself,1,1))
ActionOverride("BDGARROL",SetSequence(SEQ_DIE))
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_AWAKE))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",1)
~ THEN REPLY #48047 /* ~Ладно, солдат, довольно разговоров. Возьми одного из своих товарищей рекрутов и я дам консультации по вашей технике.~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDMORLIS",MoveToPoint([248.786]))
MoveToPoint([238.750])
FaceObject("BDMORLIS")
ActionOverride("BDMORLIS",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDMORLIS",ApplyDamage(Myself,1,1))
ActionOverride("BDMORLIS",Recoil())
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",0)
~ THEN REPLY #58251 /* ~Я очень надеюсь, что это так. Ну, не стой там как столб. Атакуй!~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDGARROL",MoveToPoint([278.712]))
MoveToPoint([237.713])
FaceObject("BDGARROL")
ActionOverride("BDGARROL",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDGARROL",ApplyDamage(Myself,1,1))
ActionOverride("BDGARROL",SetSequence(SEQ_DIE))
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_AWAKE))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",1)
~ THEN REPLY #58251 /* ~Я очень надеюсь, что это так. Ну, не стой там как столб. Атакуй!~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDMORLIS",MoveToPoint([248.786]))
MoveToPoint([238.750])
FaceObject("BDMORLIS")
ActionOverride("BDMORLIS",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDMORLIS",ApplyDamage(Myself,1,1))
ActionOverride("BDMORLIS",Recoil())
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",0)
~ THEN REPLY #58252 /* ~Ты думаешь, что это рекруты, но представь, что это не так. Теперь они враги. Уничтожь их!~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDGARROL",MoveToPoint([278.712]))
MoveToPoint([237.713])
FaceObject("BDGARROL")
ActionOverride("BDGARROL",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDGARROL",ApplyDamage(Myself,1,1))
ActionOverride("BDGARROL",SetSequence(SEQ_DIE))
Wait(1)
ActionOverride("BDGARROL",SetSequence(SEQ_AWAKE))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Global("BD_GARROLD_MAGESCHOOL","BD3000",1)
~ THEN REPLY #58252 /* ~Ты думаешь, что это рекруты, но представь, что это не так. Теперь они враги. Уничтожь их!~ */ DO ~SetGlobal("BD_TAIELD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48048)
Wait(1)
ActionOverride("BDMORLIS",MoveToPoint([248.786]))
MoveToPoint([238.750])
FaceObject("BDMORLIS")
ActionOverride("BDMORLIS",FaceObject("BDTAIELD"))
DisplayStringHead(Myself,61543)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDMORLIS",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDMORLIS",ApplyDamage(Myself,1,1))
ActionOverride("BDMORLIS",Recoil())
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 5 9 even though they appear after this state */
~  Global("BD_TAIELD_INTRO","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 1 // from:
  SAY #48053 /* ~Как у меня получается, <PRO_SIRMAAM>?~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #48054 /* ~Ты здесь не для того, чтобы произвести на меня впечатление, ты здесь, чтобы выжить и защитить землю. Давай сразись, чтобы ты смог попрактиковаться на опытном сопернике.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_taield_skill","global",2)
~ GOTO 2
  IF ~  Race(Player1,HALF_ELF)
~ THEN REPLY #48055 /* ~Давай сразись. Должно быть интересно практиковаться с другим полуэльфом.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_taield_skill","global",2)
~ GOTO 4
  IF ~  IsValidForPartyDialogue("Jaheira")
~ THEN REPLY #48057 /* ~Что ты думаешь, Джахейра?~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_taield_skill","global",2)
~ EXTERN ~BDJAHEIJ~ 90
  IF ~  CheckStatGT(Player1,10,CHR)
~ THEN REPLY #48058 /* ~Тебе нужно больше внимания, больше энергии. Ты сражаешься за свою жизнь, а также и за Даггерфорд.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_taield_skill","global",1)
~ GOTO 2
  IF ~  CheckStatLT(Player1,11,CHR)
~ THEN REPLY #48059 /* ~Твоя низкая энергия может сыграть тебе на пользу. Старайся пристально следить за своим врагом во время атаки. Ты можешь сбить их с толку и сломить их моральный дух.~ */ GOTO 8
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.3
  SAY #48060 /* ~Благодарю, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPAR_CHARNAME","BD3000",1)
StartCutSceneMode()
MoveToObject(LastTalkedToBy)
Wait(1)
FaceObject(LastTalkedToBy)
ActionOverride(LastTalkedToBy,FaceObject("BDTAIELD"))
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
ActionOverride(LastTalkedToBy,ApplyDamage("BDTAIELD",1,1))
Recoil()
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 5 9 even though they appear after this state */
~  Global("BD_SPAR_CHARNAME","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 3 // from:
  SAY #61542 /* ~Полагаю, это очень поможет. Спасибо за особое внимание. Я продолжу практиковаться и оставлю тебя твоим обязанностям.~ */
  IF ~~ THEN DO ~AddJournalEntry(61859,QUEST)
SetGlobal("BD_TRAINED_TAIELD","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDMORLIS",MoveToPoint([246.807]))
ActionOverride("BDGARROL",MoveToPoint([310.715]))
MoveToPoint([198.715])
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #48060 /* ~Благодарю, <PRO_SIRMAAM>.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SPAR_CHARNAME","BD3000",2)
StartCutSceneMode()
MoveToObject(LastTalkedToBy)
Wait(1)
FaceObject(LastTalkedToBy)
ActionOverride(LastTalkedToBy,FaceObject("BDTAIELD"))
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride(LastTalkedToBy,SetSequence(SEQ_ATTACK_SLASH))
ActionOverride(LastTalkedToBy,ApplyDamage("BDTAIELD",1,1))
Recoil()
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 9 even though they appear after this state */
~  Global("BD_SPAR_CHARNAME","BD3000",2)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 5 // from:
  SAY #48061 /* ~Это помогло, спасибо. Здесь не так много наших. Трудно почувствовать себя частью команды, когда ты настолько отличаешься.~ */
  IF ~~ THEN REPLY #48062 /* ~У всех есть что-то, что делает его иным. Вместо этого подумай о том, что у вас есть общего: желание защитить свою землю.~ */ GOTO 6
  IF ~~ THEN REPLY #58253 /* ~Рядом с нами братья и сестры, которых объединяет не кровь, а общее дело.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #48065 /* ~Вы правы. Мы все заботимся о нашем долге. С этого момента я постараюсь быть частью команды.~ */
  IF ~~ THEN DO ~AddJournalEntry(61859,QUEST)
SetGlobal("BD_TRAINED_TAIELD","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDMORLIS",MoveToPoint([246.807]))
ActionOverride("BDGARROL",MoveToPoint([310.715]))
MoveToPoint([198.715])
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #48070 /* ~Должен признаться, что почувствовал себя немного отчуждённым. Трудно почувствовать себя частью команды, когда ты настолько отличаешься.~ */
  IF ~~ THEN EXTERN ~BDJAHEIJ~ 91
END

IF ~~ THEN BEGIN 8 // from: 1.4
  SAY #48072 /* ~Какой... необычный совет. Я подумаю над тем, что вы сказали.~ */
  IF ~~ THEN DO ~AddJournalEntry(61859,QUEST)
SetGlobal("BD_TRAINED_TAIELD","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDMORLIS",MoveToPoint([246.807]))
ActionOverride("BDGARROL",MoveToPoint([310.715]))
MoveToPoint([198.715])
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_TRAINED_TAIELD","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 9 // from:
  SAY #48073 /* ~Доброго времени суток.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #60358 /* ~Можешь рассчитывать на меня, <CHARNAME>... можешь рассчитывать на всех нас.~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #60393 /* ~Мы сделаем всё, что нужно, чтобы уничтожить освободителей, <CHARNAME>. Мы не подведём тебя.~ */
  IF ~~ THEN EXTERN ~BDGARRUS~ 9
END

IF ~~ THEN BEGIN 12 // from:
  SAY #60423 /* ~Мы сделаем всё возможное, <CHARNAME>. Надеюсь, этого хватит.~ */
  IF ~~ THEN EXTERN ~BDGARRUS~ 10
END

IF WEIGHT #5 ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 13 // from:
  SAY #62609 /* ~Пришло время выяснить, была ли польза от моей тренировки...~ */
  IF ~~ THEN EXIT
END
