// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAFANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAFANJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 4 2 even though they appear after this state */
~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16652 /* ~Хм, похоже, жители севера не только бессильны, но и безмозглы. Уходи, если хочешь, у меня есть свои собственные планы.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 2 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16653 /* ~Неужели мне нельзя остаться с тобой хотя бы еще чуть-чуть? Время, которое мы провели вместе, было... довольно приятным. Что ж, может, еще встретимся.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("SafanP")
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Safana","GLOBAL")
Global("PirateTreasure","GLOBAL",0)
!PartyHasItem("BOOK03")
~ THEN BEGIN 2 // from:
  SAY #16771 /* ~Что ты там так долго? Не забывай, у нас был уговор.~ */
  IF ~~ THEN DO ~SetGlobal("PirateTreasure","GLOBAL",1)
SetGlobalTimer("SafanaBook","GLOBAL",FIVE_DAYS)
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 even though they appear after this state */
~  GlobalTimerExpired("SafanaBook","GLOBAL")
Global("PirateTreasure","GLOBAL",1)
!PartyHasItem("BOOK03")
~ THEN BEGIN 3 // from:
  SAY #32865 /* ~Я должна все делать сама? Типично для северян. Ни капли надежности.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF WEIGHT #1 ~  GlobalLT("PirateTreasure","GLOBAL",2)
PartyHasItem("BOOK03")
~ THEN BEGIN 4 // from:
  SAY #16773 /* ~Что ж, мы неплохо поработали вместе, не так ли? Возможно, мы могли бы продолжить это успешное сотрудничество и после завершения охоты за сокровищем... если, конечно же, ты возьмешь меня с собой. И если это не было понятно сразу, мои навыки имеют воровскую природу.~ */
  IF ~~ THEN REPLY #16774 /* ~Мне не нужен еще один вор, даже если это потрясающая красотка. (Стоп! Что это я говорю?)~ */ DO ~SetGlobal("PirateTreasure","GLOBAL",2)
~ GOTO 5
  IF ~~ THEN REPLY #16775 /* ~Конечно, ты в любой момент можешь пойти со мной.~ */ DO ~SetGlobal("PirateTreasure","GLOBAL",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #16776 /* ~Если ты так хочешь, думаю, самое время попрощаться.~ */
  IF ~~ THEN DO ~AddJournalEntry(27418,QUEST_DONE)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1
  SAY #16777 /* ~Это верное решение, <GIRLBOY>, но теперь нам следует поговорить о том, кто займет место лидера. Думаю, сейчас самое время внести изменения.~ */
  IF ~~ THEN DO ~AddJournalEntry(27418,QUEST_DONE)
~ EXIT
END

IF WEIGHT #5 ~  Global("DORN_SAFANA_DIALOG1","GLOBAL",1)
~ THEN BEGIN 7 // from:
  SAY #28342 /* ~Ох, Дорн, кажется, ты действительно пережил кучу неприятностей.~ */
  IF ~~ THEN DO ~SetGlobal("DORN_SAFANA_DIALOG1","GLOBAL",2)
~ EXTERN ~DORNJ~ 72
END

IF ~~ THEN BEGIN 8 // from:
  SAY #28343 /* ~Да ладно тебе, наверняка, ты уже дошел до того момента, когда не станешь возражать против некоторых земных благ?~ */
  IF ~~ THEN EXTERN ~DORNJ~ 73
END

IF ~~ THEN BEGIN 9 // from:
  SAY #28344 /* ~Я, ну, если ты... я... ладно. <CHARNAME>, может, пойдем дальше? Пожалуйста?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30401 /* ~Обычно я избегаю соблазна предать своих спутников... кроме тех случаев, когда не могу перед этим устоять.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 103
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30548 /* ~Послушай, я лишь сказала, что мне нравятся два типа мужчин, иноземные и...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 154
END

IF ~~ THEN BEGIN 12 // from:
  SAY #30401 /* ~Обычно я избегаю соблазна предать своих спутников... кроме тех случаев, когда не могу перед этим устоять.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 194
END

IF ~~ THEN BEGIN 13 // from:
  SAY #30548 /* ~Послушай, я лишь сказала, что мне нравятся два типа мужчин, иноземные и...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 245
END
