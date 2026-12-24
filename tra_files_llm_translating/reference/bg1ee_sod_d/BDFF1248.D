// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFF1248.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFF1248~

IF ~  Global("bd_sdd1248_plot","global",2)
~ THEN BEGIN 0 // from:
  SAY #68223 /* ~Я разберусь с этим.~ [BD68223] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20953 /* ~Что здесь происходит?~ */
  IF ~~ THEN EXTERN ~BDFIST64~ 8
END

IF ~~ THEN BEGIN 2 // from:
  SAY #65594 /* ~Мы не можем этого допустить. Между городами чётко определены правила распределения добычи. Я разберусь с мародёрами лично. Спасибо, что сообщил об этом, герой.~ */
  IF ~~ THEN EXTERN ~BDFIST64~ 9
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #47514 /* ~Ладно, шоу закончилось. Вернитесь к работе, все до единого.~ */
  IF ~~ THEN DO ~MoveToPoint([1075.684])
EscapeAreaDestroy(5)
~ EXIT
END
