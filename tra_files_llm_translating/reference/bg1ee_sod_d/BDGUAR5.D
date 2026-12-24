// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGUAR5.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGUAR5~

IF ~  RandomNum(12,1)
~ THEN BEGIN 0 // from:
  SAY #63323 /* ~Стоять! Дальше можно только уполномоченным лицам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,2)
~ THEN BEGIN 1 // from:
  SAY #63324 /* ~Приветствую, освободитель.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,3)
~ THEN BEGIN 2 // from:
  SAY #63325 /* ~Потерялся, освободитель? Тебя не должно быть так далеко в туннелях.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,4)
~ THEN BEGIN 3 // from:
  SAY #63326 /* ~Я могу вам как-то помочь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,5)
~ THEN BEGIN 4 // from:
  SAY #63327 /* ~Занимайтесь своими делами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,6)
~ THEN BEGIN 5 // from:
  SAY #63328 /* ~Не думаю, что могу вам помочь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,7)
~ THEN BEGIN 6 // from:
  SAY #63329 /* ~Спасибо богам за этот огонь. Здесь холодно, как от дыхания Аурила.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,8)
~ THEN BEGIN 7 // from:
  SAY #63330 /* ~В этих туннелях много опасных существ. Действуй осторожно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,9)
~ THEN BEGIN 8 // from:
  SAY #63331 /* ~Здесь так темно. темно и страшно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,10)
~ THEN BEGIN 9 // from:
  SAY #63332 /* ~Смотри куда ступаешь. Здесь много скользких вещей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,11)
~ THEN BEGIN 10 // from:
  SAY #63333 /* ~Вы работаем во славу Похода!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,12)
~ THEN BEGIN 11 // from:
  SAY #63334 /* ~Дальше прохода нет.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #56797 /* ~Если тебе нужно что-то, поговори с Турином. Он тут за все отвечает.~ */
  IF ~~ THEN EXIT
END
