// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MCOOK5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MCOOK5~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7634 /* ~Эй, ты! Это МОЯ кухня, и я не люблю лицезреть на ней кого-то еще, так что убирайся!~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7635 /* ~Разве я не велел тебе убираться? Я не желаю видеть тебя на моей кухне, или ты не можешь вбить это в свою тупую башку?~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #7636 /* ~Снова ты. Во имя когтей Амберли, я больше не могу терпеть эти вторжения. Убирайся из моей кухни и держись отсюда подальше!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7637 /* ~Я простой повар, что я могу знать?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9183 /* ~Вон! И никогда больше не омрачай мой порог своим присутствием!~ */
  IF ~~ THEN EXIT
END
