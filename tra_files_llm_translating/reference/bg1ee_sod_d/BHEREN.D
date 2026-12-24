// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BHEREN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BHEREN~

IF ~  NumTimesTalkedTo(0)
ReputationGT(Player1,14)
~ THEN BEGIN 0 // from:
  SAY #15132 /* ~Проклятая кошка! Я думал, Петрин заберет с собой эту тварь, но в жизни так просто не бывает, верно?~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26879 /* ~Кошка Петрин
Сегодня я заходил домой к Берену во Вратах Балдура. Он был очень раздражен из-за кошки, которая шныряет вокруг, и упомянул о какой-то девочке по имени Петрин.~ */ EXIT
END

IF ~  NumTimesTalkedTo(0)
ReputationLT(Player1,15)
~ THEN BEGIN 1 // from:
  SAY #15133 /* ~Проклятая кошка! Я отдам тебе свой собственный плащ, если ты убьешь эту противную тварь.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26880 /* ~Кошка Петрин
Сегодня я заходил домой к Берену во Вратах Балдура. Он предложил мне свой пресловутый плащ, если я избавлю его от одной надоедливой кошки...~ */ EXIT
END

IF ~  ReputationLT(Player1,8)
Dead("PetrinesCat")
Global("HelpBheren","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15134 /* ~Я не из тех, кто часто держит свое слово, но ты не поверишь, как я рад избавиться от этой ошалелой кошки! Вот, возьми мой плащ и можешь идти на все четыре стороны.~ */
  IF ~~ THEN DO ~EraseJournalEntry(26881)
EraseJournalEntry(26879)
EraseJournalEntry(26880)
SetGlobal("HelpBheren","GLOBAL",1)
AddexperienceParty(400)
GiveItem("CLCK01",LastTalkedToBy)
~ SOLVED_JOURNAL #26882 /* ~Кошка Петрин
Я показал Берену, что точно знаю, как можно решить любую проблему. Он был рад избавиться от этой надоедливой кошки Ангел.~ */ EXIT
END

IF ~  ReputationGT(Player1,7)
Dead("PetrinesCat")
Global("HelpBheren","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15135 /* ~Тебе взбрело в голову, что я говорил серьезно, да? Проклятье, теперь вот ищи мою племянницу Петрин и рассказывай ей, что ее вонючая кошка мертва, потому что я этого делать не собираюсь!~ */
  IF ~~ THEN DO ~EraseJournalEntry(26881)
EraseJournalEntry(26879)
EraseJournalEntry(26880)
SetGlobal("HelpBheren","GLOBAL",1)
AddexperienceParty(400)
ReputationInc(-1)
~ SOLVED_JOURNAL #26882 /* ~Кошка Петрин
Я показал Берену, что точно знаю, как можно решить любую проблему. Он был рад избавиться от этой надоедливой кошки Ангел.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15136 /* ~С тех пор, как Петрин сбежала, моя жизнь превратилась в сущий ад из-за тебя и этой кошки. Убирайся к дьяволу!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HelpBheren","GLOBAL",1)
~ THEN BEGIN 5 // from:
  SAY #15137 /* ~Как же здесь тихо без этой долбаной кошки. Я даже почти скучаю по ней...~ */
  IF ~~ THEN EXIT
END
