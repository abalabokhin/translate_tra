// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRSHNL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRSHNL01~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #49052 /* ~Who dares to interrupt the Calling? Manlings?! You grow bold and will pay in blood!~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #49053 /* ~The woodsie spirit will not defeat the Darker Power of the Mound! Attack!~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END
