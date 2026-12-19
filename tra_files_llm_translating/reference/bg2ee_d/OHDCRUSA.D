// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDCRUSA.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDCRUSA~

IF ~  RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #89661 /* ~Praise be to Tyr.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,2)
~ THEN BEGIN 1 // from:
  SAY #89662 /* ~Good evening.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,3)
~ THEN BEGIN 2 // from:
  SAY #89663 /* ~Well met, stranger. May your god smile upon your endeavors.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,4)
~ THEN BEGIN 3 // from:
  SAY #89664 /* ~Ho there. It is good to see another holy <PRO_MANWOMAN> join us.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(5,5)
~ THEN BEGIN 4 // from:
  SAY #89665 /* ~Blessed be, m'<PRO_LADYLORD>.~ */
  IF ~~ THEN EXIT
END
