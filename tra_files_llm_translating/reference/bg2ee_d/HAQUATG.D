// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAQUATG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAQUATG~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #30743 /* ~Master Quataris is the art collector, not I. Speak to him.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #30744 /* ~Watch your step... there are a lot of valuables here, and they are protected well.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #30745 /* ~I brook no thievery in this store. Behave yourself.~ */
  IF ~~ THEN EXIT
END
