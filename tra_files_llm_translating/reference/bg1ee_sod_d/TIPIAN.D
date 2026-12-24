// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TIPIAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TIPIAN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18735 /* ~Что происходит? Ты не из наших похитителей...~ */
  IF ~~ THEN REPLY #18736 /* ~Нет, не из них. Выбирайтесь на поверхность и бегите, пока еще есть время. Я разберусь тут с оставшимися стражниками.~ */ GOTO 1
  IF ~~ THEN REPLY #18737 /* ~Нет, не из них. Что это за место и кто держит вас здесь в таких ужасных условиях?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18739 /* ~Благодарю тебя, незнаком<MALEFEMALE>, каждой частичкой силы, что еще осталась во мне. Я не видел дневного света уже почти целый год.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18741 /* ~Маг Даваэорн. Он поработил нас и заставил жить подобно крысам в этих грязных пещерах и норах. А ради чего? Чтобы добывать железо, как будто это последнее, что осталось в недрах Королевств. Я бы собственноручно оторвал ему голову, будь у меня силы.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #18745 /* ~Я больше не могу говорить с тобой. Я чувствую, что Даваэорн не спускает с меня глаз.~ */
  IF ~~ THEN EXIT
END
