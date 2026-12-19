// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDELF03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDELF03~

IF ~Global("init3","AR2401",1)~ THEN BEGIN 0 // from:
  SAY #54848 /* ~We shall drive you back, dark ones! There will be no tolerance of your Underdark ways! ~ */
  IF ~~ THEN EXIT
END

IF ~Global("init3","AR2401",2)~ THEN BEGIN 1 // from:
  SAY #55187 /* ~You are not of the drow! Get to the surface before you fall between our forces. Elhan will see to your safety.~ */
  IF ~~ THEN DO ~SetGlobal("escapeElf3","AR2401",1)
EscapeArea()~ EXIT
END
