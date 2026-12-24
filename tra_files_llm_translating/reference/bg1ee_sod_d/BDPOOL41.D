// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL41.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL41~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63105 /* ~Недерлок - отличный офицер. Я последую за ним в логово дракона. Бьюсь об заклад, он мог бы и сам позаботиться о Саревоке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63106 /* ~Приветствую, <PRO_SIRMAAM>. Осторожнее в этих краях. Не доверяю я этим Даггерфордовцам. Кучка разгильдяев, вот они кто.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63107 /* ~Даггерфордскому ополчению лучше быть готовым к настоящей битве. Мы имеем дело не с ворами куриц и больными гибберлингами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63108 /* ~Мои дети будут рады услышать, что я встретил героя Врат Балдура. А вот я не настолько рад. До меня дошли слухи о тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63109 /* ~Множество дел требуют моего внимания, извините меня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63110 /* ~У меня в рюкзаке припасена бутылка зимнего вина. Приберегаю, чтобы отпраздновать победу над Походом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63111 /* ~Поторопись и жди, как говорят у нас в Кулаке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63112 /* ~Рад видеть здесь капитана Корвин. Она хороший офицер. Думаю, вскоре она возглавит Кулак.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63113 /* ~Хороший день, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63114 /* ~Я не повернусь к тебе спиной, когда мы пойдем на Драконье Копьё. Я знаю, на что ты способен.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63115 /* ~Врата Балдура гордятся нами. Если бы то же самое можно сказать и о Вотердипцах и ополчении Даггерфорда.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63116 /* ~Как только мы сокрушим этот Освободительный поход, мы все сможем вернуться домой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63117 /* ~Для меня честь повстречать вас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63118 /* ~Темпус улыбается нам. Победа будет за нами!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63119 /* ~Марш на замок Драконьего Копья успокоит меня. Всё это ожидание действует на нервы.~ */
  IF ~~ THEN EXIT
END
