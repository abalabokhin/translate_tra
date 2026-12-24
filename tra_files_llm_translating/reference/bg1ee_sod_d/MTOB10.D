// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOB10.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOB10~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8803 /* ~Добро пожаловать в мой дом. Я бы предложил тебе выпить, но времена нынче трудные.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8804 /* ~Пожалуйста, оставь мои скудные пожитки там, где они есть. Нам и так живется несладко, почти ничего не осталось.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8806 /* ~Я не часто выхожу из дома, поэтому мало знаю о том, что происходит в городе. Почему бы тебя не взять этот золотой и не пойти повеселиться на рыночной площади? Там можно найти себе занятие, это уж точно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9181 /* ~Мои двери отныне закрыты для таких, как ты!~ */
  IF ~~ THEN EXIT
END
