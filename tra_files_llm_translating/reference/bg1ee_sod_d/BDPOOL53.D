// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL53.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL53~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #63265 /* ~Благодарение Леди, я рад, что все кончилось.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #63266 /* ~Вы нас очень выручили, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #63267 /* ~Я думаю, мы все-таки должны были убить их.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #63268 /* ~Ха! Смотрите, как бегут дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #63269 /* ~Спасибо за твою помощь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #63270 /* ~Теперь мы можем вернуться к обязанностям.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #63271 /* ~Здесь много опасных существ. Нужно быть осторожным.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #63272 /* ~Я был уверен, что мы будем кормить червей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #63273 /* ~Наконец все кончилось. Ситуация была крайне напряженной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #63274 /* ~Вернусь к патрулированию.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #63275 /* ~Да, валите отсюда! Тупые дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #63276 /* ~Здесь так темно, что я собственных рук не вижу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #63277 /* ~Моя вера была слаба. На мгновение я подумал, что нам конец.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #63278 /* ~Спасибо, что разобрался с дроу. Я впечатлён.~ */
  IF ~~ THEN EXIT
END
