// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDWTR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDWTR~

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63090 /* ~Не вижу, какое отношение к этому имеет Город Роскоши.Пусть этим занимается Пламенный Кулак..~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63091 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63092 /* ~Мы, Вотердипцы, знаем как делать работу.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63093 /* ~Торсин де Ленси знает, что делает. Он отбросит толпы Каэлар назад к Драконьему Копью и уничтожит их.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63094 /* ~Моего внимания требует множество дел. Извините.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63095 /* ~Пламенный кулак - кучка головорезов из города головорезов. Они здесь не нужны.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63096 /* ~Ожидание утомляет. Пока мы сидим, Каэлар набирает силы.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63097 /* ~Ты когда-нибудь был в Вотердипе? Великий город. Кто-то вроде тебя там не протянет и дня.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63098 /* ~Хороший день, не так ли? Ещё лучше будет, когда мы двинемся на Драконье Копьё.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63099 /* ~Как только мы окажемся на поле боя, ты увидишь настоящую драку. ~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63100 /* ~Я бы убил за ужин из «Радушной Камбалы» прямо сейчас.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63101 /* ~Что этому лагерю нужно, так это труппа менестрелей. Что-нибудь с акробатами.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63102 /* ~Для меня честь встретить вас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63103 /* ~Ветхие стены замка Драконьего Копья не устоят перед нашими силами. Мы должны ударить сейчас же!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63104 /* ~Двое из моей семьи присоединислись к Походу. Я не знаю, что буду делать, если встречу их в бою.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,1)
~ THEN BEGIN 15 // from:
  SAY #63418 /* ~Нас атакуют!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,2)
~ THEN BEGIN 16 // from:
  SAY #63419 /* ~Битва началась.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,3)
~ THEN BEGIN 17 // from:
  SAY #63420 /* ~К бою!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,4)
~ THEN BEGIN 18 // from:
  SAY #63421 /* ~За Вотердип!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,5)
~ THEN BEGIN 19 // from:
  SAY #63422 /* ~Настоящий герой сдался бы Каэлар и покончил с этим.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,6)
~ THEN BEGIN 20 // from:
  SAY #63423 /* ~Сколько еще умрет из-за нашей неспособности разрешить ситуацию здесь и сейчас?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,7)
~ THEN BEGIN 21 // from:
  SAY #63424 /* ~Смерть и слава!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,8)
~ THEN BEGIN 22 // from:
  SAY #63425 /* ~Защищайте лагерь!Смерть освободителям!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,9)
~ THEN BEGIN 23 // from:
  SAY #63426 /* ~Вперед! К победе!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,10)
~ THEN BEGIN 24 // from:
  SAY #63427 /* ~Я слышал, что произошло на переговорах. Жаль.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(11,11)
~ THEN BEGIN 25 // from:
  SAY #63428 /* ~В атаку! Мечи и кровь!~ */
  IF ~~ THEN EXIT
END
