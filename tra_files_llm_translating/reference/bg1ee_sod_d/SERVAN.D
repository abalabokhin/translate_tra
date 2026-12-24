// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SERVAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SERVAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #7480 /* ~Прошу прощения, но у меня много дел.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #7481 /* ~Приветствую, <SIRMAAM>. Я вас знаю? Могу ли я поинтересоваться, кто вы?~ */
  IF ~~ THEN REPLY #7485 /* ~Нет, не можешь.~ */ GOTO 2
  IF ~~ THEN REPLY #7486 /* ~Да, конечно. Я убийца, причем из числа самых ужасных, так что, если не будешь вести себя тихо, мне придется тебя убить.~ */ GOTO 3
  IF ~~ THEN REPLY #7487 /* ~Меня пригласил твой хозяин. А теперь, прошу меня извинить, но мне нужно идти.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #7482 /* ~Эм, ладно.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #7483 /* ~Л-ладно, пожалуйста, не трогай меня, я всего лишь ничтожный слуга. Я не доставлю никаких проблем.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #7484 /* ~Хм, не помню, чтобы мой господин... Ну да ладно, прошу прощения, что побеспокоил вас.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #7488 /* ~Думаю, вы, <SIRMAAM>, лучше моих прежних хозяев!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #9088 /* ~Не сочти за грубость, но тебе лучше убраться немедленно.~ */
  IF ~~ THEN EXIT
END
