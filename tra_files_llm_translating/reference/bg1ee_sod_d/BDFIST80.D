// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST80.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST80~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66911 /* ~Врата Балдура снова у тебя в долгу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66912 /* ~Держу пари, что Сияющая Леди проклинает тот день, когда она привлекла внимание героя Врат Балдура.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66913 /* ~Это была отличная работа, которую ты проделал с Каэлар. Твой город гордится тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66914 /* ~Сияющая Леди выбрала драку, которую не смогла выиграть, когда подняла руку на тебя.~ */
  IF ~~ THEN EXIT
END
