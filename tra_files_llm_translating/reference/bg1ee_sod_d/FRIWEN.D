// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FRIWEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FRIWEN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #1464 /* ~Джахейра и Кхалид — единственные порядочные клиенты, которые были у нас за последнее время.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #1465 /* ~У меня будет мало чаевых, если не перестанешь меня отвлекать.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(3)
~ THEN BEGIN 2 // from:
  SAY #1466 /* ~Отстань, мне нужно работать.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6940 /* ~Я не сую нос в дела клиентов. Так чаевых больше.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9020 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END
