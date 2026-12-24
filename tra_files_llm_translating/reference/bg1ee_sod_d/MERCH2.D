// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERCH2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERCH2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #3629 /* ~Эй, ты похоже любишь приключения. Значит, тебе нужно новое снаряжение? Мои цены могут показаться слишком высокими, но нехватка железа дает о себе знать, так что я ничего не могу с этим поделать.~ */
  IF ~~ THEN REPLY #15290 /* ~Покажите мне свои товары.~ */ DO ~StartStore("sto4901",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15291 /* ~Сегодня мне ничего не нужно.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6298 /* ~Я много чего слышал в последнее время. Железа, похоже, не достать, а всё из-за бандитов и плохой руды из Нашкеля. Кажется, между Вратами Балдура и Амном назревает конфликт. Я даже не удивлюсь, если между ними вспыхнет война.~ */
  IF ~~ THEN JOURNAL #27264 /* ~Неприятности в регионе
Под воздействием очарования торговец рассказал мне что-то невнятное о нехватке железа, бандитах и возможной войне.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9165 /* ~Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END
