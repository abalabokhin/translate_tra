// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VVSHAD5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VVSHAD5~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #41237 /* ~I didn't do anything. I'm just out here enjoying the night.~ */
  IF ~~ THEN EXTERN ~VVSHAD4~ 4
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41258 /* ~Yes. Proud.~ */
  IF ~~ THEN EXTERN ~VVSHAD4~ 11
END
