// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHUGS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHUGS~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66607 /* ~У тебя есть любая монета, приятель?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66608 /* ~Убирайся, у меня есть свои проблемы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66609 /* ~Легко побираться по городу в эти дни. Очень легко.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66610 /* ~Купи мне выпить или отойди.~ */
  IF ~~ THEN EXIT
END
