// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BODYG1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BODYG1~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #29588 /* ~I suggest you take a step back from the Lord Pehllus.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #29589 /* ~This is one of the great nobles of Amn! Show some respect, citizen!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #29590 /* ~I am an elite member of Amn's military, set to be the lord's personal bodyguard. Don't try anything.~ */
  IF ~~ THEN EXIT
END
