// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSAHGD2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSAHGD2~

IF ~  Global("bd_sdd700_patrol","bd5100",0)
GlobalLT("bd_sdd700_gf","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #66947 /* ~Эти чертовы сахуагины преграждают путь. Опять же, мы не можем патрулировать, пока они там. Полагаю, что всё сработает.~ */
  IF ~~ THEN REPLY #66948 /* ~Может, я смогу справиться с ними для вас.~ */ DO ~SetGlobal("bd_sdd700_patrol","bd5100",1)
~ GOTO 1
  IF ~~ THEN REPLY #66949 /* ~Это философский способ взглянуть на это.~ */ DO ~SetGlobal("bd_sdd700_patrol","bd5100",1)
~ GOTO 2
  IF ~~ THEN REPLY #66950 /* ~Если вы не можете победить их, то заслуживаете застрять здесь.~ */ DO ~SetGlobal("bd_sdd700_patrol","bd5100",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66951 /* ~Это зависит от тебя. Мы просто успокоимся.~ */
  IF ~~ THEN DO ~AddJournalEntry(61946,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 0.2
  SAY #66952 /* ~Ну, раз ты так ставишь вопрос, то полагаю что да.~ */
  IF ~~ THEN DO ~AddJournalEntry(61946,QUEST)
~ EXIT
END

IF ~  Global("bd_sdd700_patrol","bd5100",1)
GlobalLT("bd_sdd700_gf","GLOBAL",4)
~ THEN BEGIN 3 // from:
  SAY #66953 /* ~Мы не можем пройти через эту пещеру с рыболюдами в ней.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("bdgurgle")
!Dead("bdfloss")
GlobalLT("bd_sdd700_patrol","bd5100",2)
Global("bd_sdd700_gf","GLOBAL",5)
~ THEN BEGIN 4 // from:
  SAY #66954 /* ~Эти сахуагины прибежали из пещерных затонов, согнувшись зачем-то. Прибежали прямо в наши клинки, и мы их завалили. Полагаю, пора вернуться к работе.~ */
  IF ~~ THEN DO ~SetGlobal("bd_sdd700_patrol","bd5100",2)
~ EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,1)
~ THEN BEGIN 5 // from:
  SAY #63229 /* ~Нет времени болтать, <PRO_SIRMAAM>. У меня есть обязанности.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,2)
~ THEN BEGIN 6 // from:
  SAY #63230 /* ~Здесь внизу так темно. Темно и страшно.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,3)
~ THEN BEGIN 7 // from:
  SAY #63231 /* ~Здесь внизу много странных созданий. Будь осторожен.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,4)
~ THEN BEGIN 8 // from:
  SAY #63232 /* ~Высматривай нарушителей. Не позволяй никому, кроме освободителей, ходить по туннелям.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,5)
~ THEN BEGIN 9 // from:
  SAY #63233 /* ~Думаю я слышал крики в стенах. Может это призрак...~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,6)
~ THEN BEGIN 10 // from:
  SAY #63234 /* ~Смотри куда ступаешь. Здесь скользко.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,7)
~ THEN BEGIN 11 // from:
  SAY #63235 /* ~Мы работаем, чтобы прославить Каэлар, а не себя.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,8)
~ THEN BEGIN 12 // from:
  SAY #63236 /* ~Здесь внизу хорошо и прохладно. Мне нравится.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,9)
~ THEN BEGIN 13 // from:
  SAY #63237 /* ~Как думаешь, сколько мы здесь пробудем?Не думаю, что битва начнется в ближайшее время.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",350)
RandomNum(10,10)
~ THEN BEGIN 14 // from:
  SAY #63238 /* ~Ты почему-то кажешься знакомым. Мы встречались?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,1)
~ THEN BEGIN 15 // from:
  SAY #63356 /* ~Кто-то проник в лагерь? Невероятно!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,2)
~ THEN BEGIN 16 // from:
  SAY #63357 /* ~Не видели никокого подозрительного? Я слышал, что нарушитель нарушил цепь поставок.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,3)
~ THEN BEGIN 17 // from:
  SAY #63358 /* ~Я слышал кто-то просочился на склад и саботировал наше снабжение.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,4)
~ THEN BEGIN 18 // from:
  SAY #63359 /* ~Немедленно докладывать о подозрительных людях!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,5)
~ THEN BEGIN 19 // from:
  SAY #63360 /* ~Это работа Вотердипцев, их и их лакеев. Не богу дождаться, когда мы сокрушим их.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,6)
~ THEN BEGIN 20 // from:
  SAY #63361 /* ~Мы должны ответить - уничтожить припасы Вотердипцев!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,7)
~ THEN BEGIN 21 // from:
  SAY #63362 /* ~Здесь так темно, что я собственных рук не вижу.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,8)
~ THEN BEGIN 22 // from:
  SAY #63363 /* ~Кто-нибудь слышал, сколько ущерба нанесено? Я слышал, что кто-то вломился на склад и устроил хаос.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,9)
~ THEN BEGIN 23 // from:
  SAY #63364 /* ~У меня ОТЛИЧНАЯ интуиция. Я узнаю диверсантов, как только увижу их. Ты в порядке?~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,10)
~ THEN BEGIN 24 // from:
  SAY #63365 /* ~Праведники не дрогнут, независимо от провокаций.~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("BD5100")
GlobalGT("bd_plot","GLOBAL",349)
RandomNum(11,11)
~ THEN BEGIN 25 // from:
  SAY #63366 /* ~Каэлар приказывает, я подчиняюсь!~ */
  IF ~~ THEN EXIT
END
