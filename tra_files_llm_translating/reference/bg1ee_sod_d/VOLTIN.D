// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : VOLTIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~VOLTIN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15329 /* ~Хм, какая наглость с твоей стороны подглядывать за дамой, когда она меняет облик. Меня зовут Волтинабулаи... но можешь называть меня Волтин, если желаешь.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15332 /* ~В этих местах обитает один паршивый старый маг. Его зовут Гервисс, и по ночам он скрывается в округе, заглядывая к жителям в окна. Похоже, ты разделяешь с ним это «увлечение», поэтому могу ли я предположить, что вы с ним близкие знакомые?..~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27226 /* ~Лаэрта и Луиза
Друидка Волтин, способная менять внешность, утверждает, что Гервисс — злобный извращенец, который любит за всеми подглядывать. И хотя мое знакомство с Волтин было не самым удачным, мне кажется, что именно она говорит правду.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 4 3 even though they appear after this state */
~  Global("HelpVoltine","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15334 /* ~У меня не хватает терпения на твои глупые игры.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Dead("Gervisse")
Global("HelpVoltine","GLOBAL",0)
~ THEN BEGIN 3 // from:
  SAY #15335 /* ~Итак, оказывается, ты всё-таки кое-что из себя представляешь. Гервисс, как я и говорила, был паршивым старым магом, и без него в этом городе станет намного спокойнее. Вот, позволь вручить тебе этот жезл в знак... благодарности за оказанную услугу.~ */
  IF ~~ THEN DO ~GiveItem("WAND09",LastTalkedToBy)
SetGlobal("HelpVoltine","GLOBAL",1)
~ EXIT
END

IF WEIGHT #2 ~  False()
~ THEN BEGIN 4 // from:
  SAY #15336 /* ~Тогда ощути на себе ярость Волтин!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  True()
~ THEN BEGIN 5 // from:
  SAY #15337 /* ~Боюсь, больше ты для меня уже ничего не сможешь сделать.~ */
  IF ~~ THEN EXIT
END
