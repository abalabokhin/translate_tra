// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRISONG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRISONG1~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #29750 /* ~This is a very secure prison, my friend... I wouldn't try anything if I were you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #29752 /* ~If you're not a prisoner, then my business with you is quite minimal.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #29753 /* ~I'm keeping an eye on you... no funny business.~ */
  IF ~~ THEN EXIT
END
