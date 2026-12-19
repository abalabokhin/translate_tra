// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW15.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW15~

IF ~~ THEN BEGIN 0 // from:
  SAY #52791 /* ~Now the Mother Lolth has sentenced you to eternal torment in the Demonweb Pits! It is no less than you deserve!~ */
  IF ~~ THEN EXTERN ~UDDROW11~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52796 /* ~You are weak and your House was weak, so she cares not. Your House has been wiped from history's eye, and soon so shall you be.~ */
  IF ~~ THEN EXTERN ~UDDROW11~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #52802 /* ~No, darkness take *you*! Ha ha haahahaha...~ */
  IF ~~ THEN EXIT
END

IF ~True()~ THEN BEGIN 3 // from:
  SAY #52830 /* ~Leave me be; I am not finished insulting these unfortunate scum. Hah! Sneaking into the city, masqueraded... as if such a thing would go undetected by the Handmaidens! Hah!~ */
  IF ~~ THEN EXIT
END
