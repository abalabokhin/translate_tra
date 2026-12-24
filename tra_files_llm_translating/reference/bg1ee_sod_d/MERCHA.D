// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERCHA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERCHA~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #3661 /* ~Дела идут хуже некуда из-за проблем с бандитами по всему Прибрежному Пути.~ */
  IF ~~ THEN REPLY #15288 /* ~Покажи, что у тебя есть на продажу.~ */ DO ~StartStore("sto4905",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15289 /* ~Прямо сейчас я не хочу ничего покупать.~ */ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  RandomNum(2,2)
~ THEN BEGIN 1 // from:
  SAY #3691 /* ~Я хоть и торговец, но не слабак. Лучше не связывайся со мной. Я НЕ ШУЧУ! Когда я называю цену, ты покупаешь, и никакого бартера или прочего дерьма. ТЕБЕ ПОНЯТНО?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6297 /* ~Я много чего слышал в последнее время. Железа, похоже, не достать, а всё из-за бандитов и плохой руды из Нашкеля. Кажется, между Вратами Балдура и Амном назревает конфликт. Я даже не удивлюсь, если между ними вспыхнет война.~ */
  IF ~~ THEN JOURNAL #7082 /* ~Под воздействием очарования торговец рассказал мне что-то невнятное о нехватке железа, бандитах и возможной войне.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9166 /* ~Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END
