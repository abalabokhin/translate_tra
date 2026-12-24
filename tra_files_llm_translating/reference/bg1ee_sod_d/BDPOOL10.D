// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL10.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL10~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #62791 /* ~Кто поможет нам начать новую жизнь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #62792 /* ~Я потерял все, когда наемники-освободители захватили мою деревню. Они забрали все, что хотели и сожгли остальное.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #62793 /* ~Я чудом избежал смерти.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #62794 /* ~Совет Четверых должен защищать нас. Где защита? Где?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #62795 /* ~Может нам взять всё, что нужно, как освободителям? Совет не оставляет нам выбора!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #62796 /* ~Мне не за что жить. Герцоги должны выйти и показать нам, что в этом мире ещё есть надежда.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #62797 /* ~Кулак не сможет защищать Совет от нас вечно! К нам прислушаются!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #62798 /* ~Герцоги хоть знают, что мы здесь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #62799 /* ~Почему герцоги живут во дворце, пока мы спим на кучах угля, а? Ответьте мне!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #62800 /* ~Почему бы Пламенному Кулаку не выступить против Освободителей прямо сейчас? Этих фанатиков нужно остановить!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #62801 /* ~Я не понимаю, чего хотят освободители. Они сказали, что обнародуют свой грандиозный план. Мне плевать, что они задумали... я сбежал при первой возможности.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #62802 /* ~Кто-то должен услышать нас! Кто-то должен помочь нам!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #62803 /* ~Мы проделали долгий путь к Вратам Балдура. Теперь мы здесь, и никто не хочет нам помочь. Железный Трон переполнен, нам некуда идти.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #62804 /* ~У меня нет никаких знакомых готовых меня приютить. Где я должен спать сегодня?~ */
  IF ~~ THEN EXIT
END
