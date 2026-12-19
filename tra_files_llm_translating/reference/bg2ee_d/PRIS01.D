// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRIS01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRIS01~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #29787 /* ~Please let me out of here! I have done nothing!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #29788 /* ~I could not afford my taxes... so I am thrown into this abysmal pit. Oh, how the gods have cursed me!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #29789 /* ~Oh, my <LADYLORD>... please get me out of this terrible place!~ */
  IF ~~ THEN EXIT
END
