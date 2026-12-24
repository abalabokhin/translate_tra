// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SCOTTY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SCOTTY~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #11300 /* ~Похоже, природа обделила тебя красотой, да, засран<MALEFEMALE>?~ */
  IF ~~ THEN REPLY #11301 /* ~Выбирай, проглотишь свои слова или свои зубы. Мне без разницы.~ */ GOTO 1
  IF ~~ THEN REPLY #11302 /* ~Ты со мной говоришь?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #11303 /* ~Проглоти мой болт, хамло!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #11304 /* ~Тупица.~ */
  IF ~~ THEN REPLY #11305 /* ~Вы излишне грубы, сэр.~ */ GOTO 3
  IF ~~ THEN REPLY #11306 /* ~Что, в Бороде Улгота принято порой играть со смертью?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #11307 /* ~Даже самый тупой дикарь может понять, когда ему не рады.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #11310 /* ~Ты смеешь оскорблять меня? Тупица, я Скотти МакАверстейн, Повелитель Высокомерия и Супруг Госпожи Маллори, Разрушитель Всего Приятного, Крушитель Чайных Девчачьих Посиделок! Во всех Девяти Кругах Ада не столько ярости, сколько в презрении Скотти!~ */
  IF ~~ THEN EXIT
END
