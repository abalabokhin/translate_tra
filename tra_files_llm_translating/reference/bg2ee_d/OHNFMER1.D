// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNFMER1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNFMER1~

IF ~~ THEN BEGIN 0 // from:
  SAY #93313 /* ~What of it? I mean—why do you wish to bring this up, my lord?~ */
  IF ~~ THEN EXTERN ~OHNREDW2~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #93315 /* ~I don't understand.~ */
  IF ~~ THEN EXTERN ~OHNREDW2~ 2
END

IF ~  RandomNum(2,1)
~ THEN BEGIN 2 // from:
  SAY #90820 /* ~We risk our hides, and the wizards risk their robes. It ain't right.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(2,2)
~ THEN BEGIN 3 // from:
  SAY #90824 /* ~How many you think we'll lose when the next one surges?~ */
  IF ~~ THEN EXIT
END
