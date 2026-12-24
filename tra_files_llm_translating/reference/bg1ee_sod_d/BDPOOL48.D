// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL48.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL48~

IF ~  RandomNum(11,1)
~ THEN BEGIN 0 // from:
  SAY #63204 /* ~Мне скучно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,2)
~ THEN BEGIN 1 // from:
  SAY #63205 /* ~Надеюсь скоро пойти в патруль. По крайней мере, будет чем заняться.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,3)
~ THEN BEGIN 2 // from:
  SAY #63206 /* ~Слушай,ты выглядишь... знакомым. Мы где-то встречались?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,4)
~ THEN BEGIN 3 // from:
  SAY #63207 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,5)
~ THEN BEGIN 4 // from:
  SAY #63208 /* ~Ненавижу быть под землей. Не знаешь, день сейчас или ночь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,6)
~ THEN BEGIN 5 // from:
  SAY #63209 /* ~Вот это жизнь, ничего кроме отдыха и ожидания битвы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,7)
~ THEN BEGIN 6 // from:
  SAY #63210 /* ~Я выиграл последние двенадцать игр в «Камень, пергамент,кинжал» Я непобедим!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,8)
~ THEN BEGIN 7 // from:
  SAY #63211 /* ~Я могу попытаться найти занятие позже, если захочу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,9)
~ THEN BEGIN 8 // from:
  SAY #63212 /* ~Черпак любит покричать. Не наша вина, что здесь нечего делать.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,10)
~ THEN BEGIN 9 // from:
  SAY #63213 /* ~Благодаря рыболюдам, блокирующим проход, мы застряли здесь. Думаю, мне нужно еще вздремнуть.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(11,11)
~ THEN BEGIN 10 // from:
  SAY #63214 /* ~Раз уж у меня так много свободного времени, я написал поэму.~ */
  IF ~~ THEN EXIT
END
