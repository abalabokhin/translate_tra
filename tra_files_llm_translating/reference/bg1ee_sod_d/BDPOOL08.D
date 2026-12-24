// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL08.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL08~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62763 /* ~Говорю тебе, я невиновен. Невиновен! Поверь мне!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62764 /* ~Это был не я, это был одноногий человек!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62765 /* ~Да, я сделал это. Ты бы сделал тоже самое.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62766 /* ~Сейчас день или ночь? Как же давно я видел солнечный свет...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62767 /* ~Еда здесь ужасная, но она лучше, чем я обычно ем. Я заглядываю сюда так часто как могу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62768 /* ~Вам не закрыть меня навсегда!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62769 /* ~Подойди ближе. Еще ближе. Еще чуть-чуть ближе...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62770 /* ~Я совершил преступление и буду отбывать срок. Но он не должен так говорить..~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62771 /* ~Вытащи меня из этой адской дыры!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62772 /* ~Чего ты хочешь? Я сейчас немного занят.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62773 /* ~Не пялься на меня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62774 /* ~Когда я выйду отсюда, я брошу преступную жизнь и стану бардом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62775 /* ~Я предложил судье взятку и он увеличил мой срок. Куда катиться мир, спрашивается?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62776 /* ~Оставь меня в покое!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62777 /* ~Я слышал слухи, родич Саревока. Убирайся, мне нечего сказать тебе.~ */
  IF ~~ THEN EXIT
END
