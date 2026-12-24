// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PHEIRK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PHEIRK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("StartedPheirkasQuest","GLOBAL",0)
!InParty([0.0.0.THIEF_ALL])
~ THEN BEGIN 0 // from:
  SAY #15107 /* ~Хм, я предпочитаю не работать с дилетантами.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("StartedPheirkasQuest","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #15108 /* ~В гостинице Фельдепоста в Берегосте остановился один толстяк по имени Алгернон. У него есть плащ, который он всегда держит при себе, и я хочу попросить тебя, украсть этот плащ и принести мне. Обещаю, награда будет щедрой. И постарайся не убивать его, просто стащи плащ.~ */
  IF ~~ THEN DO ~SetGlobal("StartedPheirkasQuest","GLOBAL",1)
~ UNSOLVED_JOURNAL #27360 /* ~Плащ Алгернона
Фейркас, дворфская воительница из Врат Балдура, попросила меня выполнить то, что я могу назвать лишь секретным заданием. Тучный Алгернон остановится в гостинице Фельдепоста в Берегосте. Он обладает плащом, который Фейркас хотела бы, так скажем, заполучить... Риск, конечно, велик, но и награда, я думаю, будет значительной. Фейркас можно найти в северо-западной части города.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 5 4 3 even though they appear after this state */
~  Global("StartedPheirkasQuest","GLOBAL",1)
Global("HelpPheirkas","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15109 /* ~Плащ Алгернона при тебе?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
PartyHasItem("CLCK08")
~ THEN BEGIN 3 // from:
  SAY #15110 /* ~О, большое спасибо. Вот 150 золотых за твои труды.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27360)
SetGlobal("HelpPheirkas","GLOBAL",1)
TakePartyItem("CLCK08")
AddexperienceParty(200)
GiveGoldForce(150)
~ SOLVED_JOURNAL #27361 /* ~Плащ Алгернона
Фейркас неплохо заплатила за совершенную мной кражу.~ */ EXIT
END

IF WEIGHT #3 ~  ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
PartyHasItem("CLCK08")
~ THEN BEGIN 4 // from:
  SAY #15111 /* ~О, мне нравится твой стиль работы. Вот 200 золотых за твои труды.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27360)
SetGlobal("HelpPheirkas","GLOBAL",1)
TakePartyItem("CLCK08")
AddexperienceParty(300)
GivePartyGold(200)
~ SOLVED_JOURNAL #27361 /* ~Плащ Алгернона
Фейркас неплохо заплатила за совершенную мной кражу.~ */ EXIT
END

IF WEIGHT #4 ~  False()
~ THEN BEGIN 5 // from:
  SAY #15112 /* ~Проклятье, я ожидала от тебя более пассивно-агрессивного поведения.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  True()
~ THEN BEGIN 6 // from:
  SAY #15113 /* ~Как тебе мой новый плащ?~ */
  IF ~~ THEN EXIT
END
