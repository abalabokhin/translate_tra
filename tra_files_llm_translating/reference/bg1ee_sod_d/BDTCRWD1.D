// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTCRWD1.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTCRWD1~

IF ~~ THEN BEGIN 0 // from:
  SAY #41965 /* ~Ура-а...~ */
  IF ~~ THEN EXTERN ~BDBAELOT~ 16
END

IF ~  Global("BD_Baeloth_Intro","GLOBAL",2)
~ THEN BEGIN 1 // from:
  SAY #41967 /* ~Это росомаха? А похожа на крысу...~ */
  IF ~~ THEN EXTERN ~BDBAELOT~ 17
END

IF ~~ THEN BEGIN 2 // from:
  SAY #39946 /* ~Я РАЗДАВЛЮ тебя, если это представление не станет лучше.~ */
  IF ~~ THEN EXTERN ~BDBAELOT~ 20
END

IF ~  RandomNum(5,1)
~ THEN BEGIN 3 // from:
  SAY #69527 /* ~Как по мне, это не очень похоже на шоу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 4 // from:
  SAY #69528 /* ~Когда будет хорошая часть?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 5 // from:
  SAY #69529 /* ~Я надеюсь, это отвлечет мои мысли от Освободительного похода.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 6 // from:
  SAY #69530 /* ~Давай! Начинай бой!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 7 // from:
  SAY #69531 /* ~Нельзя выпить в таверне, с тех пор, как она сгорела. Можно только глазеть на то, что здесь происходит.~ */
  IF ~~ THEN EXIT
END
