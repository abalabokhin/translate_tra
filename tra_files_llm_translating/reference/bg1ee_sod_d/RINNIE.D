// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RINNIE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RINNIE~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN BEGIN 0 // from:
  SAY #15138 /* ~Пожалуйста, не мешай мне. Я жду вдохновения.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  NumberOfTimesTalkedTo(0)
ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN BEGIN 1 // from:
  SAY #15139 /* ~Я собираюсь сочинить балладу о Ручье Единорога в Высоком Лесу. И мне хотелось бы использовать более надежные источники, чем народные сказания и слухи. Если во время путешествий тебе когда-нибудь попадется подлинная история о Ручье Единорога, я буду рада ее заполучить.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27415 /* ~Просьба барда
Ринни, бард и исполнительница баллад, живущая во Вратах Балдура, попросила меня принести ей «Историю Ручья Единорога», если такая книга попадется мне в странствиях. Ринни можно найти в одном из домов, расположенных возле дворца.~ */ EXIT
END

IF WEIGHT #5 /* Triggers after states #: 6 4 3 even though they appear after this state */
~  Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15140 /* ~Привет. Ну что, удалось найти что-нибудь существенное о Ручье Единорога?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  PartyHasItem("BOOK55")
ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15141 /* ~«История Ручья Единорога»... Какой превосходный экземпляр! Ты даже не представляешь, как я благодарна тебе за это. Вот, один мой друг дал мне этот магический свиток, но я им так и не воспользовалась.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27415)
TakePartyItem("BOOK55")
GiveItem("SCRL08",LastTalkedToBy)
SetGlobal("HelpRinnie","GLOBAL",1)
AddexperienceParty(900)
~ SOLVED_JOURNAL #27416 /* ~Просьба барда
Мне от этой книги проку никакого, так что «Историю Ручья Единорога» я отдал Ринни.~ */ EXIT
END

IF WEIGHT #3 ~  False()
~ THEN BEGIN 4 // from:
  SAY #15142 /* ~Обязательно досаждать мне, когда я пытаюсь сосредоточиться?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 6 even though they appear after this state */
~  True()
~ THEN BEGIN 5 // from:
  SAY #15143 /* ~«Ручья прозрачные воды,
Сквозь леса протекают они,
И поят единорогов,
Грациозно лежащих в тени...»~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  PartyHasItem("BOOK55")
ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
Global("HelpRinnie","GLOBAL",0)
~ THEN BEGIN 6 // from:
  SAY #15144 /* ~«История Ручья Единорога»... Интересно... Дам тебе за нее 80 золотых.~ */
  IF ~~ THEN DO ~EraseJournalEntry(27415)
TakePartyItem("BOOK55")
SetGlobal("HelpRinnie","GLOBAL",1)
AddexperienceParty(900)
GiveGoldForce(80)
~ SOLVED_JOURNAL #27416 /* ~Просьба барда
Мне от этой книги проку никакого, так что «Историю Ручья Единорога» я отдал Ринни.~ */ EXIT
END
