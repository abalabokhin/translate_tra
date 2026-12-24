// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FULLER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FULLER~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 7 6 5 4 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #16012 /* ~Ух, сколько же медовухи мы вчера попили. Этот Халл здорово набрался. А утром бедняге пришлось идти охранять ворота. Даже не знаю, как это у него получится... Ну да ладно, что я могу для тебя сделать?~ */
  IF ~  Global("OHHullInProgress","GLOBAL",1)
!Global("HelpHull","GLOBAL",1)
~ THEN REPLY #16014 /* ~Да, медовуха объясняет, почему Халл забыл взять свой меч сегодня утром. Он отправил меня за ним.~ */ GOTO 1
  IF ~~ THEN REPLY #16013 /* ~На самом деле, ничего. Я просто осматриваюсь.~ */ GOTO 2
  IF ~  Global("HelpFuller","GLOBAL",0)
~ THEN REPLY #16017 /* ~Мне просто интересно, есть ли у тебя какие-нибудь поручения, которые я могу выполнить.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #16015 /* ~Конечно, конечно. Он должен быть вон там, в сундуке у правой стены.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #16016 /* ~Да, ну ладно, но не думай, если у меня болит голова, это еще не значит, что я не слежу за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #16018 /* ~Поручения? Да, есть. Мне нужна связка арбалетных стрел. Если сможешь достать их в гостинице Винтропа, я возмещу твои... Ну ладно, я накину еще несколько монет, только перестань на меня так смотреть.~ */
  IF ~~ THEN DO ~SetGlobal("HelpFuller","GLOBAL",2)
AddJournalEntry(27109,QUEST)
~ EXIT
END

IF WEIGHT #0 ~  !PartyHasItem("BOLT01")
Global("HelpFuller","GLOBAL",2)
~ THEN BEGIN 4 // from:
  SAY #16020 /* ~Что, нет арбалетных стрел? Почему они позволяют Гориону приводить сюда таких детей, как ты, не понимаю.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Global("HelpFuller","GLOBAL",2)
~ THEN BEGIN 5 // from:
  SAY #16021 /* ~Спасибо, кроха. Я слышал, говорят, ты скоро покинешь это место. Будь осторожнее там, ладно? Вот, позволь дать тебе этот кинжал. Однажды, много лет назад мой отец убил им хобгоблина. Воткнул прямо в спину, точно тебе говорю. Это, конечно, не меч, но в случае чего пригодится. Береги себя.~ */
  IF ~~ THEN DO ~AddexperienceParty(50)
TakePartyItem("BOLT01")
GiveItem("DAGG02",LastTalkedToBy)
SetGlobal("HelpFuller","GLOBAL",1)
EraseJournalEntry(27109)
AddJournalEntry(27110,QUEST_DONE)
~ EXIT
END

IF WEIGHT #2 ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Global("HelpFuller","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #16022 /* ~А вот и вымогате<SONDAUGHTER>. Положи в свой кошелек несколько монет.~ */
  IF ~~ THEN DO ~TakePartyItem("BOLT01")
AddexperienceParty(50)
GivePartyGold(10)
SetGlobal("HelpFuller","GLOBAL",1)
EraseJournalEntry(27109)
AddJournalEntry(27111,QUEST_DONE)
~ EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 7 // from:
  SAY #16033 /* ~Это Кендлкип, малявка! Такие вещи здесь не допускаются.~ */
  IF ~~ THEN EXIT
END
