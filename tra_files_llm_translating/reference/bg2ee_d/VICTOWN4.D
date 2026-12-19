// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICTOWN4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICTOWN4~

IF ~~ THEN BEGIN 0 // from:
  SAY #29405 /* ~Burn her!~ [VICT0401] */
  IF ~~ THEN EXTERN ~VICTOWN2~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #29428 /* ~Ahhh!~ [VICT0402] */
  IF ~~ THEN EXTERN ~VICTOWN1~ 1
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #29463 /* ~Oh my... I wonder if this drow means we are to be invaded by an army of them soon! Black elves bursting from the ground! Oooohh...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #29479 /* ~Yes, praise the righteous!~ */
  IF ~~ THEN EXTERN ~VICONI~ 17
END
