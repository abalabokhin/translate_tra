// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HALFEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HALFEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7414 /* ~Народ Галликина не любит тех, кто ворует наше имущество, заработанное потом и кровью. Сдавайся, ворюга!~ */
  IF ~~ THEN REPLY #7416 /* ~Ну же, малыш, дай мне еще один шанс. Что если я предложу тебе вот эти 100 золотых?~ */ GOTO 1
  IF ~~ THEN REPLY #7417 /* ~Могут ли 200 золотых изменить твое мнение насчет всей этой ситуации?~ */ GOTO 1
  IF ~~ THEN REPLY #7418 /* ~Как будто ты сможешь справиться со мной, коротышка. Давай, покажи, на что способен.~ */ DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #7415 /* ~Извини, мы не берем взяток.~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7419 /* ~Вы, искатели приключений, все одинаковые, так что, думаю, единственное, что может тебя заинтересовать — это развалины Моста Фаервайна. Считается, что в руинах хранятся сокровища, но их охраняет племя кобольдов. Эй, <GIRLBOY>, ты окажешь нам большую услугу, если покончишь с этими кобольдами. В последнее время от них много неприятностей.~ */
  IF ~~ THEN EXIT
END
