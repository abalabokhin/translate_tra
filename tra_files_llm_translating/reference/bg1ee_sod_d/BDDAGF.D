// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGF.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGF~

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63120 /* ~Найтер Стоунхенд приведет нас к победе! Ополчение докажет, что мы равны Пламенному Кулаку и гвардии Вотердипа.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63121 /* ~Приветствую, <PRO_SIRMAAM>. Осторожнее в этих краях. Я не верю Кулаку и Вотердипцам ни на грош.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63122 /* ~Вотердипцы думают, что они особенные, потому что они родом из Города Роскоши. Даггерфордские клинки так же остры, как и у них. Может, даже острее.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63123 /* ~От лагерной еды у меня ужасное расстройство желудка, но мне все равно мало.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63124 /* ~Мне нужно работать. Извините меня ~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63125 /* ~Все бы отдал за стаканчик в «Счастливой Корове» И немного острого рассыпчатого сыра. Полагаю, именно за это я и сражаюсь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63126 /* ~Скучно, скучно, скучно. Это ожидание сводит меня с ума. Ничего не остается, как сидеть сложа руки и чувствовать, как размягчаются наши задницы.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63127 /* ~Я слышал вой волков прошлой ночью и некоторые другие звуки, которые я не узнал. Будьте осторожны, если покинете лагерь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63128 /* ~Лучше драться против освободителей здесь, чем у ворот Даггерфорда.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63129 /* ~Теплый спальник и сухие носки - лучшие друзья солдата.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63130 /* ~Муштра, муштра и опять муштра. Полагаю, это лучше, чем быть ударом кучки кровожадных освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63131 /* ~Я просто хочу, чтобы битва закончилась. Давайте сражаться!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63132 /* ~Для меня честь встретить вас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63133 /* ~Говорят, у воинов Каэлар есть божественная защита. Их довольно легко убить, но я слышал, что ее жрецы проводят странные церемонии воскрешения.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63134 /* ~Драконье Копьё падёт; Даггефорд будет спасен. Я вижу это так.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,1)
~ THEN BEGIN 15 // from:
  SAY #63429 /* ~Генерал Стоунхенд приведёт нас к победе!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,2)
~ THEN BEGIN 16 // from:
  SAY #63430 /* ~Нас атакуют!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,3)
~ THEN BEGIN 17 // from:
  SAY #63431 /* ~Битва началась.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,4)
~ THEN BEGIN 18 // from:
  SAY #63432 /* ~Я слышал,тебя попросили сдаться. Ты должен был согласиться.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,5)
~ THEN BEGIN 19 // from:
  SAY #63433 /* ~Почему ты не остановил это, когда мог?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,6)
~ THEN BEGIN 20 // from:
  SAY #63434 /* ~К бою!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,7)
~ THEN BEGIN 21 // from:
  SAY #63435 /* ~За Даггерфорд~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,8)
~ THEN BEGIN 22 // from:
  SAY #63436 /* ~Что на самом деле произошло в этом переговорах? Мы точно знаем всю историю?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,9)
~ THEN BEGIN 23 // from:
  SAY #63437 /* ~Смерть и слава!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,10)
~ THEN BEGIN 24 // from:
  SAY #63438 /* ~Защищайте лагерь! Смерть освободителям!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,11)
~ THEN BEGIN 25 // from:
  SAY #63439 /* ~Вперед! К победе!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(12,12)
~ THEN BEGIN 26 // from:
  SAY #63440 /* ~Так себе герой из тебя получился.~ */
  IF ~~ THEN EXIT
END
