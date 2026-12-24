// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL17.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL17~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #62889 /* ~Здесь так шумно. Мне нужно немного мира и покоя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #62890 /* ~У нас есть крыша над головой и мы благодарны, но это все еще не дом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #62891 /* ~У меня большие сомнения, что мы способны на это после всей этой ходьбы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #62892 /* ~Я износил ботинки до дыр, добираясь сюда.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #62893 /* ~Я оставил свою жизнь позади, когда пришел во Врата Балдура. Нет, не так. Освободительный поход ЗАБРАЛ всю мою жизнь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #62894 /* ~Ты герой Врат Балдура?Ты собираешься остановить этот ужасный Поход?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #62895 /* ~Эта кровать все, что я теперь могу назвать своим.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #62896 /* ~По крайней мере монахи заботятся о нас.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #62897 /* ~Зачем боги послали нам это испытание? Зачем?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #62898 /* ~Когда я закрываю глаза, я вижу как Поход уничтожает наш город. Это видение будет преследовать меня до конца моих дней.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #62899 /* ~Мои ноги промокли. Не принесешь мне тряпку, пожалуйста?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #62900 /* ~Здесь нужно поставить умывальники, иначе здесь начнет жутко вонять.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #62901 /* ~Не могу поверить, что моя жизнь пришла к этому.~ */
  IF ~~ THEN EXIT
END
