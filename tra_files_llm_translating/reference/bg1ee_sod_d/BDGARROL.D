// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARROL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARROL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 1 6 even though they appear after this state */
~  Global("BD_TROOP_TRAIN","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 0 // from:
  SAY #48021 /* ~Д-д-добрый день, <PRO_SIRMAAM>.~ */
  IF ~~ THEN REPLY #48022 /* ~Ты нервничаешь, солдат. Давай исправим это прямо сейчас. Напади на товарища-рекрута и покажи мне на что способен!~ */ DO ~SetGlobal("BD_GARROLD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48026)
Wait(1)
ActionOverride("BDTAIELD",MoveToPoint([237.713]))
MoveToPoint([278.712])
FaceObject("BDTAIELD")
ActionOverride("BDTAIELD",FaceObject("BDGARROL"))
SmallWait(6)
DisplayStringHead(Myself,61541)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #58249 /* ~Прекрати заикаться и нападай.~ */ DO ~SetGlobal("BD_GARROLD_INTRO","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",1)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",1)
DialogueInterrupt(FALSE)
ActionOverride("BDTAIELD",DialogueInterrupt(FALSE))
ActionOverride("BDDANINE",DialogueInterrupt(FALSE))
ActionOverride("BDCLOVIS",DialogueInterrupt(FALSE))
ActionOverride("BDMORLIS",DialogueInterrupt(FALSE))
ActionOverride("BDHESTER",DialogueInterrupt(FALSE))
DisplayStringHead(Myself,48026)
Wait(1)
ActionOverride("BDTAIELD",MoveToPoint([237.713]))
MoveToPoint([278.712])
FaceObject("BDTAIELD")
ActionOverride("BDTAIELD",FaceObject("BDGARROL"))
SmallWait(6)
DisplayStringHead(Myself,61541)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK_SLASH))
SetSequence(SEQ_ATTACK_SLASH)
Wait(1)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
ActionOverride("BDTAIELD",SetSequence(SEQ_ATTACK))
Wait(1)
SetSequence(SEQ_ATTACK_JAB)
Wait(1)
StartDialogNoSet(LastTalkedToBy)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 6 even though they appear after this state */
~  Global("BD_GARROLD_INTRO","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 1 // from:
  SAY #48030 /* ~Ну, <PRO_SIRMAAM>? Как я справился?~ */
  IF ~  OR(3)
Class(Player1,FIGHTER_ALL)
Class(Player1,RANGER_ALL)
Class(Player1,PALADIN_ALL)
~ THEN REPLY #48031 /* ~У тебя есть основной стиль, но ты повторяешься. По мере того, как ты станешь более опытнее, появится больше креатива, но сейчас, запомни: разнообразь свои атакующие манёвры.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_garrold_skill","global",2)
~ GOTO 2
  IF ~  Class(Player1,MAGE_ALL)
~ THEN REPLY #48032 /* ~У тебя, однозначно, есть талант запоминать атакующие манёвры. Ты всегда так легко учишься и запоминаешь?~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",2)
SetGlobal("bd_sdd301_garrold_skill","global",2)
~ GOTO 4
  IF ~  IsValidForPartyDialogue("Dynaheir")
~ THEN REPLY #48033 /* ~Динахейр, у тебя есть, что сказать Гаррольду?~ */ EXTERN ~BDDYNAHJ~ 130
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN REPLY #48034 /* ~Эдвин, ты можешь посоветовать что-нибудь Гаррольду?~ */ EXTERN ~BDEDWINJ~ 110
  IF ~  CheckStatGT(Player1,10,INT)
~ THEN REPLY #48035 /* ~Ты, однозначно, хорошо запоминаешь манёвры. Развивай несколько вариантов видов атаки и выходи с ними на поле битвы.~ */ DO ~IncrementGlobal("BD_FIGHTERS_SKILL","BD3000",1)
SetGlobal("bd_sdd301_garrold_skill","global",1)
~ GOTO 2
  IF ~  CheckStatLT(Player1,11,INT)
~ THEN REPLY #48036 /* ~Твой стиль хорош, но тебе нужно бить сильнее и быстрее. Пытайся как можно быстрее перемещаться в атаке, снова и снова!~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.4
  SAY #48037 /* ~Я постараюсь запомнить это, <PRO_SIRMAAM>. Благодарю!~ */
  IF ~~ THEN DO ~AddJournalEntry(61858,QUEST)
SetGlobal("BD_TRAINED_GARROLD","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDTAIELD",MoveToPoint([198.715]))
MoveToPoint([310.715])
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 4.0 4.1
  SAY #48040 /* ~Мне всегда нравилось учиться, но я никогда не рассматривал магию... Спасибо! Я немедленно навещу магов.~ */
  IF ~~ THEN DO ~AddJournalEntry(61858,QUEST)
SetGlobal("BD_TRAINED_GARROLD","BD3000",1)
SetGlobal("BD_GARROLD_MAGESCHOOL","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #48041 /* ~Да. Я хотел продолжить обучение, но когда вызвали в ополчение, я понял, что мой долг - служить.~ */
  IF ~~ THEN REPLY #48042 /* ~Я чувствую магический потенциал в тебе, похожий на мой. Солдат из тебя не выйдет - лучше тренируйся с боевыми магами.~ */ GOTO 3
  IF ~~ THEN REPLY #58250 /* ~Тебе лучше стать магом, чем мясом для освободителей.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 1.5
  SAY #48043 /* ~Я рад, что ты считаешь мою тренировку основательной. Я поработаю над своей скоростью.~ */
  IF ~~ THEN DO ~AddJournalEntry(61858,QUEST)
SetGlobal("BD_TRAINED_GARROLD","BD3000",1)
IncrementGlobal("BD_TROOPS_TRAINED","BD3000",1)
ActionOverride("BDTAIELD",MoveToPoint([198.715]))
MoveToPoint([310.715])
SetGlobal("BD_STOP_SWINGING_TAIELD","BD3000",0)
SetGlobal("BD_STOP_SWINGING_GARROLD","BD3000",0)
DialogueInterrupt(TRUE)
ActionOverride("BDTAIELD",DialogueInterrupt(TRUE))
ActionOverride("BDDANINE",DialogueInterrupt(TRUE))
ActionOverride("BDCLOVIS",DialogueInterrupt(TRUE))
ActionOverride("BDMORLIS",DialogueInterrupt(TRUE))
ActionOverride("BDHESTER",DialogueInterrupt(TRUE))
~ EXIT
END

IF WEIGHT #0 ~  Global("BD_TRAINED_GARROLD","BD3000",1)
GlobalLT("bd_plot","global",395)
~ THEN BEGIN 6 // from:
  SAY #48415 /* ~Я продолжу тренироваться, <PRO_SIRMAAM>!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #60356 /* ~Мы с тобой, <CHARNAME>. Я не подведу тебя.~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~~ THEN BEGIN 8 // from:
  SAY #60425 /* ~Командуй, <CHARNAME>. Мы последуем за тобой.~ */
  IF ~~ THEN EXTERN ~BDMORDAU~ 2
END

IF WEIGHT #3 ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 9 // from:
  SAY #62616 /* ~Я готов, <CHARNAME>. Готов, как никогда.~ */
  IF ~~ THEN EXIT
END
