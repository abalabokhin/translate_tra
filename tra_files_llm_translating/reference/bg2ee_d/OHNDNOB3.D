// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNDNOB3.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNDNOB3~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #88160 /* ~Have you ever seen a bluer elf? Amazing!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #88141 /* ~This elf is completely blue!~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 118
END

IF ~~ THEN BEGIN 2 // from:
  SAY #88148 /* ~Ha ha ha! Can you believe how blue he is?~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 119
END

IF ~~ THEN BEGIN 3 // from:
  SAY #88155 /* ~Ha ha! He's the color of the ocean!~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 120
END
