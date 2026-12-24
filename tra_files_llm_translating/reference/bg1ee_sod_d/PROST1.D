// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST1~

IF ~  RandomNum(8,8)
~ THEN BEGIN 0 // from:
  SAY #14160 /* ~О-о, дорогуша. А ты у нас к каждой бочке затычка, да?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,1)
~ THEN BEGIN 1 // from:
  SAY #14161 /* ~Люблю воинов в полных латных доспехах. Они выглядят такими... твердыми.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,2)
~ THEN BEGIN 2 // from:
  SAY #14162 /* ~Обычно я стараюсь избегать искушений, кроме тех случаев, когда не могу им противостоять.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,3)
~ THEN BEGIN 3 // from:
  SAY #14163 /* ~Я не ангел, но немного расправила крылышки.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,4)
~ THEN BEGIN 4 // from:
  SAY #14164 /* ~Лучше уж, когда тебя поедают глазами, чем совсем не обращают внимания.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,5)
~ THEN BEGIN 5 // from:
  SAY #14165 /* ~Непредсказуемость вернее меча.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,6)
~ THEN BEGIN 6 // from:
  SAY #14166 /* ~Очень многие девушки идут по пути наименьшего сопротивления, но ведь приятному трудно сопротивляться.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(8,7)
~ THEN BEGIN 7 // from:
  SAY #14167 /* ~Лучше всё делать медленно.~ */
  IF ~~ THEN EXIT
END
