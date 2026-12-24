// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL14.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL14~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #62848 /* ~Ты смешной~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #62849 /* ~Мне нельзя говорить с незнакомцамы, но ты слишком интересный.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #62850 /* ~Говорят ты герой. А я могу быть героем?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #62851 /* ~Когда я вырасту, у меня будет свой магазин сладостей!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #62853 /* ~В городе столько народу теперь. И пахнет как от ног.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #62854 /* ~У тебя есть меч? А мне нельзя играть с мечами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #62855 /* ~Мамочка говорит, что мне нельзя больше гулять одному, потому что вокруг много народу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #62856 /* ~А я видел дракона. Папа сказал, что мне приснилось, но я знаю, что видел.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #62857 /* ~Если хочешь стать большим и сильным, попробуй есть больше овощей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #62858 /* ~Если бы ты мог выбрать, ты бы покатался на единороге или грифоне? Я бы выбрал грифона. Они умеют летать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #62859 /* ~Моя мама говорит, что эти грустные люди потеряли свои дома. И дети тоже. Хотел бы я отдать им свой дом. Хотя игрушки бы не отдал!.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #62860 /* ~Вот бы завести ручную крысу. Папа говорит они слишком грязные, но я бы купал свою каждый день!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #62861 /* ~Давай играть в рыцарей и драконов! Я буду рыцарь, а ты дракон.~ */
  IF ~~ THEN EXIT
END
