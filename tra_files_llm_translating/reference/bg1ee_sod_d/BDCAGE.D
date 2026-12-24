// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCAGE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCAGE~

IF ~  RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #66940 /* ~Будь осторожнее рядом с этими клетками. Заключенные опасны.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #66941 /* ~Мы только вшестером смогли побороть этого полу-орка в клетке!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,3)
~ THEN BEGIN 2 // from:
  SAY #66942 /* ~Держись за линией, или окажешься в одной из этих клеток.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,4)
~ THEN BEGIN 3 // from:
  SAY #66943 /* ~Враги Освободительного похода должны заплатить цену.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #66944 /* ~Полу-орк не ест, не спит. Он просто свирепо смотрит на нас.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #66945 /* ~Зачем ты здесь? Тебе лучше было бы уйти. Мы должны держать этих заключенных в безопасности.~ */
  IF ~~ THEN EXIT
END
