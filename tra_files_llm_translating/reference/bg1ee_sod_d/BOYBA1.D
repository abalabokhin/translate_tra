// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BOYBA1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BOYBA1~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #8822 /* ~Маманя просила не разговаривать с приключенцами. Она говорит, что они все чокнутые.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #8823 /* ~Ты выглядишь не очень дружелюбно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #8824 /* ~Мама сказала, не разговаривать с незнакомыми. Я спросил, кто это, а она ответила: «Любой, кто выглядит более странно, чем твои родственники». Кроме дяди Сью, я думаю.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #8825 /* ~А можно мне леденец?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #8944 /* ~Отстань от меня! Ты злюка!~ */
  IF ~~ THEN EXIT
END
