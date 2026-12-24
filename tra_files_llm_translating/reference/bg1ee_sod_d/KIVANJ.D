// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KIVANJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KIVANJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 5 4 3 2 even though they appear after this state */
~  HappinessLT(Myself,-290)
~ THEN BEGIN 0 // from:
  SAY #16635 /* ~Я рад избавиться от твоего общества, мерзав<PRO_MALEFEMALE>. Подними оружие, чтобы я мог очистить этот мир от твоего зла!~ */
  IF ~~ THEN DO ~LeaveParty()
Enemy()
~ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 3 2 even though they appear after this state */
~  False()
~ THEN BEGIN 1 // from:
  SAY #16636 /* ~Самое время нам пойти разными путями. Может, еще встретимся.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("KivanP")
~ EXIT
END

IF WEIGHT #0 ~  GlobalTimerExpired("Kivan","GLOBAL")
!AreaCheck("ar1900")
!AreaCheck("ar1901")
!AreaCheck("ar1902")
!AreaCheck("ar1903")
!AreaCheck("ar1904")
!AreaCheck("ar1905")
!AreaCheck("ar1906")
!AreaCheck("ar1907")
Global("Chapter","GLOBAL",1)
Global("FindBandits","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #17225 /* ~Я помню твое обещание помочь мне в поисках бандитов и их лагеря. Пожалуйста, поторопись, или мне придется искать помощь в другом месте.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kivan","GLOBAL",TWENTY_DAYS)
SetGlobal("FindBandits","GLOBAL",1)
~ EXIT
END

IF WEIGHT #1 ~  GlobalTimerExpired("Kivan","GLOBAL")
!AreaCheck("ar1900")
!AreaCheck("ar1901")
!AreaCheck("ar1902")
!AreaCheck("ar1903")
!AreaCheck("ar1904")
!AreaCheck("ar1905")
!AreaCheck("ar1906")
!AreaCheck("ar1907")
Global("Chapter","GLOBAL",2)
Global("FindBandits","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #17225 /* ~Я помню твое обещание помочь мне в поисках бандитов и их лагеря. Пожалуйста, поторопись, или мне придется искать помощь в другом месте.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kivan","GLOBAL",FOURTEEN_DAYS)
SetGlobal("FindBandits","GLOBAL",1)
~ EXIT
END

IF WEIGHT #2 ~  GlobalTimerExpired("Kivan","GLOBAL")
!AreaCheck("ar1900")
!AreaCheck("ar1901")
!AreaCheck("ar1902")
!AreaCheck("ar1903")
!AreaCheck("ar1904")
!AreaCheck("ar1905")
!AreaCheck("ar1906")
!AreaCheck("ar1907")
Global("Chapter","GLOBAL",3)
Global("FindBandits","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #17225 /* ~Я помню твое обещание помочь мне в поисках бандитов и их лагеря. Пожалуйста, поторопись, или мне придется искать помощь в другом месте.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Kivan","GLOBAL",SEVEN_DAYS)
SetGlobal("FindBandits","GLOBAL",1)
~ EXIT
END

IF WEIGHT #3 ~  GlobalTimerExpired("Kivan","GLOBAL")
!AreaCheck("ar1900")
!AreaCheck("ar1901")
!AreaCheck("ar1902")
!AreaCheck("ar1903")
!AreaCheck("ar1904")
!AreaCheck("ar1905")
!AreaCheck("ar1906")
!AreaCheck("ar1907")
GlobalLT("Chapter","GLOBAL",4)
Global("FindBandits","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #17226 /* ~Боюсь, я должен уйти. Мне надо заняться срочными делами, и я больше не могу ждать. Всего хорошего.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #28174 /* ~Это ты ко мне в таком тоне обратился?!~ [NEE2I] */
  IF ~~ THEN EXTERN ~NEMEKLIN~ 6
END

IF ~~ THEN BEGIN 7 // from:
  SAY #28336 /* ~Месть — сильный мотиватор. Мы не такие уж и разные, Дорн. Мне не нравятся твои методы, но, возможно, будет правильно помочь тебе отомстить.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 58
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30385 /* ~Следи за своим языком, полуорк.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 95
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30532 /* ~Я не говорил ничего...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 146
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30385 /* ~Следи за своим языком, полуорк.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 186
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30532 /* ~Я не говорил ничего...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 237
END

IF ~~ THEN BEGIN 12 // from:
  SAY #32784 /* ~Я долго ждал этого момента, Тазок.~ */
  IF ~~ THEN EXTERN ~TAZOK~ 34
END

IF ~~ THEN BEGIN 13 // from:
  SAY #32786 /* ~Ты убил мою возлюбленную.~ */
  IF ~~ THEN EXTERN ~TAZOK~ 35
END

IF ~~ THEN BEGIN 14 // from:
  SAY #32788 /* ~Ты даже не помнишь ее имени? Ты пытал ее и смеялся, когда жизнь остановилась в ее прекрасных серых глазах!~ */
  IF ~~ THEN EXTERN ~TAZOK~ 36
END

IF ~~ THEN BEGIN 15 // from:
  SAY #32790 /* ~Я вернулся отомстить за мою Дехериану, тварь, чтобы ее дух мог упокоиться с миром!~ */
  IF ~~ THEN EXTERN ~TAZOK~ 37
END

IF ~~ THEN BEGIN 16 // from:
  SAY #32792 /* ~ЗА ДЕХЕРИАНУ!~ */
  IF ~~ THEN DO ~EndCutSceneMode()
SetGlobal("FindBandits","GLOBAL",2)
ActionOverride("Tazok",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 17 // from:
  SAY #32793 /* ~Тогда беги, но не думай, что это конец, Тазок! Я ЕЩЕ отомщу!~ */
  IF ~~ THEN DO ~AddJournalEntry(32894,QUEST_DONE)
EraseJournalEntry(27212)
EraseJournalEntry(32760)
ChangeEnemyAlly("tazok",NEUTRAL)
SetGlobal("JoinedBandits","GLOBAL",0)
SetGlobal("FoughtTazok","GLOBAL",1)
ActionOverride("Bandit2",Enemy())
ActionOverride("Bandit4",Enemy())
ActionOverride("Bandcap",Enemy())
ActionOverride("Teven",Enemy())
ActionOverride("Raiken",Enemy())
ActionOverride("Banditcr",Enemy())
ActionOverride("Tazok",EscapeArea())
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
  IF ~  Global("bd_kivans_revenge","GLOBAL",1)
~ THEN DO ~AddJournalEntry(32893,QUEST_DONE)
EraseJournalEntry(27212)
EraseJournalEntry(32760)
ChangeEnemyAlly("tazok",NEUTRAL)
SetGlobal("JoinedBandits","GLOBAL",0)
SetGlobal("FoughtTazok","GLOBAL",1)
ActionOverride("Bandit2",Enemy())
ActionOverride("Bandit4",Enemy())
ActionOverride("Bandcap",Enemy())
ActionOverride("Teven",Enemy())
ActionOverride("Raiken",Enemy())
ActionOverride("Banditcr",Enemy())
ActionOverride("Tazok",EscapeArea())
~ UNSOLVED_JOURNAL #27470 /* ~Тайная база?
Тазок собирается посетить какие-то шахты, где он, скорее всего, отчитывается перед настоящим главарем бандитов.~ */ EXIT
END
