// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POGHM4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POGHM4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3344 /* ~Плохо себя чувствуешь? На мой взгляд, ты выглядишь вполне нормально, но никогда нельзя знать наверняка. Тебе нужны какие-нибудь зелья или что-то подобное?~ */
  IF ~~ THEN REPLY #3345 /* ~Нет, спасибо, извини за беспокойство.~ */ EXIT
  IF ~~ THEN REPLY #3346 /* ~Да, это было бы очень любезно с твоей стороны.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #3347 /* ~Хорошо, тогда возьми это зелье.~ */
  IF ~~ THEN DO ~GiveItem("POTN08",LastTalkedToBy)
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #6362 /* ~Хочешь, я прочитаю тебе проповедь о мудрости Огмы, <BROTHERSISTER>? Нет? Что ж, может быть, в другой раз.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  True()
~ THEN BEGIN 3 // from:
  SAY #6363 /* ~Я очень занят с пациентами и вынужден попросить тебя освободить помещение.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9109 /* ~Будет мудро с твоей стороны удалиться. Немедленно.~ */
  IF ~~ THEN EXIT
END
