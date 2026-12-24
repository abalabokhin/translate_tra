// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAILNED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAILNED~

IF ~  True()
~ THEN BEGIN 0 // from: 1.0
  SAY #19634 /* ~Он ведь хороший парень,
Он ведь хороший парень,
Он ведь хороший паре-е-ень...
С этим не спорит никто!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19635 /* ~С этим не спорит никто!
С этим не спорит никто!
О-о-ох...~ */
  IF ~~ THEN REPLY #19655 /* ~Спой свою песню еще раз. Давай, мне она так понравилась, хочу послушать еще.~ */ GOTO 0
  IF ~~ THEN REPLY #19656 /* ~Не желаю больше слушать эту песню.~ */ EXIT
END
