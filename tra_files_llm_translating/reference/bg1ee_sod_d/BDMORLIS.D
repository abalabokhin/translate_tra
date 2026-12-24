// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMORLIS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMORLIS~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #3 /* Triggers after states #: 10 13 3 even though they appear after this state */
~  AreaCheck("bd4000")
GlobalLT("bd_plot","global",440)
~ THEN BEGIN 0 // from:
  SAY #67270 /* ~Смерть окружает меня, как плащ.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 10 13 3 even though they appear after this state */
~  AreaCheck("bd4000")
!GlobalLT("bd_plot","global",440)
~ THEN BEGIN 1 // from:
  SAY #66676 /* ~Иди сюда, трус! Я разорву тебя на части своими окровавленными зубами!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 10 13 3 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
~ THEN BEGIN 2 // from:
  SAY #47922 /* ~Я так понимаю, ты будешь тренировать меня.~ */
  IF ~~ THEN REPLY #47923 /* ~Так и есть. Давай посмотрим, на что ты способен, солдат. Напади на одного из твоих товарищей!~ */ DO ~SetGlobal("BD_MORLIS_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,47924)
Wait(1)
ActionOverride("BDTAIELD",MoveToPoint([200.750]))
MoveToPoint([239.774])
ActionOverride("BDTAIELD",FaceObject("BDMORLIS"))
FaceObject("BDTAIELD")
DisplayStringHead(Myself,61544)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
SmallWait(10)
ActionOverride("BDTAIELD",Recoil())
SetSequence(SEQ_ATTACK_JAB)
SmallWait(10)
SetSequence(SEQ_ATTACK)
SmallWait(10)
ActionOverride("BDTAIELD",Recoil())
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #58238 /* ~Я попытаюсь. Ладно, для начала, давай посмотрим, как ты нападаешь на других.~ */ DO ~SetGlobal("BD_MORLIS_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDGARROL",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,47924)
Wait(1)
ActionOverride("BDTAIELD",MoveToPoint([200.750]))
MoveToPoint([239.774])
ActionOverride("BDTAIELD",FaceObject("BDMORLIS"))
FaceObject("BDTAIELD")
DisplayStringHead(Myself,61544)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_SLASH)
SmallWait(10)
ActionOverride("BDTAIELD",Recoil())
SetSequence(SEQ_ATTACK_JAB)
SmallWait(10)
SetSequence(SEQ_ATTACK)
SmallWait(10)
ActionOverride("BDTAIELD",Recoil())
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_MORLIS_INTRO","BD3000",1)
~ THEN BEGIN 3 // from:
  SAY #61489 /* ~Ну как всё прошло?~ */
  IF ~~ THEN REPLY #47925 /* ~Ого! Не так быстро, солдат. Ты себя не контролируешь.~ */ DO ~SetGlobal("BD_MORLIS_INTRO","BD3000",2)
~ GOTO 4
  IF ~~ THEN REPLY #47926 /* ~Мне кажется, ты убил их, солдат.~ */ DO ~SetGlobal("BD_MORLIS_INTRO","BD3000",2)
~ GOTO 4
  IF ~~ THEN REPLY #47927 /* ~Из-за такой неконтролируемой атаки погибнешь ты и твои близкие вокруг.~ */ DO ~SetGlobal("BD_MORLIS_INTRO","BD3000",2)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0 3.1 3.2
  SAY #47928 /* ~Извините, <PRO_SIRMAAM>. Я немного вышел из себя.~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #47929 /* ~Если ты сможешь контролировать и фокусировать эту энергию, ты будешь смертельно опасным на поле битвы. Позволь мне показать тебе несколько приёмов. Держи свой меч вот так...~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_morlis_skill","global",2)
~ GOTO 8
  IF ~  Kit(Player1,BARBARIAN)
~ THEN REPLY #47930 /* ~Ярость является преимуществом в битве - ЕСЛИ она сосредоточена. Позволь мне показать тебе, как я уничтожу врага...~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_morlis_skill","global",2)
~ GOTO 8
  IF ~  Kit(Player1,Blackguard)
~ THEN REPLY #47931 /* ~Твой боевой стиль напоминает мне о моём собственном. Тебе нравится убивать, не так ли?~ */ GOTO 7
  IF ~  CheckStatGT(Player1,10,STR)
IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47932 /* ~Тебе нужно успокоиться. Фокусируйся на атаках. Давай попробуем это ещё раз.~ */ EXTERN ~BDDORNJ~ 157
  IF ~  CheckStatGT(Player1,10,STR)
!IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47932 /* ~Тебе нужно успокоиться. Фокусируйся на атаках. Давай попробуем это ещё раз.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,11,STR)
IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47933 /* ~Попробуй держать меч в другой руке. Это замедлит тебя и заставит тебя задуматься над тем, что ты делаешь.~ */ EXTERN ~BDDORNJ~ 157
  IF ~  CheckStatLT(Player1,11,STR)
!IsValidForPartyDialogue("Dorn")
~ THEN REPLY #47933 /* ~Попробуй держать меч в другой руке. Это замедлит тебя и заставит тебя задуматься над тем, что ты делаешь.~ */ GOTO 9
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47935 /* ~Я... да. Мне это нравится. Я думал, что если отвечу так, они бы не взяли меня в ополчение.~ */
  IF ~~ THEN EXTERN ~BDDORNJ~ 158
END

IF ~~ THEN BEGIN 6 // from: 7.0 7.1
  SAY #47937 /* ~Я... так и сделаю. Спасибо.~ */
  IF ~~ THEN DO ~AddJournalEntry(61855,QUEST)
SetGlobal("BD_TRAINED_MORLIS","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
MoveToPoint([246.807])
Wait(2)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",MoveToPointNoInterrupt([198.715]))
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #47938 /* ~Я... да. Мне это нравится. Я думал, что если отвечу так, они бы не взяли меня в ополчение.~ */
  IF ~~ THEN REPLY #58239 /* ~Мужчины и женщины, подобные нам, не должны быть связаны чуждой моралью. Делай, что хочешь - вот единственный закон, которому мы поклоняемся. Помни это.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_morlis_skill","global",2)
~ GOTO 6
  IF ~~ THEN REPLY #47939 /* ~Ты такой, какой ты есть. Любая попытка подавить твою истинную природу обречена на провал. Когда ты убьёшь своих врагов, ты услышишь зов в своей душе. Ответь, если не боишься.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_morlis_skill","global",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 4.0 4.1
  SAY #47940 /* ~Вот так?~ */
  IF ~~ THEN DO ~ActionOverride("BDTAIELD",FaceObject("BDMORLIS"))
FaceObject("BDTAIELD")
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDTAIELD",Recoil())
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
SmallWait(8)
ActionOverride("BDTAIELD",ApplyDamage(Myself,1,1))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~  Kit(Player1,BARBARIAN)
~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
ActionOverride("BDTAIELD",FaceObject("BDMORLIS"))
FaceObject("BDTAIELD")
SpellRES("SPCL321",Myself)
Wait(1)
SetSequence(SEQ_ATTACK_SLASH)
SmallWait(8)
ApplySpellRES("BDMORLIS","BDTAIELD")
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 4.4 4.6
  SAY #47940 /* ~Вот так?~ */
  IF ~~ THEN DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_morlis_skill","global",1)
ActionOverride("BDTAIELD",FaceObject("BDMORLIS"))
FaceObject("BDTAIELD")
SetSequence(SEQ_ATTACK_SLASH)
ActionOverride("BDTAIELD",Recoil())
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
SmallWait(8)
ActionOverride("BDTAIELD",ApplyDamage(Myself,1,1))
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 13 even though they appear after this state */
~  Global("BD_MORLIS_INTRO","BD3000",2)
~ THEN BEGIN 10 // from:
  SAY #61496 /* ~По-моему, так лучше. Что думаешь?~ */
  IF ~~ THEN REPLY #61497 /* ~Намного лучше. Продолжай тренироваться, солдат.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from:
  SAY #47942 /* ~Ух, хорошо. Думаю, я мог бы попробовать это.~ */
  IF ~~ THEN REPLY #47943 /* ~Продолжай практиковаться, солдат!~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0
  SAY #47944 /* ~Так точно, <PRO_SIRMAAM>!~ */
  IF ~~ THEN DO ~AddJournalEntry(61855,QUEST)
SetGlobal("BD_TRAINED_MORLIS","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
MoveToPoint([246.807])
Wait(2)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_MORLIS","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDGARROL",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
ActionOverride("BDTAIELD",MoveToPointNoInterrupt([198.715]))
~ EXIT
END

IF WEIGHT #1 ~  Global("BD_TRAINED_MORLIS","BD3000",1)
~ THEN BEGIN 13 // from:
  SAY #47945 /* ~Я буду продолжать практиковаться, <PRO_SIRMAAM>!~ */
  IF ~~ THEN EXIT
END
