// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL11.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL11~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #62812 /* ~Я ждал больше часа!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #62813 /* ~Я слышал, что это лучший магазин во Вратах Балдура. Раз Освободительный поход привел меня в город, я решил проверить.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #62814 /* ~Мне удалось сохранить большую часть своего золота в дороге. Я заслужил эти разгульные траты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #62815 /* ~Когда я думаю о сложившейся ситуации, я плачу. Время идти за покупками.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #62816 /* ~Почему так долго? Люди должны составить свое мнение.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #62817 /* ~Надеюсь, у них не закончились зелья силы каменного великана. Зелья силы штормового великана не подойдут. Это СЛИШКОМ много силы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #62818 /* ~Хотел бы я, чтобы мой друг был здесь. Поход «призвал» его.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #62819 /* ~Давайте, продолжайте движение! Не нарушать очередь!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #62820 /* ~Я занимаю место для другого.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #62821 /* ~Ты герой Врат Балдура? Ну, что, все равно не нарушать очередь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #62822 /* ~Я надеюсь, у них остались мантии моего размера.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #62823 /* ~Мне нужно немного поспать. Я страдаю от жуткой бессоницы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #62824 /* ~У меня ноги отвалятся если я буду стоять и дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #62825 /* ~Халбаззеру нужно нанять барда, который пел бы для нас, пока мы ждем. Или хотя бы пару куртизанок.~ */
  IF ~~ THEN EXIT
END
