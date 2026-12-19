// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNDNOB1.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNDNOB1~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #88158 /* ~He's quite the entertainer. You'll see.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #88139 /* ~Ha ha ha!~ */
  IF ~~ THEN EXTERN ~OHNDNOB2~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #88146 /* ~He's a riot! ~ */
  IF ~~ THEN EXTERN ~OHNDNOB2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #88153 /* ~Holy Helm, I think I'm going to burst!~ */
  IF ~~ THEN EXTERN ~OHNDNOB2~ 3
END
