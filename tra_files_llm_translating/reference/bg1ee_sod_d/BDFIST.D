// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST~

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #63135 /* ~Не все из нас доверяют вам. Например я.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #63136 /* ~Просто прохожу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #63137 /* ~Ты знаешь, что о тебе говорят. Как мы можем тебе доверять?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #63138 /* ~Мне не нравится взгляд твоих глаз. Что-то в тебе вызывает во мне дрожь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #63139 /* ~Я не понимаю, почему Совет Четверых так верит в тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #63140 /* ~Не можешь дождаться, чтобы выйти туда и начать убивать людей, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #63141 /* ~Не хочу, чтобы меня видели говорящим с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #63142 /* ~Я, хм... Я должен идти.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #63143 /* ~Говорят, ты герой. Увидим.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,14)
~ THEN BEGIN 9 // from:
  SAY #63144 /* ~«Герой.» Допустим. Ты принес Вратам Балдура дурную славу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #63145 /* ~Мы можем победить и без тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #63146 /* ~По моему, ты вызываешь больше проблем, чем решаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #63147 /* ~У меня есть дела поважнее, чем болтать с тобой. И даже если бы дел не было, желания болтать с тобой у меня нет.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,1)
~ THEN BEGIN 13 // from:
  SAY #63145 /* ~Мы можем победить и без тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,2)
~ THEN BEGIN 14 // from:
  SAY #63146 /* ~По моему, ты вызываешь больше проблем, чем решаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,3)
~ THEN BEGIN 15 // from:
  SAY #63147 /* ~У меня есть дела поважнее, чем болтать с тобой. И даже если бы дел не было, желания болтать с тобой у меня нет.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,4)
~ THEN BEGIN 16 // from:
  SAY #63148 /* ~Простите, я не заметил вас.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,5)
~ THEN BEGIN 17 // from:
  SAY #63149 /* ~Нужно много усилий, чтобы лагерь такого размера не погряз в хаосе.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,6)
~ THEN BEGIN 18 // from:
  SAY #63114 /* ~Я не повернусь к тебе спиной, когда мы пойдем на Драконье Копьё. Я знаю, на что ты способен.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,7)
~ THEN BEGIN 19 // from:
  SAY #63111 /* ~Поторопись и жди, как говорят у нас в Кулаке.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,8)
~ THEN BEGIN 20 // from:
  SAY #63112 /* ~Рад видеть здесь капитана Корвин. Она хороший офицер. Думаю, вскоре она возглавит Кулак.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,9)
~ THEN BEGIN 21 // from:
  SAY #63113 /* ~Хороший день, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,10)
~ THEN BEGIN 22 // from:
  SAY #63114 /* ~Я не повернусь к тебе спиной, когда мы пойдем на Драконье Копьё. Я знаю, на что ты способен.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,11)
~ THEN BEGIN 23 // from:
  SAY #63115 /* ~Врата Балдура гордятся нами. Если бы то же самое можно сказать и о Вотердипцах и ополчении Даггерфорда.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,12)
~ THEN BEGIN 24 // from:
  SAY #63116 /* ~Как только мы сокрушим этот Освободительный поход, мы все сможем вернуться домой.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,13)
~ THEN BEGIN 25 // from:
  SAY #63117 /* ~Для меня честь повстречать вас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,14)
~ THEN BEGIN 26 // from:
  SAY #63118 /* ~Темпус улыбается нам. Победа будет за нами!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",395)
RandomNum(15,15)
~ THEN BEGIN 27 // from:
  SAY #63119 /* ~Марш на замок Драконьего Копья успокоит меня. Всё это ожидание действует на нервы.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,1)
~ THEN BEGIN 28 // from:
  SAY #63451 /* ~Не все доверяют тебе. Например я.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,2)
~ THEN BEGIN 29 // from:
  SAY #63452 /* ~Просто проходи.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,3)
~ THEN BEGIN 30 // from:
  SAY #63453 /* ~Сколько умрет из-за твоего самолюбия?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,4)
~ THEN BEGIN 31 // from:
  SAY #63454 /* ~Настоящий герой дал бы Каэлар то, что она хочет, ради всеобщего блага.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,5)
~ THEN BEGIN 32 // from:
  SAY #63455 /* ~Не знаю, почему герцоги так в тебя поверили.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,6)
~ THEN BEGIN 33 // from:
  SAY #63456 /* ~Наверное, не можешь дождаться, чтобы выйти туда и начать убивать людей.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,7)
~ THEN BEGIN 34 // from:
  SAY #63457 /* ~Не хочу, чтобы меня видели говорящим с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,8)
~ THEN BEGIN 35 // from:
  SAY #63458 /* ~Что на самом деле произошло в этом переговорах? Мы точно знаем всю историю?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,9)
~ THEN BEGIN 36 // from:
  SAY #63459 /* ~Я слышал ты можешь прекратить осаду. Так почему ты еще здесь?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,10)
~ THEN BEGIN 37 // from:
  SAY #63460 /* ~Почему ты не остановил это, когда мог?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,11)
~ THEN BEGIN 38 // from:
  SAY #63461 /* ~Герой Врат Балдура? Скорее трус. Ты позоришь свой город.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,12)
~ THEN BEGIN 39 // from:
  SAY #63462 /* ~Мы можем победить и без тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,13)
~ THEN BEGIN 40 // from:
  SAY #63463 /* ~По моему от тебя больше проблем, чем пользы.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_bridgefort_sabotaged","GLOBAL",1)
GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,14)
~ THEN BEGIN 41 // from:
  SAY #63464 /* ~Так себе герой из тебя получился.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,1)
~ THEN BEGIN 42 // from:
  SAY #63441 /* ~Недерлок отличный офицер. Я последую за ним в логово дракона.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,2)
~ THEN BEGIN 43 // from:
  SAY #63442 /* ~Битва началась.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,3)
~ THEN BEGIN 44 // from:
  SAY #63443 /* ~Нас атакуют!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,4)
~ THEN BEGIN 45 // from:
  SAY #63444 /* ~Вперед! К победе!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,5)
~ THEN BEGIN 46 // from:
  SAY #63445 /* ~В бой!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,6)
~ THEN BEGIN 47 // from:
  SAY #63446 /* ~За Врата Балдура!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,7)
~ THEN BEGIN 48 // from:
  SAY #63447 /* ~Почему ты не остановил это, когда мог?~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,8)
~ THEN BEGIN 49 // from:
  SAY #63448 /* ~Смерть и слава!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,9)
~ THEN BEGIN 50 // from:
  SAY #63449 /* ~Защищайте лагерь! Смерть освободителям!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("bd_plot","GLOBAL",394)
GlobalLT("bd_plot","GLOBAL",400)
RandomNum(14,14)
~ THEN BEGIN 51 // from:
  SAY #63450 /* ~Темпус улыбается нам. Победа будет за нами!~ */
  IF ~~ THEN EXIT
END
