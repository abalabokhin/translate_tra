// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CSHECK2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CSHECK2~

IF ~~ THEN BEGIN 0 // from:
  SAY #20829 /* ~You lie! You lie! The gods exist!~ [CSHEC201] */
  IF ~~ THEN EXTERN ~CSCLERIC~ 1
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #10617 /* ~This is a terrible, terrible thing that has occurred. Why do they listen to him? Why?~ */
  IF ~~ THEN EXIT
END
