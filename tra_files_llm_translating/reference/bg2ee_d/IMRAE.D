// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IMRAE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IMRAE~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #8431 /* ~Insane Dwarf Warrior~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 52
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8433 /* ~Insane Dwarf Warrior~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 53
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8434 /* ~War Elf~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 54
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8436 /* ~War Elf~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 55
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8437 /* ~Vampiric Illithid~ */
  IF ~~ THEN EXIT
END
