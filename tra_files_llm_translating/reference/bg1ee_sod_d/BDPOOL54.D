// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL54.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL54~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #63294 /* ~Что тебе надо, риввин?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #63295 /* ~Твои слова резки и неприятны.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #63296 /* ~Найди наших детей или пострадаешь от последствий.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #63297 /* ~Вам повезло, что вы живы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #63298 /* ~Вы ходите в нашем мире. Не забывайте об этом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #63299 /* ~Брось нам вызов, и мы убьем тебя, не раздумывая.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #63300 /* ~Эти освободители просто жалки.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #63301 /* ~Ваше оружие грубое и тупое. Как поверхностники вообще выживают?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #63302 /* ~Ты осмеливаешься смотреть на меня, слизняк?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #63303 /* ~Вы знаешь, что должен делать? Я бы поторопилась на твоём месте.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #63304 /* ~Кончай тратить время.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #63305 /* ~Слабо верится в твою способность исполнить задачу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
Race(Player1,ELF)
~ THEN BEGIN 12 // from:
  SAY #63306 /* ~Ты осмеливаешься говорить со мной, глупец? Проваливай на поверхность, резвиться среди своих пушистых деревьев.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
!Race(Player1,ELF)
~ THEN BEGIN 13 // from:
  SAY #63305 /* ~Слабо верится в твою способность исполнить задачу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
Race(Player1,ELF)
~ THEN BEGIN 14 // from:
  SAY #63307 /* ~Эльф смеет обращаться к дроу? Проваливай с глаз моих, пока я тебя не прикончила.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
Race(Player1,ELF)
~ THEN BEGIN 15 // from:
  SAY #63304 /* ~Кончай тратить время.~ */
  IF ~~ THEN EXIT
END
