// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WWENCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WWENCH~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #28787 /* ~Welcome to the Mithrest, <SIRMAAM>. Please see Pugney if you wish to partake of the lavish splendors of the Inn.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #28790 /* ~Please enjoy your stay here, <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #28792 /* ~I must not dally, <SIRMAAM>. I shall be fired if Pugney catches me shirking.~ */
  IF ~~ THEN EXIT
END
