// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDHASTUS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDHASTUS~

IF ~  AreaCheck("bd0104")
~ THEN BEGIN 0 // from:
  SAY #64870 /* ~Ты мог нас убить, но не сделал этого. Мы перед тобой в долгу.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #57448 /* ~За героя Врат Балдура!~ */
  IF ~~ THEN EXTERN ~BDBERAHL~ 4
END

IF ~  RandomNum(12,1)
~ THEN BEGIN 2 // from:
  SAY #65787 /* ~Освободительный поход движется на юг. Грабят всех, кого они хотят. Я волнуюсь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,2)
~ THEN BEGIN 3 // from:
  SAY #65788 /* ~Освободители выгнали меня из дома. Теперь у меня ничего нет.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,3)
~ THEN BEGIN 4 // from:
  SAY #65789 /* ~Есть лишний золотой для беженца?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,4)
~ THEN BEGIN 5 // from:
  SAY #65790 /* ~Я слышал, что поход Каэлар дошёл до Бриджфорта.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,5)
~ THEN BEGIN 6 // from:
  SAY #65791 /* ~Может быть, Освободительный поход пойдет через Холмы Когтей Тролля и станет обедом для троллей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,6)
~ THEN BEGIN 7 // from:
  SAY #65792 /* ~Я потерял всё... Всё...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,7)
~ THEN BEGIN 8 // from:
  SAY #65793 /* ~Кто-то должен остановить Освободительный поход!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,8)
~ THEN BEGIN 9 // from:
  SAY #65794 /* ~Половина моей деревни бежала. Другая половина отправилась в Освободительный поход.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,9)
~ THEN BEGIN 10 // from:
  SAY #65795 /* ~Я очень устал. Я хочу просто вернуться домой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,10)
~ THEN BEGIN 11 // from:
  SAY #65796 /* ~Даже если Освободительный поход закончится, жизнь уже никогда не будет прежней.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,11)
~ THEN BEGIN 12 // from:
  SAY #65797 /* ~Если Каэлар умрет, может этот дурацкий Освободительный поход наконец закончится.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,12)
~ THEN BEGIN 13 // from:
  SAY #65798 /* ~Освободителей надо остановить. Время для героев.~ */
  IF ~~ THEN EXIT
END
