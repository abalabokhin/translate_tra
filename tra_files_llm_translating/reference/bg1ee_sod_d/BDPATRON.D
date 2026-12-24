// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPATRON.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPATRON~

IF ~  RandomNum(9,1)
~ THEN BEGIN 0 // from:
  SAY #56180 /* ~Этот плащ хорошо сочетается с моими ботинками.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,2)
~ THEN BEGIN 1 // from:
  SAY #56181 /* ~Извините!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,3)
~ THEN BEGIN 2 // from:
  SAY #56182 /* ~Могу ли я ознакомиться с вашими услугами?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,4)
~ THEN BEGIN 3 // from:
  SAY #56184 /* ~Мне нужен Халбаззер, чтобы избавиться от плесени в библиотеке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,5)
~ THEN BEGIN 4 // from:
  SAY #56188 /* ~Я жду уже целый час!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,6)
~ THEN BEGIN 5 // from:
  SAY #56189 /* ~Мой заказ ещё не готов?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,7)
~ THEN BEGIN 6 // from:
  SAY #56190 /* ~Я слышал, что сам Элминстер здесь покупает!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,8)
~ THEN BEGIN 7 // from:
  SAY #56191 /* ~Простите!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(9,9)
~ THEN BEGIN 8 // from:
  SAY #56192 /* ~Халбаззер починил мою крышу в прошлом месяце!~ */
  IF ~~ THEN EXIT
END
