// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNMMER1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNMMER1~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #90817 /* ~So I kicked him in the head till he was dead!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #90820 /* ~We risk our hides, and the wizards risk their robes. It ain't right.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #90822 /* ~Play cards? Not on yer life. I've barely enough money to keep myself from starving.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #90824 /* ~How many you think we'll lose when the next one surges?~ */
  IF ~~ THEN EXIT
END
