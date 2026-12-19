// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNDNOB2.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNDNOB2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #88159 /* ~Daxus is a real showman... I think.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #88140 /* ~Do you think he writes his own material?~ */
  IF ~~ THEN EXTERN ~OHNDNOB3~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #88147 /* ~Innkeep! The elf will make Delosar's famous! Never let him leave!~ */
  IF ~~ THEN EXTERN ~OHNDNOB3~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #88154 /* ~Bravo! Bravo!~ */
  IF ~~ THEN EXTERN ~OHNDNOB3~ 3
END
