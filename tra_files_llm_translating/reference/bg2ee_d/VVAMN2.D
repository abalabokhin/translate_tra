// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVAMN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVAMN2~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #43110 /* ~Halt! Drop your weapons and keep your hands and fingers where I can see them!~ */
  IF ~~ THEN EXTERN ~VVAMN3~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43112 /* ~I ain't taking any chances. You saw what happened to the commander. Look at the way they are equipped. It could be them.~ */
  IF ~~ THEN EXTERN ~VVAMN1~ 0
END
