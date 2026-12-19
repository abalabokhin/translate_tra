// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CUTGOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CUTGOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #13821 /* ~Bah! The council has levied another tax on us poor folk! They'll ne'er sell me on th' need for it!~ */
  IF ~~ THEN DO ~~ EXTERN ~CUTSAR~ 1
END
