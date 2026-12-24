// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCOAL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCOAL~

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,1)
~ THEN BEGIN 0 // from:
  SAY #63510 /* ~Мы победим!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,2)
~ THEN BEGIN 1 // from:
  SAY #63511 /* ~Не могу сейчас говорить.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,3)
~ THEN BEGIN 2 // from:
  SAY #63512 /* ~Это война!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,4)
~ THEN BEGIN 3 // from:
  SAY #63514 /* ~Не сейчас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,5)
~ THEN BEGIN 4 // from:
  SAY #63517 /* ~Позже, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,6)
~ THEN BEGIN 5 // from:
  SAY #63519 /* ~Поход падет!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,7)
~ THEN BEGIN 6 // from:
  SAY #63520 /* ~Не бойтесь!~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalLT("bd_plot","GLOBAL",415)
RandomNum(8,8)
~ THEN BEGIN 7 // from:
  SAY #63521 /* ~Мы должны победить.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,1)
~ THEN BEGIN 8 // from:
  SAY #63507 /* ~Взять замок!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,2)
~ THEN BEGIN 9 // from:
  SAY #63508 /* ~Цельтесь в лучников!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,3)
~ THEN BEGIN 10 // from:
  SAY #63509 /* ~Сражайтесь!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,4)
~ THEN BEGIN 11 // from:
  SAY #63510 /* ~Мы победим!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,5)
~ THEN BEGIN 12 // from:
  SAY #63511 /* ~Не могу сейчас говорить.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,6)
~ THEN BEGIN 13 // from:
  SAY #63512 /* ~Это война!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,7)
~ THEN BEGIN 14 // from:
  SAY #63513 /* ~Сражайтесь! За наши города!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,8)
~ THEN BEGIN 15 // from:
  SAY #63514 /* ~Не сейчас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,9)
~ THEN BEGIN 16 // from:
  SAY #63515 /* ~Они отступают!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,10)
~ THEN BEGIN 17 // from:
  SAY #63516 /* ~Они наступают!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,11)
~ THEN BEGIN 18 // from:
  SAY #63517 /* ~Позже, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,12)
~ THEN BEGIN 19 // from:
  SAY #63518 /* ~Замок Драконьего Копья наш!!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,13)
~ THEN BEGIN 20 // from:
  SAY #63519 /* ~Поход падет!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,14)
~ THEN BEGIN 21 // from:
  SAY #63520 /* ~Не бойтесь!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",415)
GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,15)
~ THEN BEGIN 22 // from:
  SAY #63521 /* ~Мы должны победить.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,1)
~ THEN BEGIN 23 // from:
  SAY #63537 /* ~Это была ужасная битва!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,2)
~ THEN BEGIN 24 // from:
  SAY #63538 /* ~У МЕНЯ В УШАХ ЗВЕНИТ.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,3)
~ THEN BEGIN 25 // from:
  SAY #63539 /* ~Освободители отступают!~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,4)
~ THEN BEGIN 26 // from:
  SAY #63540 /* ~Я слышал Каэлар еще на свободе.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,5)
~ THEN BEGIN 27 // from:
  SAY #63541 /* ~Замок наш.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,6)
~ THEN BEGIN 28 // from:
  SAY #63542 /* ~Я видел тебя на поле боя. Впечатляюще.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,7)
~ THEN BEGIN 29 // from:
  SAY #63543 /* ~Скольких мы потеряли?~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,8)
~ THEN BEGIN 30 // from:
  SAY #63544 /* ~Командир сказал, что под замком есть туннели. Выжившие, возможно, побегут этим путем, но мы перережем отход.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,9)
~ THEN BEGIN 31 // from:
  SAY #63545 /* ~Вот что значит быть солдатом.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,10)
~ THEN BEGIN 32 // from:
  SAY #63546 /* ~Надеюсь мне не придется делать это снова.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,11)
~ THEN BEGIN 33 // from:
  SAY #63547 /* ~Мы все еще не взяли Каэлар. Ее нет среди мертвых.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,12)
~ THEN BEGIN 34 // from:
  SAY #63548 /* ~Ты найдешь Каэлар и закончишь это?~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,13)
~ THEN BEGIN 35 // from:
  SAY #63549 /* ~Теперь нам выдадут медали?~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,14)
~ THEN BEGIN 36 // from:
  SAY #63550 /* ~Мы лучшие! Никому нас не победить.~ */
  IF ~~ THEN EXIT
END

IF ~  !GlobalLT("bd_plot","GLOBAL",440)
RandomNum(15,15)
~ THEN BEGIN 37 // from:
  SAY #63551 /* ~Вечером мы празднуем!~ */
  IF ~~ THEN EXIT
END
