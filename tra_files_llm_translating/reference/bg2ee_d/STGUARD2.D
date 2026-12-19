// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : STGUARD2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~STGUARD2~

IF ~RandomNum(4,1)~ THEN BEGIN 0 // from:
  SAY #21329 /* ~Watch yerself here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)~ THEN BEGIN 1 // from:
  SAY #21330 /* ~Ye can do as ye likes in the guildhall, but don't get into trouble.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)~ THEN BEGIN 2 // from:
  SAY #21331 /* ~I'm not here to be talkin'.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)~ THEN BEGIN 3 // from:
  SAY #21332 /* ~Go an' talk to Renal, that's what I suggest.~ */
  IF ~~ THEN EXIT
END
