// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL52.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL52~

IF ~  RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #63252 /* ~Я знал, что мы можем это сделать!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #63253 /* ~Мы победили ... но какой ценой?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #63254 /* ~Спасибо запомощь, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #63255 /* ~Что за кровавая баня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #63256 /* ~Здесь много опасных существ. Нужно быть осторожным.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #63257 /* ~Освободители всегда побеждают!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #63258 /* ~Дроу должны дважды подумать, кому бросать вызов.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #63259 /* ~Здесь так темно. Я не могу увидеть свою вытянутую руку.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #63260 /* ~Тяжкий бой, но необходимый.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #63261 /* ~Кому нужна дипломатия, если есть меч?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #63262 /* ~Теперь, когда противостояние разрешилось, нам стоит вернуться к своим обязанностям.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #63263 /* ~Я думал нам конец.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #63264 /* ~Огромная благодарность, вы нас очень выручили, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
