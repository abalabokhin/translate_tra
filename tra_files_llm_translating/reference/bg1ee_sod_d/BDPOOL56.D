// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL56.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL56~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #63335 /* ~Не уверен, что ты должен здесь быть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #63336 /* ~Только уполномоченный персонал может пройти дальше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #63337 /* ~В этих пещерах много опасных существ. Будь осторожен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #63338 /* ~Мы работаем во славу Каэлар Аргент!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #63339 /* ~Дальше проход закрыт.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #63340 /* ~Приветствую, освободитель.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #63341 /* ~ Огры ужасно воняют. Полагаюони нужны нам только для опускания и поднятия лифта.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #63342 /* ~Это важнейшее место. Убедитесь, что держите посторонних подальше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #63343 /* ~Не думаю, что могу тебе чем-то помочь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,10)
~ THEN BEGIN 9 // from:
  SAY #63344 /* ~Пусть свет Леди осветит тебя.~ */
  IF ~~ THEN EXIT
END
