// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL49.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL49~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #63215 /* ~Столько всего нужно СДЕЛАТЬ.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #63216 /* ~Работа, работа и еще раз работа, это все, что мы делаем теперь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #63217 /* ~Прошу прощения, я сейчас очень занят.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #63218 /* ~Без рыболюдов мы можем вернуться к работе. Полагаю, это хорошо.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #63219 /* ~У меня спина болит. Слишком много работы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #63220 /* ~Вот зачем тебя понесло избавляться от сахуагинов, а?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #63221 /* ~Черпак поручает нам работу то ту, то там. Вот повезло.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #63222 /* ~Я подписывался сражаться, а не таскать ящики с припасами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #63223 /* ~Я могу что-то для тебя сделать?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #63224 /* ~Ненавижу подземелья. Не знаешь, день сейчас или ночь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #63225 /* ~Я слышал, ты избавился от этих рыбопарней, даже не вспотев. Ты, наверное, думаешь, что ты особенный. И знаешь что? Так и есть. Ты особенный, друг.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #63226 /* ~Ты выглядишь знакомым. Могу поклясться, я видел, или по крайней мере слышал, о ком-то, выглядящем точь в точь как ты...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #63227 /* ~С дороги, пожалуйста. Припасы идут.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #63228 /* ~По крайней мере скука пропала.~ */
  IF ~~ THEN EXIT
END
