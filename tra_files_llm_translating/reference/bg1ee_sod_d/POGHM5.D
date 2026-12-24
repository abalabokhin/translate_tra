// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POGHM5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POGHM5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 1 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #94 /* ~Рад видеть, что у тебя нашлось время отдать дань уважения мудрому Огме.~ */
  IF ~~ THEN REPLY #15577 /* ~Интересно, какие услуги могут предложить в этом Храме Мудрости?~ */ DO ~StartStore("tem2601",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15578 /* ~Всего тебе хорошего.~ */ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6364 /* ~Хочешь, я прочитаю тебе проповедь о мудрости Огмы, <BROTHERSISTER>? Нет? Что ж, может быть, в другой раз.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9108 /* ~Будет мудро с твоей стороны удалиться. Немедленно.~ */
  IF ~~ THEN EXIT
END
