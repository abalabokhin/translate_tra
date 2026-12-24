// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDBFORT7.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDBFORT7~

IF ~  RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #62970 /* ~Как здесь идут дела? Напряженность, похоже, выше чем обычно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #62973 /* ~Освободителям лучше понадеяться не встречаться с лезвием моего клинка.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #62975 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
~ THEN BEGIN 3 // from:
  SAY #62976 /* ~Если мы не остановим освободителей здесь, неизвестно, как далеко они продвинутся. Наши припасы могут обеспечить их на недели или месяцы. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #62977 /* ~Я знаю, некоторые говорят, что тебе нельзя доверять, но я думаю, что ты здесь, чтобы помочь нам. Я отказываюсь верить слухам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #62979 /* ~Я знаю, кто ты, и предпочел бы не говорить с тобой. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 6 // from:
  SAY #62982 /* ~Я поминаю тех, кто пал от рук освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,8)
~ THEN BEGIN 7 // from:
  SAY #62983 /* ~Присоединись к каравану, говорили они. Посмотришь Фаэрун, говорили они. Нужно было идти в моряки.~ */
  IF ~~ THEN EXIT
END
