// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FARM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FARM2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 3 2 even though they appear after this state */
~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #334 /* ~Этот проклятый тупой торговец хочет 30 золотых за обычный железный плуг! Ни разу за всю жизнь не слышал ничего подобного!~ */
  IF ~~ THEN JOURNAL #3698 /* ~Изделия из железа становятся крайне дорогими.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 2 even though they appear after this state */
~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #335 /* ~Кузница скоро закроется из-за недостатка руды. Негде будет подковать лошадей.~ */
  IF ~~ THEN JOURNAL #5814 /* ~Нехватка железа и саботаж повлияли на всю торговлю. Цены растут, а товаров не хватает. Многие встревожены.~ */ EXIT
END

IF WEIGHT #0 ~  ReactionLT(LastTalkedToBy(Myself),NEUTRAL_LOWER)
~ THEN BEGIN 2 // from:
  SAY #336 /* ~Некогда мне с тобой трепаться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6140 /* ~Я всего лишь простой фермер и почти ничего не знаю.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #6141 /* ~Я слышал, шахты снова работают.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8984 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
