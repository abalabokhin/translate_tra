// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KAGAIJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KAGAIJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("KagainCaravan","GLOBAL",3)
!GlobalTimerExpired("Kagain","GLOBAL")
GlobalGT("Chapter","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #16782 /* ~Эй, смотри, что я нашел. Это тело сына Энтара Сильвершилда. Похоже, у меня большие неприятности. Он мертв, а значит, я скоро стану дворфом в розыске. Насколько я понял, ты охотишься на этих долбаных бандитов. Ну и поскольку моя репутация теперь подпорчена, как ты смотришь на то, чтобы я помог тебе свести счеты с этими подонками?~ */
  IF ~  Global("KagainPaid","GLOBAL",1)
~ THEN REPLY #16783 /* ~Не хочу больше тебя видеть, так что вали отсюда!~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",1)
~ THEN REPLY #16784 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(2)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(15)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(3)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(30)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(4)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(45)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(5)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(6)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(75)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(2)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(30)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(3)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(4)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(90)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(5)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(120)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(6)
~ THEN REPLY #472 /* ~Не хочу больше тебя видеть, так что вали отсюда.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(150)
~ GOTO 1
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(2)
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(15)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(3)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(30)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(4)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(45)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(5)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(6)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(75)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(2)
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(30)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(3)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(4)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(90)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(5)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(120)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(6)
!IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(150)
EraseJournalEntry(27194)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(3)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(30)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(4)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(45)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(5)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",15)
NumInPartyAlive(6)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(75)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(3)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(60)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(4)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(90)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(5)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(120)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  Global("KagainPaid","GLOBAL",30)
NumInPartyAlive(6)
IsValidForPartyDialogue("skie")
~ THEN REPLY #473 /* ~Конечно, твои навыки пригодились бы.~ */ DO ~SetGlobal("KagainCaravan","GLOBAL",4)
GiveGoldForce(150)
EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.3 0.4 0.5 0.6 0.7 0.8 0.9 0.10 0.11
  SAY #16785 /* ~Тупая башка, тебе же хуже.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27194)
LeaveParty()
EscapeArea()
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
  IF ~  IsValidForPartyDialogue("skie")
~ THEN DO ~EraseJournalEntry(27194)
DisplayStringHead("Skie",3924)
LeaveParty()
EscapeArea()
~ SOLVED_JOURNAL #27193 /* ~Сын Энтара
Сын Энтара Сильвершилда был убит.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 6 5 4 even though they appear after this state */
~  HappinessLT(Myself,-290)
~ THEN BEGIN 2 // from:
  SAY #16787 /* ~Эх, похоже, теперь моя репутация подорвана. Еще увидимся, тупица.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 5 4 even though they appear after this state */
~  False()
~ THEN BEGIN 3 // from:
  SAY #16788 /* ~У тебя крепкая шкура, <PRO_GIRLBOY>. Если тебе когда-нибудь понадобятся крепкие мускулы дворфа, можешь на меня рассчитывать.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("KagaiP")
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Kagain","GLOBAL")
Global("KagainCaravan","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #17227 /* ~Не хочу тебя подгонять, тупая башка, но мне нужно найти караван! Пошевеливайся!~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kagain","GLOBAL",SEVEN_DAYS)
SetGlobal("KagainCaravan","GLOBAL",1)
~ EXIT
END

IF WEIGHT #2 ~  GlobalTimerExpired("Kagain","GLOBAL")
Global("KagainCaravan","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17228 /* ~Я так с тобой ничего не добьюсь, дубина! Я сам найду свой потерянный караван, а ты можешь тут хоть загнуться!~ */
  IF ~~ THEN DO ~SetGlobal("bd_entboy_removal","GLOBAL",1)
SetGlobal("KagainCaravan","GLOBAL",4)
EraseJournalEntry(27194)
LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 ~  Global("KagainCaravan","GLOBAL",3)
GlobalTimerExpired("Kagain","GLOBAL")
~ THEN BEGIN 6 // from:
  SAY #20686 /* ~Меня уже достало искать этот долбаный караван. Мы никогда не найдем его среди других разграбленных караванов, на которые постоянно натыкаемся. Давай забудем об этом и займемся тем, что тебе там было нужно.~ */
  IF ~~ THEN DO ~SetGlobal("bd_entboy_removal","GLOBAL",1)
SetGlobal("KagainCaravan","GLOBAL",4)
EraseJournalEntry(27194)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28332 /* ~Ну, раз уж ты закончил с этими бездельниками, может, подпишешь контракт со мной и моей конторой? Мне бы пригодился парень с таким сложением и навыками...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 31
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30405 /* ~Мне плевать, что ты там говоришь.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 105
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30552 /* ~Если дороги зубы, не приставай ко мне с этой ерун...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 156
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30405 /* ~Мне плевать, что ты там говоришь.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 196
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30552 /* ~Если дороги зубы, не приставай ко мне с этой ерун...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 247
END
