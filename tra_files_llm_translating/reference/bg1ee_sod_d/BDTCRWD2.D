// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTCRWD2.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTCRWD2~

IF ~  Global("BD_Baeloth_Intro","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #41969 /* ~А это ОПРЕДЕЛЕННО белка.~ */
  IF ~~ THEN EXTERN ~BDBAELOT~ 18
END

IF ~  RandomNum(5,1)
~ THEN BEGIN 1 // from:
  SAY #69527 /* ~Как по мне, это не очень похоже на шоу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 2 // from:
  SAY #69528 /* ~Когда будет хорошая часть?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 3 // from:
  SAY #69529 /* ~Я надеюсь, это отвлечет мои мысли от Освободительного похода.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 4 // from:
  SAY #69530 /* ~Давай! Начинай бой!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 5 // from:
  SAY #69531 /* ~Нельзя выпить в таверне, с тех пор, как она сгорела. Можно только глазеть на то, что здесь происходит.~ */
  IF ~~ THEN EXIT
END
