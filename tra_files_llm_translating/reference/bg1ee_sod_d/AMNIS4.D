// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNIS4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNIS4~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #763 /* ~Эй, ты, нечего тебе здесь делать! Тебе нужно встретиться с бригадиром, Эмерсоном.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 9 8 7 6 5 4 3 even though they appear after this state */
~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #5753 /* ~Я простой стражник. Не хочу связываться с этими собакоподобными существами, которые там всех поубивали.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26840 /* ~Исследование шахт Нашкеля
Под воздействием очарования стражник сказал мне, что какие-то собакоподобные существа нападают на шахтеров на нижних уровнях.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8910 /* ~Ты здесь, чтобы поговорить со мной? Тупица! Сейчас ты узнаешь, насколько острый у меня меч!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  RandomNum(7,1)
~ THEN BEGIN 3 // from:
  SAY #13947 /* ~С охранниками шахт лучше быть поосторожней. Они просто жаждут встретиться с осязаемым врагом. Устали уже от этих долбаных игр в кошки-мышки с тем, что завелось внизу.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(7,2)
~ THEN BEGIN 4 // from:
  SAY #13948 /* ~Сделаешь хоть одно подозрительное движение, и клянусь, твоя голова покинет эти шахты раньше, чем твоя шея.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(7,3)
~ THEN BEGIN 5 // from:
  SAY #13949 /* ~Не знаю, что происходит с рудой, да меня это и не особо волнует. Моя задача здесь — защищать шахтеров, и в мои обязанности НЕ входит шляться в недрах шахт.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(7,4)
~ THEN BEGIN 6 // from:
  SAY #13950 /* ~Некоторые молодые стражники, похоже, нервничают из-за происходящего, но я тут уже осмотрелся. Внизу нашел следы кобольдов. Их там очень много.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(7,5)
~ THEN BEGIN 7 // from:
  SAY #13951 /* ~На днях я учуял кобольда и гнался за ним вниз, насколько хватило духа. Пусть сидят в своих сырых норах, если хотят. Они причиняют нам неудобства, но не более того. Они слишком глупы, чтобы быть в ответе за всё происходящее здесь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(7,6)
~ THEN BEGIN 8 // from:
  SAY #13952 /* ~Вчера я был в патруле, глубоко в недрах шахт. Видел тело одного из шахтеров, пропавших несколько недель назад. И что самое страшное... оно меня ТОЖЕ видело.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~  RandomNum(7,7)
~ THEN BEGIN 9 // from:
  SAY #13953 /* ~Не могу поверить, что мне приходится носить этот дрянной доспех. По секрету скажу, я тайком вынес немного руды для своего знакомого кузнеца. Так даже она была испорчена, как и вся остальная.~ */
  IF ~~ THEN EXIT
END
