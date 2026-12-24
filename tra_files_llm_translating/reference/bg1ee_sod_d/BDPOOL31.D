// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL31.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL31~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63060 /* ~Жуткая битва. Все кончено, но боюсь, дальше будет хуже.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63061 /* ~Мои раны ничто по сравнению с теми, что я нанес.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63062 /* ~Спасибо богам за то, что они с нами! ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63063 /* ~Форт в безопасности. Я знал, что мы справимся. Ну, я была почти уверен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63064 /* ~Поход отступает, они оставили разное полезное оборудование.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63065 /* ~Ты определенно переломил ход битвы. Благодарю тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63066 /* ~Мой меч сломался во время боя! К счастью, у меня был запасной клинок.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63067 /* ~Я буду рассказывать внукам, как сражался при Бриджфорте.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63068 /* ~Пумаю, полезно иметь опытного искателя приключений на своей стороне.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63069 /* ~Я ранен, но выжил.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63070 /* ~Победа! Мы отстояли Бриджфорт!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63071 /* ~Кхалид привел нас к победе. Хотя, ты тоже помог.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63072 /* ~Пламеный Кулак прорвался к нам во время битвы.Это почти искупило их высокомерие.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63073 /* ~Все закончилось быстрее, чем я ожидал.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63074 /* ~Нет времени на болтовню - я должен помочь раненым~ */
  IF ~~ THEN EXIT
END
