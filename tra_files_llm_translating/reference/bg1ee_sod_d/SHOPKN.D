// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOPKN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOPKN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #361 /* ~Ищешь небольшую подработку на стороне, <GIRLBOY>? Я знаком с парнем, который клянется своей бабушкой, что видел зимнего волка на ледяных полях Облачных Вершин. Это было недалеко, к югу отсюда, легкая добыча для умелого меча. Я хорошо заплачу за его шкуру, так что, если добудешь ее, для тебя это будет гарантированная прибыль. Помни об этом в своих путешествиях. Тебя интересует что-нибудь в моем скромном магазине?~ */
  IF ~~ THEN REPLY #15285 /* ~Да, что у тебя есть на продажу?~ */ DO ~StartStore("sto4803",LastTalkedToBy(Myself))
~ UNSOLVED_JOURNAL #27433 /* ~Шкуры зимних волков
В Нашкеле мне попался торговец, который охотно скупает шкуры зимних волков.~ */ EXIT
  IF ~~ THEN REPLY #15286 /* ~Прямо сейчас ничего.~ */ UNSOLVED_JOURNAL #27433 /* ~Шкуры зимних волков
В Нашкеле мне попался торговец, который охотно скупает шкуры зимних волков.~ */ EXIT
END

IF ~  !PartyHasItem("MISC01")
~ THEN BEGIN 1 // from:
  SAY #15371 /* ~Покажи мне золото и можешь брать в этом магазине всё, что угодно.~ */
  IF ~~ THEN REPLY #15372 /* ~Деньги-то у меня есть, а вот найдется ли у тебя то, что мне нужно?~ */ DO ~StartStore("sto4803",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15373 /* ~Прошу прощения, но сегодня я оставлю свои монеты при себе.~ */ EXIT
END

IF ~  PartyHasItem("MISC01")
~ THEN BEGIN 2 // from:
  SAY #8790 /* ~Прекрасная шкура, если я что-нибудь в этом понимаю. Неплохо! Вот достойная цена за нее. С тобой приятно иметь дело.~ */
  IF ~  Global("bd_shopkn_journal_once","locals",0)
~ THEN DO ~SetGlobal("bd_shopkn_journal_once","locals",1)
TakePartyItem("MISC01")
DestroyItem("MISC01")
EraseJournalEntry(27433)
AddJournalEntry(27433,QUEST_DONE)
GiveGoldForce(500)
~ EXIT
  IF ~  GlobalGT("bd_shopkn_journal_once","locals",0)
~ THEN DO ~TakePartyItem("MISC01")
DestroyItem("MISC01")
GiveGoldForce(500)
~ EXIT
END
